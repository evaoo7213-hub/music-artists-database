USE MusicArtistsDB;
GO

-- INSERT
INSERT INTO Agencies (Name, Country) VALUES
('SM Entertainment',  'South Korea'),
('JYP Entertainment', 'South Korea'),
('Independent',       'Ukraine'); 

INSERT INTO MusicGroups (GroupName, AgencyID, DebutYear) VALUES
('NCT',               1, 2016),
('Stray Kids',        2, 2018),
('Valentin Strykalo', 3, 2010);

INSERT INTO Genres (Name) VALUES
('K-pop'),
('Hip-hop'),
('R&B'),
('EDM'),
('Pop'),
('Rock');

INSERT INTO Artists (FullName, StageName, BirthDate, DebutYear, SelfWrittenSongs, GroupID) VALUES
('Lee Donghyuck',  'Haechan',           '2000-06-06', 2016,   5, 1),
('Mark Lee',       'Mark',              '1999-08-02', 2016,  82, 1), 
('Bang Chan',      'Bang Chan',         '1997-10-03', 2018, 245, 2),
('Han Jisung',     'Han',               '2000-09-14', 2018, 204, 2),
('Seo Changbin',   'Changbin',          '1999-08-11', 2018, 207, 2),
('Yurii Kaplan',   'Valentin Strykalo', '1988-10-02', 2010,   58, 3); 

INSERT INTO ArtistGenres (ArtistID, GenreID) VALUES
(1, 1), (1, 3),
(2, 1), (2, 2),
(3, 1), (3, 2), (3, 4),
(4, 1), (4, 2),
(5, 1), (5, 2),
(6, 6), (6, 5);     

SELECT * FROM Agencies;
SELECT * FROM MusicGroups;
SELECT * FROM Genres;
SELECT * FROM Artists;
SELECT * FROM ArtistGenres;
GO

-- UPDATE
UPDATE Artists
SET SelfWrittenSongs = 100
WHERE FullName = 'Mark Lee';

UPDATE a
SET a.DebutYear = g.DebutYear
FROM Artists a
JOIN MusicGroups g ON g.GroupID = a.GroupID
WHERE a.GroupID = 2;

SELECT ArtistID, FullName, StageName, SelfWrittenSongs, GroupID FROM Artists;
GO

-- DELETE
INSERT INTO Artists (FullName, StageName, BirthDate, DebutYear, SelfWrittenSongs, GroupID)
VALUES ('Test Artist', 'Test', '2001-01-01', 2022, 0, NULL);
SELECT * FROM Artists;                       

DELETE FROM Artists WHERE FullName = 'Test Artist';
SELECT * FROM Artists;       

-- TRUNCATE
INSERT INTO ArtistImportStaging (FullName, BirthDate) VALUES
('Import Test A', '2000-01-01'),
('Import Test B', '2001-02-02'),
('Import Test C', '2002-03-03');

SELECT * FROM ArtistImportStaging;      

TRUNCATE TABLE ArtistImportStaging;

SELECT * FROM ArtistImportStaging;     
GO