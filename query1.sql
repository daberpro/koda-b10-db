

CREATE TABLE IF NOT EXISTS "directors" (
  "id" int PRIMARY KEY,
  "first_name" varchar NOT NULL,
  "last_name" varchar
);

CREATE TABLE IF NOT EXISTS "genres" (
  "id" int PRIMARY KEY,
  "name" varchar
);


CREATE TABLE IF NOT EXISTS "movies" (
  "id" int PRIMARY KEY,
  "title" varchar(100) NOT NULL,
  "release_date" timestamp NOT NULL,
  "rating" decimal DEFAULT 0.0,
  "director_id" int REFERENCES "directors" ("id"),
  "genre_id" int REFERENCES "genres" ("id")
);

CREATE TABLE IF NOT EXISTS "actors" (
  "id" int PRIMARY KEY,
  "first_name" varchar(10) NOT NULL,
  "last_name" varchar(10)
);

CREATE TABLE IF NOT EXISTS "movies_actors" (
  "movie_id" int REFERENCES "movies" ("id"),
  "actor_id" int REFERENCES "actors" ("id"),
  "role" varchar(10)
);


SELECT title, release_date, rating
FROM movies 
WHERE extract(year FROM release_date) > 2000;

SELECT first_name, last_name 
FROM actors 
WHERE lower(first_name) LIKE '%s';

SELECT title, release_date, rating
FROM movies 
WHERE rating > 5.0 
      AND rating < 7.0 
      AND extract(year FROM release_date) BETWEEN 2004 AND 2006;

SELECT title, release_date, rating
FROM movies 
WHERE rating = 6.0;