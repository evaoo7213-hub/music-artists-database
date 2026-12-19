USE master;
GO
IF DB_ID('MusicArtistsDB') IS NOT NULL
BEGIN
    ALTER DATABASE MusicArtistsDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE MusicArtistsDB;
END
GO
CREATE DATABASE MusicArtistsDB;
GO
USE MusicArtistsDB;
GO

USE MusicArtistsDB;
GO

CREATE TABLE Agencies (
    AgencyID INT IDENTITY(1,1) PRIMARY KEY,
    Name     VARCHAR(100) NOT NULL,
    Country  VARCHAR(50)  NOT NULL
);

CREATE TABLE MusicGroups (
    GroupID   INT IDENTITY(1,1) PRIMARY KEY,
    GroupName VARCHAR(100) NOT NULL,
    AgencyID  INT          NOT NULL,
    DebutYear INT          NOT NULL,
    FOREIGN KEY (AgencyID) REFERENCES Agencies(AgencyID)
);

CREATE TABLE Artists (
    ArtistID         INT IDENTITY(1,1) PRIMARY KEY,
    FullName         VARCHAR(100) NOT NULL,
    StageName        VARCHAR(50)  NULL,
    BirthDate        DATE         NOT NULL,
    DebutYear        INT          NOT NULL CHECK (DebutYear >= 1990),
    YearsInIndustry  AS (YEAR(GETDATE()) - DebutYear),
    SelfWrittenSongs INT          NOT NULL DEFAULT 0 CHECK (SelfWrittenSongs >= 0),
    GroupID          INT          NULL,
    CreatedAt        DATETIME2(0) NOT NULL DEFAULT SYSDATETIME(),
    FOREIGN KEY (GroupID) REFERENCES MusicGroups(GroupID)
);

CREATE TABLE Genres (
    GenreID INT IDENTITY(1,1) PRIMARY KEY,
    Name    VARCHAR(50) NOT NULL
);

CREATE TABLE ArtistGenres (
    ArtistGenreID INT IDENTITY(1,1) PRIMARY KEY,
    ArtistID      INT NOT NULL,
    GenreID       INT NOT NULL,
    FOREIGN KEY (ArtistID) REFERENCES Artists(ArtistID),
    FOREIGN KEY (GenreID)  REFERENCES Genres(GenreID)
);


CREATE TABLE AuditLog (
    AuditID    INT IDENTITY(1,1) PRIMARY KEY,
    TableName  VARCHAR(50)  NOT NULL,
    RecordID   INT          NOT NULL,
    ColumnName VARCHAR(50)  NOT NULL,
    OldValue   VARCHAR(50)  NULL,
    NewValue   VARCHAR(50)  NULL,
    ChangedBy  VARCHAR(128) NULL,
    ChangedAt  DATETIME2(3) NOT NULL DEFAULT SYSDATETIME()
);


CREATE TABLE ArtistImportStaging (
    StagingID INT IDENTITY(1,1) PRIMARY KEY,
    FullName  VARCHAR(100) NOT NULL,
    BirthDate DATE         NOT NULL
);

CREATE UNIQUE NONCLUSTERED INDEX UX_Agencies_Name        ON Agencies(Name);
CREATE UNIQUE NONCLUSTERED INDEX UX_MusicGroups_Name     ON MusicGroups(GroupName);
CREATE UNIQUE NONCLUSTERED INDEX UX_Artists_FullName     ON Artists(FullName);
CREATE UNIQUE NONCLUSTERED INDEX UX_Genres_Name          ON Genres(Name);
CREATE UNIQUE NONCLUSTERED INDEX UX_ArtistGenres_Pair    ON ArtistGenres(ArtistID, GenreID);

CREATE NONCLUSTERED INDEX IX_MusicGroups_AgencyID ON MusicGroups(AgencyID);
CREATE NONCLUSTERED INDEX IX_Artists_GroupID      ON Artists(GroupID);
CREATE NONCLUSTERED INDEX IX_Artists_BirthDate    ON Artists(BirthDate);
CREATE NONCLUSTERED INDEX IX_ArtistGenres_GenreID ON ArtistGenres(GenreID);
GO
