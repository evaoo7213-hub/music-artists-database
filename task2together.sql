USE MusicArtistsDB;
GO

-- 2.1 INSERT (multi-row inserts) -------------------------------
-- AgencyID order: 1 SM, 2 JYP, 3 Independent
INSERT INTO Agencies (Name, Country) VALUES
('SM Entertainment',  'South Korea'),
('JYP Entertainment', 'South Korea'),
('Independent',       'Ukraine');       -- assumption: no label found for Valentin Strykalo

-- GroupID order: 1 NCT, 2 Stray Kids, 3 Valentin Strykalo
INSERT INTO MusicGroups (GroupName, AgencyID, DebutYear) VALUES
('NCT',               1, 2016),
('Stray Kids',        2, 2018),
('Valentin Strykalo', 3, 2010);

-- GenreID order: 1 K-pop, 2 Hip-hop, 3 R&B, 4 EDM, 5 Pop, 6 Rock
INSERT INTO Genres (Name) VALUES
('K-pop'),
('Hip-hop'),
('R&B'),
('EDM'),
('Pop'),
('Rock');

INSERT INTO Artists (FullName, StageName, BirthDate, DebutYear, SelfWrittenSongs, GroupID) VALUES
('Lee Donghyuck',  'Haechan',           '2000-06-06', 2016,   5, 1),
('Mark Lee',       'Mark',              '1999-08-02', 2016,  82, 1),   -- 82 = old tracked count, corrected to 100 in section 2.2
('Bang Chan',      'Bang Chan',         '1997-10-03', 2018, 245, 2),
('Han Jisung',     'Han',               '2000-09-14', 2018, 204, 2),
('Seo Changbin',   'Changbin',          '1999-08-11', 2018, 207, 2),
('Yurii Kaplan',   'Valentin Strykalo', '1988-10-02', 2010,   58, 3); 

-- ArtistID order: 1 Haechan, 2 Mark, 3 Bang Chan, 4 Han, 5 Changbin, 6 Yurii Kaplan
INSERT INTO ArtistGenres (ArtistID, GenreID) VALUES
(1, 1), (1, 3),
(2, 1), (2, 2),
(3, 1), (3, 2), (3, 4),
(4, 1), (4, 2),
(5, 1), (5, 2),
(6, 6), (6, 5);       -- Yurii Kaplan: Rock and Pop

SELECT * FROM Agencies;
SELECT * FROM MusicGroups;
SELECT * FROM Genres;
SELECT * FROM Artists;
SELECT * FROM ArtistGenres;
GO

-- 2.2 UPDATE ----------------------------------------------------
-- update one specific field of one row:
-- Mark Lee stays in NCT, his song count is corrected from 82 to 100
UPDATE Artists
SET SelfWrittenSongs = 100
WHERE FullName = 'Mark Lee';

-- update several rows by a condition AND using another table:
-- take the debut year from the group (3 rows: all Stray Kids members)
UPDATE a
SET a.DebutYear = g.DebutYear
FROM Artists a
JOIN MusicGroups g ON g.GroupID = a.GroupID
WHERE a.GroupID = 2;

SELECT ArtistID, FullName, StageName, SelfWrittenSongs, GroupID FROM Artists;
GO

-- 2.3 DELETE (conditional)
INSERT INTO Artists (FullName, StageName, BirthDate, DebutYear, SelfWrittenSongs, GroupID)
VALUES ('Test Artist', 'Test', '2001-01-01', 2022, 0, NULL);
SELECT * FROM Artists;                       -- 7 rows

DELETE FROM Artists WHERE FullName = 'Test Artist';
SELECT * FROM Artists;                       -- back to 6 rows
GO

-- 2.3 TRUNCATE (removes ALL rows and resets the IDENTITY counter) -
INSERT INTO ArtistImportStaging (FullName, BirthDate) VALUES
('Import Test A', '2000-01-01'),
('Import Test B', '2001-02-02'),
('Import Test C', '2002-03-03');

SELECT * FROM ArtistImportStaging;      -- 3 rows

TRUNCATE TABLE ArtistImportStaging;

SELECT * FROM ArtistImportStaging;      -- 0 rows
GO