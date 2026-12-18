USE MusicArtistsDB;
GO

-- 4.1 INNER JOIN (two tables): artists with their group
SELECT a.FullName, a.StageName, g.GroupName
FROM Artists a
INNER JOIN MusicGroups g ON g.GroupID = a.GroupID
ORDER BY g.GroupName, a.FullName;
GO

-- 4.2 LEFT JOIN (two tables): ALL artists, also those without a group.
-- Right now every artist belongs to a group, so (no group) does not
-- appear; a solo artist would still be kept thanks to the LEFT JOIN.
SELECT a.ArtistID, a.FullName, ISNULL(g.GroupName, '(no group)') AS GroupName
FROM Artists a
LEFT JOIN MusicGroups g ON g.GroupID = a.GroupID
ORDER BY a.ArtistID;
GO

-- 4.3 RIGHT JOIN (two tables): ALL agencies with the number of their groups.
-- Every agency has a group right now; an agency without groups
-- would still be kept thanks to the RIGHT JOIN (with 0 groups).
SELECT ag.AgencyID, ag.Name AS Agency, COUNT(g.GroupID) AS GroupsCount
FROM MusicGroups g
RIGHT JOIN Agencies ag ON ag.AgencyID = g.AgencyID
GROUP BY ag.AgencyID, ag.Name
ORDER BY ag.AgencyID;
GO

-- 4.4 JOIN of three tables: artist, group and agency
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

-- 4.5 VIEW that combines 3 tables (Artists + MusicGroups + Agencies)
-- LEFT JOINs keep artists without a group in the view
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