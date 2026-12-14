SELECT d.first_name,
       d.last_name,
       g.name AS "genre",
       m.title,
       m.release_date,
       m.rating
FROM genres g
JOIN movies m ON g.id = m.genre_id
JOIN directors d ON m.director_id = d.id
LIMIT 50;


SELECT a.first_name,
       a.last_name,
       ma.role,
       m.title,
       m.release_date,
       m.rating
FROM actors a
JOIN movies_actors ma ON a.id = ma.actor_id
JOIN movies m ON ma.movie_id = m.id;