-- ERD (https://dbdiagram.io/d/Movies-68aea65f1e7a611967ce40b3)

-- 1. join directors & genres ke table movies, limit 50
SELECT *
FROM movies m
LEFT JOIN directors d ON m.director_id = d.id
LEFT JOIN genres g ON m.genre_id = g.id
LIMIT 50;

-- 2. join movies & roles berdasarkan actors
SELECT m.title, r.role, a.first_name, a.last_name
FROM movies m
JOIN movies_actors r ON m.id = r.movie_id
JOIN actors a ON r.actor_id = a.id;