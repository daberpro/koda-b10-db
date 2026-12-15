SELECT d.first_name || ' ' || d.last_name AS "name", COUNT(DISTINCT g.id) AS "total genre"
FROM directors d
JOIN movies m ON d.id = m.director_id
JOIN genres g ON m.genre_id = g.id
GROUP BY d.first_name, d.last_name;

SELECT a.first_name || ' ' || a.last_name AS "name"
FROM actors a
JOIN movies_actors ma ON a.id = ma.actor_id
GROUP BY a.first_name, a.last_name
HAVING COUNT(DISTINCT ma.role) > 5;

SELECT d.first_name || ' ' || d.last_name AS "name"
FROM directors d 
JOIN movies m ON m.director_id = d.id
GROUP BY d.first_name, d.last_name
ORDER BY COUNT(m.id) DESC
LIMIT 1;

SELECT extract(year FROM m.release_date) AS release_year, COUNT(*) AS total_movies
FROM movies m
GROUP BY extract(year FROM m.release_date)
ORDER BY total_movies DESC
LIMIT 1;

SELECT  m.title AS "movie_name", 
    string_agg(
        a.first_name || ' ' || a.last_name, 
        ', '
        ORDER BY a.first_name, a.last_name
    ) AS "actors"
FROM movies m
JOIN movies_actors ma ON m.id = ma.movie_id
JOIN actors a ON ma.actor_id = a.id
GROUP BY m.title;

