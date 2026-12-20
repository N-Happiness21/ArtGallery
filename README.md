# ArtGallery Database

A SQL Server database project that models an art gallery: artists, genres, artworks, exhibitions, and the entries that link artworks to exhibitions. Includes sample data and analytical queries.

---

## Overview

This project demonstrates core SQL Server concepts:

- Database and table creation
- Primary keys with `IDENTITY` seeds (different starting values and increments)
- Foreign keys linking related tables
- `NOT NULL` constraints
- Sample data insertion
- `UPDATE` and `DELETE` operations
- Multi-table `INNER JOIN` queries
- Aggregation with `COUNT`, `GROUP BY`, `HAVING`, and `ORDER BY`
- `LEFT JOIN` for including zero-count rows

---

## Database Schema

### Table: `Artist`

Stores the artist's name and surname.

| Column | Type | Constraints |
|---|---|---|
| `artist_ID` | `INT IDENTITY(1,1)` | Primary Key |
| `artist_Name` | `VARCHAR(100)` | NOT NULL |
| `artist_Surname` | `VARCHAR(200)` | NOT NULL |

### Table: `Genre`

Stores genre descriptions.

| Column | Type | Constraints |
|---|---|---|
| `genre_ID` | `INT IDENTITY(100,1)` | Primary Key (starts at 100) |
| `genre_Description` | `VARCHAR(500)` | NOT NULL |

### Table: `Artwork`

Stores artwork titles and links to an artist and a genre.

| Column | Type | Constraints |
|---|---|---|
| `artwork_ID` | `INT IDENTITY(200,1)` | Primary Key (starts at 200) |
| `artwork_Title` | `VARCHAR(100)` | NOT NULL |
| `artist_ID` | `INT` | Foreign Key → `Artist(artist_ID)` |
| `genre_ID` | `INT` | Foreign Key → `Genre(genre_ID)` |

### Table: `Exhibition`

Stores exhibition descriptions.

| Column | Type | Constraints |
|---|---|---|
| `exhibition_ID` | `INT IDENTITY(10,1)` | Primary Key (starts at 10) |
| `exhibition_description` | `VARCHAR(500)` | NOT NULL |

### Table: `Entry`

Links artworks to exhibitions (many-to-many bridge table).

| Column | Type | Constraints |
|---|---|---|
| `entry_ID` | `INT IDENTITY(1,1)` | Primary Key |
| `artwork_ID` | `INT` | Foreign Key → `Artwork(artwork_ID)` |
| `exhibition_ID` | `INT` | Foreign Key → `Exhibition(exhibition_ID)` |

---

## Entity Relationships

- One **artist** can create many **artworks**
- One **genre** can describe many **artworks**
- One **artwork** can appear in many **exhibitions** (via `Entry`)
- One **exhibition** can contain many **artworks** (via `Entry`)

---

## Sample Data

### Artists (5)

| artist_ID | Name | Surname |
|---|---|---|
| 1 | Happiness | Smith → **Star** (updated) |
| 2 | Samantha | Zulu |
| 3 | Siphosethu | King |
| 4 | Moon | Ndlovu |
| 5 | Brian | Elephant |

### Genres (4)

| genre_ID | Description |
|---|---|
| 100 | History Painting |
| 101 | Marine |
| 102 | Landscape |
| 103 | Still Life |

### Artworks (23)

Grouped by genre:

- **History Painting (100):** Weeping Men, Past Lives, WW5, Two People, Gregory and I, Portrait of Renda Moor
- **Marine (101):** The Great Waters, Sunken Ship, Sea Life, Under the Sea, Ocean Waves
- **Landscape (102):** Open Life, Still Night, Red Canna, Farm with Pigs, Water Lillies, Open Veld
- **Still Life (103):** Flower Vase, Fruits in a Basket, Grass, Lemons to Lemonade, Cheers Around, Bakes Goods

### Exhibitions (17)

Descriptions include: History, Modern Masters, Surrealism, Nature and Art, Art in the Digital Age, Mixed genre, Women in art, International art show 2026, Contemporary Art Fair 2026, Portrait Gallery 2026, Tell a story, Life appreciation, State of the art, Water portraits, Painting Exhibition 2026, Show your art, African Art Exhibition.

### Entries

Artworks are linked to exhibitions through the `Entry` table (e.g. artwork `200` appears in exhibitions `10`, `20`, and `26`).

---

## Data Modifications

### Update

```sql
update Artist
set artist_Surname = 'Star'
where artist_ID = 1;
```
  
## Author

**Ntokozo Happiness Tshabalala** 



