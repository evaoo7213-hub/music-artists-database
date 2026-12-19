USE MusicArtistsDB;
GO

-- 5.1 Scalar FUNCTION: age of an artist from the birth date -------
CREATE FUNCTION dbo.fn_Age (@BirthDate DATE)
RETURNS INT
AS
BEGIN
    RETURN DATEDIFF(YEAR, @BirthDate, GETDATE())
         - CASE
               WHEN DATEADD(YEAR, DATEDIFF(YEAR, @BirthDate, GETDATE()), @BirthDate)
                    > CAST(GETDATE() AS DATE)
               THEN 1 ELSE 0
           END;
END;
GO

SELECT StageName, BirthDate, dbo.fn_Age(BirthDate) AS Age
FROM Artists
ORDER BY Age DESC;
GO

-- 5.2 STORED PROCEDURE with a MANUAL TRANSACTION ------------------
CREATE PROCEDURE usp_AddSelfWrittenSongs
    @ArtistID INT,
    @Songs    INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;          

    BEGIN TRANSACTION;

    IF @Songs <= 0
    BEGIN
        ROLLBACK TRANSACTION;
        SELECT 1 AS ReturnCode, 'Number of songs must be positive.' AS Message;
        RETURN 1;
    END

    IF NOT EXISTS (SELECT 1 FROM Artists WHERE ArtistID = @ArtistID)
    BEGIN
        ROLLBACK TRANSACTION;
        SELECT 2 AS ReturnCode, 'Artist not found.' AS Message;
        RETURN 2;
    END

    UPDATE Artists
    SET SelfWrittenSongs = SelfWrittenSongs + @Songs
    WHERE ArtistID = @ArtistID;

    COMMIT TRANSACTION;

    SELECT ArtistID, StageName, SelfWrittenSongs
    FROM Artists
    WHERE ArtistID = @ArtistID;

    RETURN 0;
END;
GO

INSERT INTO Artists (FullName, StageName, BirthDate, DebutYear, SelfWrittenSongs, GroupID)
VALUES ('Demo Artist', 'Demo', '2001-01-01', 2022, 10, NULL);
GO

DECLARE @DemoID INT;
SELECT @DemoID = ArtistID FROM Artists WHERE FullName = 'Demo Artist';
EXEC usp_AddSelfWrittenSongs @ArtistID = @DemoID, @Songs = 5;
GO

DECLARE @DemoID INT, @rc INT;
SELECT @DemoID = ArtistID FROM Artists WHERE FullName = 'Demo Artist';
EXEC @rc = usp_AddSelfWrittenSongs @ArtistID = @DemoID, @Songs = -1;
SELECT @rc AS ReturnCode;                        -- 1

SELECT ArtistID, StageName, SelfWrittenSongs     -- still 15
FROM Artists
WHERE FullName = 'Demo Artist';
GO


-- 5.3 TRIGGER: log every change of SelfWrittenSongs ---------------
CREATE TRIGGER trg_Artists_SongsChange
ON Artists
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(SelfWrittenSongs)
    BEGIN
        INSERT INTO AuditLog (TableName, RecordID, ColumnName, OldValue, NewValue, ChangedBy)
        SELECT 'Artists', i.ArtistID, 'SelfWrittenSongs',
               CAST(d.SelfWrittenSongs AS VARCHAR(50)),
               CAST(i.SelfWrittenSongs AS VARCHAR(50)),
               SUSER_SNAME()
        FROM inserted i
        JOIN deleted  d ON d.ArtistID = i.ArtistID
        WHERE i.SelfWrittenSongs <> d.SelfWrittenSongs;
    END
END;
GO

DECLARE @DemoID INT;
SELECT @DemoID = ArtistID FROM Artists WHERE FullName = 'Demo Artist';
EXEC usp_AddSelfWrittenSongs @ArtistID = @DemoID, @Songs = 3;      -- 15 -> 18
SELECT * FROM AuditLog;
GO

DELETE FROM Artists WHERE FullName = 'Demo Artist';
SELECT ArtistID, FullName, SelfWrittenSongs FROM Artists;
GO

-- 5.4 MANUAL TRANSACTION (demonstration with ROLLBACK) ------------
BEGIN TRANSACTION;

    UPDATE Artists SET SelfWrittenSongs = 0 WHERE ArtistID = 3;
    SELECT ArtistID, StageName, SelfWrittenSongs FROM Artists WHERE ArtistID = 3;   -- 0 inside the transaction

ROLLBACK TRANSACTION;

SELECT ArtistID, StageName, SelfWrittenSongs FROM Artists WHERE ArtistID = 3;      -- the old value is back
GO
