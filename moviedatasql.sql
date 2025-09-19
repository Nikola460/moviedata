-- Drop table if exists (to avoid errors if re-running)
DROP TABLE IF EXISTS movies;

-- Create the table
CREATE TABLE movies (
    movie_id       INTEGER PRIMARY KEY,
    name           VARCHAR(255),
    genre          VARCHAR(100),
    rating         DECIMAL(3,1),
    year           INTEGER,
    duration       INTEGER,       -- in minutes
    available_on   VARCHAR(100),
    prize          VARCHAR(255)
);

-- Insert the 50 example rows

INSERT INTO movies (movie_id, name, genre, rating, year, duration, available_on, prize) VALUES
(1,  'Titanic',                                 'Romance / Drama',         7.8,  1997, 195, 'Netflix / Hulu / Prime (varies)',     '11 Oscars incl Best Picture, Best Director'),
(2,  'Gone with the Wind',                      'Historical / Romance',    8.1,  1939, 221, 'DVD / Classic channels',               '8 Competitive Oscars + Honorary'),
(3,  'Lawrence of Arabia',                      'Epic / Historical',        8.3,  1962, 222, 'Criterion / Classic film festivals',    'Best Picture Oscar; multiple major awards'),
(4,  '12 Angry Men',                            'Drama / Courtroom',        8.9,  1957, 96,  'Streaming / educational channels',       'Golden Bear; acclaimed screenplay etc.'),
(5,  'Schindler’s List',                        'Drama / War',              8.9,  1993, 195, 'Netflix / Prime / HBO (varies)',         'Multiple Oscars including Best Picture'),
(6,  'Parasite',                                'Thriller / Drama',          8.6,  2019, 132, 'Streaming / Theatres',                  '4 Oscars incl Best Picture, Best Director'),
(7,  'Green Book',                              'Drama / Comedy',            7.2,  2018, 130, 'Streaming',                             'Best Picture Oscar; Supporting Actor; Screenplay'),
(8,  'The Deer Hunter',                         'Drama / War',              8.2,  1978, 183, 'Classic DVD / streaming',               'Best Picture Oscar; many other awards'),
(9,  'Gandhi',                                  'Biography / Historical',    8.0,  1982, 191, 'Streaming / DVD',                        'Best Picture & Best Actor Oscars etc.'),
(10, 'The Lord of the Rings: The Return of the King', 'Fantasy / Adventure', 8.9, 2003, 201, 'Streaming / Theatres',            'Best Picture; many Oscars; epic trilogy end'),
(11, 'Ben‑Hur',                                 'Historical / Epic',         8.1,  1959, 222, 'Classic re‑releases / streaming',       '11 Oscars; classic epic status'),
(12, 'The Ten Commandments',                    'Biblical / Epic',           7.9,  1956, 220, 'Classic / DVD',                         'Nominated Best Picture; known for long runtime'),
(13, 'The Irishman',                            'Crime / Drama',             7.8,  2019, 209, 'Streaming',                             'Multiple Golden Globes & nominations; Best Picture nominee'),
(14, 'The Brutalist',                           'Drama',                     NULL, 2024, 215, 'Theatres / festivals',                  'Best Picture nominee 2025 Acad. Awards; long runtime noted'),
(15, 'Dune',                                    'Sci‑Fi / Adventure',         8.1,  2021, 156, 'HBO / streaming',                       'Won 6 Oscars: Sound, Visual Effects, Production Design etc.'),
(16, 'Seven Samurai',                           'Action / Drama',             8.6,  1954, 207, 'Specialty / classic cinema',            'Widely considered among greatest films; many awards & honors'),
(17, 'Rear Window',                             'Mystery / Thriller',         8.5,  1954, 112, 'Classic channels / streaming',          'Multiple Oscar nominations; Hitchcock classic'),
(18, 'City Lights',                             'Comedy / Romantic',          8.5,  1931, 87,  'Public domain / classic archives',        'Highly ranked in “best films” lists; various honors'),
(19, 'Dr. Strangelove',                         'Comedy / Satire',            8.4,  1964, 95,  'Streaming / classic collection',         'Oscar nominations; critical acclaim'),
(20, 'The Silence of the Lambs',                'Thriller / Crime',           8.6,  1991, 118, 'Streaming / DVD',                        '5 major Oscars: Best Picture, Director, Actor, Actress, Adapted Screenplay'),
(21, 'Forrest Gump',                            'Drama / Romance',            8.8,  1994, 142, 'Streaming / Theatres',                  'Multiple Oscars incl Best Picture; Best Actor etc.'),
(22, 'The Dark Knight',                         'Action / Crime',             9.0,  2008, 152, 'Prime / HBO / Streaming',                'Multiple awards; high ratings; many nominations'),
(23, 'Inception',                               'Sci‑Fi / Action',             8.8,  2010, 148, 'Streaming / Theatres',                   'Visual & technical Oscars; won sound, effects etc.'),
(24, 'Spirited Away',                           'Animation / Fantasy',         8.6,  2001, 125, 'Disney+ / Blu‑ray',                        'Best Animated Feature Oscar etc.'),
(25, 'Gladiator',                               'Action / Drama / Historical', 8.5,  2000, 155, 'Streaming / Theatres',                   'Best Picture Oscar; many other awards'),
(26, 'The Godfather',                           'Crime / Drama',               9.2,  1972, 175, 'Streaming / Classic packages',          'Best Picture & Best Actor etc.'),
(27, 'The Godfather Part II',                   'Crime / Drama',               9.0,  1974, 200, 'Streaming / Theatres',                   'Numerous Oscars; widely acclaimed'),
(28, 'The Green Mile',                          'Drama / Fantasy',             8.6,  1999, 189, 'Streaming / DVD',                        'Awards nominations; popular among critics'),
(29, 'Avatar',                                  'Sci‑Fi / Adventure',          7.8,  2009, 162, 'Streaming / Theatres',                   'Multiple technical Oscars; big box office'),
(30, 'Braveheart',                              'Historical / Warfare',        8.3,  1995, 178, 'Streaming / Theatres',                   'Best Picture & Director; other awards'),
(31, 'Million Dollar Baby',                     'Drama / Sport',               8.1,  2004, 132, 'Streaming / documentaries',             'Best Picture; multiple acting awards'),
(32, 'No Country for Old Men',                  'Crime / Drama',               8.1,  2007, 122, 'Streaming',                             'Best Picture; many nominations'),
(33, 'The Departed',                            'Crime / Thriller',            8.5,  2006, 151, 'Streaming / Theatres',                   'Best Picture Oscar; many other awards'),
(34, 'Casablanca',                              'Romance / Drama',             8.5,  1942, 102, 'Classic channel / streaming',          'Best Picture & Best Director Oscars etc.'),
(35, 'West Side Story',                         'Musical / Drama',             8.5,  1961, 153, 'Theatres / streaming / re‑release',       'Multiple Oscars; Best Picture etc.'),
(36, 'The Artist',                              'Drama / Romance / Silent',     7.9,  2011, 100, 'Streaming / specialty cinema',           'Best Picture Oscar; silent film revival acclaim'),
(37, '12 Years a Slave',                        'Biography / Historical',      8.1,  2013, 134, 'Streaming / streaming originals',        'Best Picture; supporting actor; other awards'),
(38, 'American Beauty',                         'Drama',                       8.3,  1999, 122, 'Streaming / DVD',                        'Oscars for Best Picture, Director, Screenplay etc.'),
(39, 'Chicago',                                 'Musical / Crime Drama',       7.2,  2002, 113, 'Streaming / DVD / musicals',             'Best Picture; Academy and Golden Globe awards'),
(40, 'A Beautiful Mind',                        'Biography / Drama',           8.2,  2001, 135, 'Streaming / Prime / DVD',                 'Best Picture; acting & screenplay Oscars'),
(41, 'The King’s Speech',                       'Biography / Drama',            8.0,  2010, 118, 'Streaming / Theatres',                   'Best Picture; Best Actor etc.'),
(42, 'Slumdog Millionaire',                     'Drama / Romance',             8.0,  2008, 120, 'Streaming / Prime etc.',             'Multiple Oscars incl Best Picture; Best Original Song etc.'),
(43, 'The Social Network',                     'Biography / Drama',            7.7,  2010, 120, 'Streaming / DVD / digital',            'Many awards including Best Adapted Screenplay, Golden Globes etc.'),
(44, 'Spotlight',                               'Biography / Drama',            8.1,  2015, 129, 'Streaming / Prime etc.',             'Best Picture; many other awards'),
(45, 'Moonlight',                               'Drama',                       7.4,  2016, 111, 'Streaming / Netflix etc.',              'Best Picture; acting awards etc.'),
(46, 'The Shape of Water',                      'Fantasy / Drama',             7.3,  2017, 123, 'Streaming / Theatres',                  'Best Picture; Best Director etc.'),
(47, 'Birdman',                                 'Comedy / Drama',             7.7,  2014, 119, 'Streaming / Prime etc.',             'Best Picture; unique cinematography etc.'),
(48, 'The Revenant',                             'Adventure / Drama',           8.0,  2015, 156, 'Streaming / Theatres',                  'Best Actor Oscar; cinematography etc.'),
(49, 'Joker',                                    'Crime / Drama / Thriller',     8.4,  2019, 122, 'Streaming / Theatres',                  'Golden Lion; Oscar for Best Actor etc.');

-- Optionally verify data
SELECT * FROM movies;

--•	What are the top 5 highest-rated movies?
-- Show the movie(s) with the highest rating
SELECT *
FROM movies
WHERE rating = (SELECT MAX(rating) FROM movies);
LI

