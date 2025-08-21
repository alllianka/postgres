--Количество исполнителей в каждом жанре
SELECT 
    g.name AS genre,
    COUNT(pg.perfomer_id) AS performer_count
FROM Genre g
LEFT JOIN Perfomer_Genre pg ON g.id = pg.genre_id
GROUP BY g.id, g.name
ORDER BY performer_count DESC;

--Количество треков, вошедших в альбомы 2019–2020 годов
SELECT COUNT(t.id) AS track_count
FROM Track t
JOIN Album a ON t.album_id = a.id
WHERE EXTRACT(YEAR FROM a.release_date) BETWEEN 2019 AND 2020;

--Средняя продолжительность треков по каждому альбому
SELECT 
    a.title AS album,
    AVG(t.duration) AS avg_duration
FROM Album a
JOIN Track t ON a.id = t.album_id
GROUP BY a.id, a.title
ORDER BY avg_duration DESC;

--Все исполнители, которые не выпускали альбомы в 2020 году
SELECT DISTINCT p.name
FROM Perfomer p
WHERE p.id NOT IN (
    SELECT pa.perfomer_id
    FROM Perfomer_Album pa
    JOIN Album a ON pa.album_id = a.id
    WHERE EXTRACT(YEAR FROM a.release_date) = 2020
)
ORDER BY p.name;

--Названия сборников, в которых присутствует конкретный исполнитель (например, Lady Gaga)Названия сборников, в которых присутствует конкретный исполнитель 
SELECT DISTINCT c.title AS compilation
FROM Compilation c
JOIN Compilation_Track ct ON c.id = ct.compilation_id
JOIN Track t ON ct.track_id = t.id
JOIN Album a ON t.album_id = a.id
JOIN Perfomer_Album pa ON a.id = pa.album_id
JOIN Perfomer p ON pa.perfomer_id = p.id
WHERE p.name = 'Lady Gaga'
ORDER BY c.title;