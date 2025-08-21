-- Жанры (≥3)
INSERT INTO Genre (id, name) VALUES
(1, 'Pop'),
(2, 'Hip-Hop'),
(3, 'Rock'),
(4, 'Electronic');

-- Исполнители (≥4)
INSERT INTO Perfomer (id, name) VALUES
(1, 'Katy Perry'),
(2, 'Eminem'),
(3, 'Linkin Park'),
(4, 'Calvin Harris'),
(5, 'Lady Gaga');

-- Альбомы (≥3)
INSERT INTO Album (id, title, release_date) VALUES
(1, 'Teenage Dream', '2010-08-24'),
(2, 'The Marshall Mathers LP', '2000-05-23'),
(3, 'Meteora', '2003-03-25'),
(4, '18 Months', '2012-10-26');

-- Треки (≥6)
INSERT INTO Track (id, title, duration, album_id) VALUES
(1, 'Roar', 270, 1),
(2, 'Dark Horse', 226, 1),
(3, 'Without Me', 318, 2),
(4, 'Lose Yourself', 322, 2),
(5, 'Numb', 187, 3),
(6, 'Somewhere I Belong', 219, 3),
(7, 'We Found Love', 228, 4),
(8, 'Sweet Nothing', 280, 4);

-- Сборники (≥4)
INSERT INTO Compilation (id, title, release_date) VALUES
(1, 'Hits of 2010s', '2019-01-15'),
(2, 'Best Rap Songs', '2020-03-10'),
(3, 'Rock Legends', '2018-07-07'),
(4, 'Dance Party Mix', '2021-11-30');

-- Связь: исполнитель — жанр
INSERT INTO Perfomer_Genre (perfomer_id, genre_id) VALUES
(1, 1),  -- Katy Perry — Pop
(2, 2),  -- Eminem — Hip-Hop
(3, 3),  -- Linkin Park — Rock
(4, 4),  -- Calvin Harris — Electronic
(5, 1),  -- Lady Gaga — Pop
(5, 3);  -- Lady Gaga — Rock (многие-ко-многим)

-- Связь: исполнитель — альбом
INSERT INTO Perfomer_Album (perfomer_id, album_id) VALUES
(1, 1),  -- Katy Perry — Teenage Dream
(2, 2),  -- Eminem — The Marshall Mathers LP
(3, 3),  -- Linkin Park — Meteora
(4, 4),  -- Calvin Harris — 18 Months
(5, 1),  -- Lady Gaga — Teenage Dream (допустим, гость)
(3, 2);  -- Linkin Park — Eminem (ремикс, например)

-- Связь: сборник — трек
INSERT INTO Compilation_Track (compilation_id, track_id) VALUES
(1, 1),  -- Hits of 2010s — Roar
(1, 2),  -- Dark Horse
(1, 7),  -- We Found Love

(2, 3),  -- Best Rap Songs — Without Me
(2, 4),  -- Lose Yourself

(3, 5),  -- Rock Legends — Numb
(3, 6),  -- Somewhere I Belong

(4, 7),  -- Dance Party Mix — We Found Love
(4, 8);  -- Sweet Nothing