-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================
DROP DATABASE IF EXISTS music_library;
CREATE DATABASE music_library;
\c music_library


-- ============================================================
-- Step 2: Create the table
-- ============================================================
DROP TABLE IF EXISTS songs;

CREATE TABLE songs (
    song_id         SERIAL          PRIMARY KEY,
    title           TEXT            NOT NULL,
    artist          TEXT            NOT NULL,
    genre           TEXT            NOT NULL,
    year            INT             NOT NULL,
    duration_seconds INT            NOT NULL,
    streams         INT             DEFAULT 0,
    explicit        BOOLEAN         DEFAULT FALSE,
    spotify_url     TEXT            UNIQUE
);


-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================
INSERT INTO songs (title, artist, genre, year, duration_seconds, streams, explicit, spotify_url) VALUES
('Save Me', 'BTS', 'pop', 2016, 218, 620000000, FALSE, 'https://open.spotify.com/track/7bxGcILuAjkZzaveU28ZJS'),
('No More Dream', 'BTS', 'k-pop', 2013, 212, 400000000, FALSE, 'https://open.spotify.com/track/3MjUtNVVq3C8XmTvAbnSGQ'),
('N.O', 'BTS', 'hip-hop', 2013, 199, 350000000, FALSE, 'https://open.spotify.com/track/6f4XNFqP2La0dpaeFYFMWU'),
('Boy In Luv', 'BTS', 'k-pop', 2014, 212, 500000000, FALSE, 'https://open.spotify.com/track/4Oun2ylbjFKMPTiaSbbCih'),
('Danger', 'BTS', 'hip-hop', 2014, 229, 420000000, FALSE, 'https://open.spotify.com/track/1TfqLAPs4K3s2rJMoCokcE'),
('I Need U', 'BTS', 'k-pop', 2015, 213, 750000000, FALSE, 'https://open.spotify.com/track/3wQnyXNFXNUEOBt1pb4urq'),
('Dope', 'BTS', 'k-pop', 2015, 213, 680000000, FALSE, 'https://open.spotify.com/track/4o3Ao6wY5fbJR32fQKabfQ'),
('Butterfly', 'BTS', 'k-pop', 2015, 255, 550000000, FALSE, 'https://open.spotify.com/track/3bjg5cbmuwDoS7e2dAWyRG');
