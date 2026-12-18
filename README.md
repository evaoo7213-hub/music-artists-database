# Music Artists Database (SQL Server)

A relational database for a small music business: artists, their groups, agencies and genres.
Written in T-SQL for Microsoft SQL Server.

## Schema

```mermaid
erDiagram
  Agencies ||--o{ MusicGroups : signs
  MusicGroups |o--o{ Artists : "has members"
  Artists ||--o{ ArtistGenres : performs
  Genres ||--o{ ArtistGenres : "is performed in"
  Agencies { int AgencyID PK
    varchar Name UK
    varchar Country }
  MusicGroups { int GroupID PK
    varchar GroupName UK
    int AgencyID FK
    int DebutYear }
  Artists { int ArtistID PK
    varchar FullName UK
    varchar StageName
    date BirthDate
    int DebutYear
    int YearsInIndustry
    int SelfWrittenSongs
    int GroupID FK }
  Genres { int GenreID PK
    varchar Name UK }
  ArtistGenres { int ArtistGenreID PK
    int ArtistID FK
    int GenreID FK }
```

`YearsInIndustry` is a computed column (current year minus `DebutYear`).
`ArtistGenres` is the junction table of the many-to-many relationship between artists and genres.
`AuditLog` (filled by a trigger) and `ArtistImportStaging` (used to demonstrate `TRUNCATE`) are helper tables.

## Files (run in this order)

| File | Content |
|---|---|
| `task1together.sql` | database, tables (PK, FK, junction table, data types), unique and non-unique indexes |
| `task2together.sql` | multi-row `INSERT`, `UPDATE`, `DELETE`, `TRUNCATE` |
| `task3together.sql` | `SELECT` with COUNT / SUM / AVG / MIN / MAX, `GROUP BY`, `HAVING`, `ORDER BY` ASC and DESC, pagination (`OFFSET ... FETCH NEXT`) |
| `task4together.sql` | `INNER`, `LEFT`, `RIGHT JOIN`, three-table join, view `vw_ArtistProfile` |
| `task5together.sql` | function `fn_Age`, procedure `usp_AddSelfWrittenSongs` with a manual transaction, trigger `trg_Artists_SongsChange` |

## Data sources

Birth dates, stage names and debut years come from Wikipedia. `SelfWrittenSongs` is the number of songs
registered under the artist's name in KOMCA (Korea Music Copyright Association) where available.

## How to run

1. Open SQL Server Management Studio and connect to your server.
2. Open the files in the order above and execute each one (or run it block by block).
3. The first file drops and recreates `MusicArtistsDB`, so the whole project can be re-run at any time.
