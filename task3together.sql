USE MusicArtistsDB;
GO

-- 3.1 Statistics per group: COUNT, SUM, AVG, MAX + GROUP BY + ORDER BY DESC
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

-- 3.3 Genres: COUNT, SUM, AVG + GROUP BY + HAVING
--     ORDER BY descending (artists) and ascending (genre name)
SELECT
    ge.Name                          AS Genre,
    COUNT(a.ArtistID)                AS ArtistsCount,
    SUM(a.SelfWrittenSongs)          AS TotalSongs,
    AVG(a.SelfWrittenSongs)          AS AvgSongsPerArtist
FROM Genres ge
JOIN ArtistGenres ag ON ag.GenreID  = ge.GenreID
JOIN Artists      a  ON a.ArtistID  = ag.ArtistID
GROUP BY ge.Name
HAVING COUNT(a.ArtistID) >= 1
ORDER BY ArtistsCount DESC, ge.Name ASC;
GO

-- 3.4 Overall statistics: five aggregate functions
SELECT
    COUNT(*)              AS ArtistsCount,
    MIN(BirthDate)        AS OldestBirthDate,
    MAX(BirthDate)        AS YoungestBirthDate,
    AVG(SelfWrittenSongs) AS AvgSelfWrittenSongs,
    SUM(SelfWrittenSongs) AS TotalSelfWrittenSongs
FROM Artists;
GO

-- 3.2 Pagination: 3 artists per page, sorted by birth date (oldest first)
-- page 1
SELECT ArtistID, FullName, StageName, BirthDate
FROM Artists
ORDER BY BirthDate ASC, ArtistID
OFFSET 0 ROWS FETCH NEXT 3 ROWS ONLY;

-- page 2
SELECT ArtistID, FullName, StageName, BirthDate
FROM Artists
ORDER BY BirthDate ASC, ArtistID
OFFSET 3 ROWS FETCH NEXT 3 ROWS ONLY;
GO