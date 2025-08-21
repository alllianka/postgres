--первый-Название и продолжительность самого длительного трека
SELECT title, duration
FROM Track
ORDER BY duration DESC
LIMIT 1;

--второй-Название треков, продолжительность которых не менее 3,5 минут (210 секунд)
SELECT title
FROM Track
WHERE duration >= 210;

--третий-Названия сборников, вышедших в период с 2018 по 2020 год включительно
SELECT title
FROM Compilation
WHERE EXTRACT(YEAR FROM release_date) BETWEEN 2018 AND 2020;

--четвертый-Исполнители, чьё имя состоит из одного слова
SELECT name
FROM Perfomer
WHERE name NOT LIKE '% %';

--пятый-Название треков, которые содержат слово «мой» или «my»
SELECT title
FROM Track
WHERE LOWER(title) LIKE '%my%';