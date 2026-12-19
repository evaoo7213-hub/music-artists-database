USE MusicArtistsDB;
GO

-- COUNT, SUM, AVG, MAX + GROUP BY + ORDER BY DESC
SELECT
    g.GroupName,
    COUNT(a.ArtistID)                                   AS Members,
    SUM(a.SelfWrittenSongs)                             AS TotalSongs,
    AVG(CAST(a.YearsInIndustry AS DECIMAL(5,2)))        AS AvgYearsInIndustry,
    MAX(a.SelfWrittenSongs)                             AS MostSongsByOneArtist
FROM MusicGroups g
JOIN Artists a ON a.GroupID = g.GroupID
GROUP BY g.GroupName
ORDER BY TotalSongs DESC;
GO

SELECT
    ge.Name                          AS Genre,
    COUNT(a.ArtistID)                AS ArtistsCount,
    SUM(a.SelfWrittenSongs)          AS TotalSongs,
    AVG(a.SelfWrittenSongs)          AS AvgSongsPerArtist
FROM Genres ge
JOIN ArtistGenres ag ON ag.GenreID  = ge.GenreID
JOIN Artists      a  ON a.ArtistID  = ag.ArtistID
GROUP BY ge.Name
HAVING COUNT(a.ArtistID) >= 2
ORDER BY ArtistsCount DESC, ge.Name ASC;
GO

SELECT
    COUNT(*)              AS ArtistsCount,
    MIN(BirthDate)        AS OldestBirthDate,
    MAX(BirthDate)        AS YoungestBirthDate,
    AVG(SelfWrittenSongs) AS AvgSelfWrittenSongs,
    SUM(SelfWrittenSongs) AS TotalSelfWrittenSongs
FROM Artists;
GO

-- sorted by birth date (oldest first)
SELECT ArtistID, FullName, StageName, BirthDate
FROM Artists
ORDER BY BirthDate ASC, ArtistID
OFFSET 0 ROWS FETCH NEXT 3 ROWS ONLY;

SELECT ArtistID, FullName, StageName, BirthDate
FROM Artists
ORDER BY BirthDate ASC, ArtistID
OFFSET 3 ROWS FETCH NEXT 3 ROWS ONLY;
GO