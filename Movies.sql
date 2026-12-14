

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
