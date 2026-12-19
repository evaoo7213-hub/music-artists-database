USE MusicArtistsDB;
GO

-- INNER JOIN (two tables): artists with their group
SELECT a.FullName, a.StageName, g.GroupName
FROM Artists a
INNER JOIN MusicGroups g ON g.GroupID = a.GroupID
ORDER BY g.GroupName, a.FullName;
GO

-- LEFT JOIN (two tables): ALL artists, also those without a group.
SELECT a.ArtistID, a.FullName, ISNULL(g.GroupName, '(no group)') AS GroupName
FROM Artists a
LEFT JOIN MusicGroups g ON g.GroupID = a.GroupID
ORDER BY a.ArtistID;
GO

-- RIGHT JOIN (two tables): ALL agencies with the number of their groups.
SELECT ag.AgencyID, ag.Name AS Agency, COUNT(g.GroupID) AS GroupsCount
FROM MusicGroups g
RIGHT JOIN Agencies ag ON ag.AgencyID = g.AgencyID
GROUP BY ag.AgencyID, ag.Name
ORDER BY ag.AgencyID;
GO

-- JOIN of three tables: artist, group and agency
SELECT
    a.FullName,
    a.StageName,
    g.GroupName,
    ag.Name    AS Agency,
    ag.Country
FROM Artists a
JOIN MusicGroups g ON g.GroupID  = a.GroupID
JOIN Agencies    ag ON ag.AgencyID = g.AgencyID
ORDER BY ag.Name, g.GroupName, a.FullName;
GO

-- VIEW that combines 3 tables (Artists + MusicGroups + Agencies)
CREATE VIEW vw_ArtistProfile AS
SELECT
    a.ArtistID,
    a.FullName,
    a.StageName,
    a.BirthDate,
    a.YearsInIndustry,
    a.SelfWrittenSongs,
    g.GroupName,
    ag.Name AS Agency
FROM Artists a
LEFT JOIN MusicGroups g  ON g.GroupID   = a.GroupID
LEFT JOIN Agencies    ag ON ag.AgencyID = g.AgencyID;
GO

SELECT * FROM vw_ArtistProfile ORDER BY ArtistID;
GO