-- ERD (https://dbdiagram.io/d/Movies-68aea65f1e7a611967ce40b3)

-- 1. directors dengan genres yang di-direct
SELECT CONCAT(d.first_name, ' ', d.last_name) AS directors, COUNT(DISTINCT g.id) AS total_genres
FROM movies m
JOIN directors d ON m.director_id = d.id
JOIN genres g ON m.genre_id = g.id
GROUP BY d.id, d.first_name, d.last_name;

-- 2. actors yang memiliki lebih dari 5 roles
SELECT CONCAT(a.first_name, ' ', a.last_name) AS actors, COUNT(r.role) AS total_roles
FROM movies_actors r
JOIN actors a ON r.actor_id = a.id
GROUP BY a.first_name, a.last_name
HAVING COUNT(r.role) > 5;

-- 3. directors paling produktif sepanjang masa (director dengan movies terbanyak)
SELECT CONCAT(d.first_name, ' ', d.last_name) AS most_productive_director, COUNT(m.title) AS total_movies
FROM movies m
JOIN directors d ON d.id = m.director_id
GROUP BY d.first_name, d.last_name
ORDER BY COUNT(m.title) DESC
LIMIT 1;

-- 4. tahun tersibuk sepanjang masa (tahun dengan movies terbanyak)
SELECT extract(year FROM m.release_date) AS most_busy_year, COUNT(m.title) AS total_movies
FROM movies m
GROUP BY extract(year FROM m.release_date)
ORDER BY COUNT(m.title) DESC
LIMIT 1;

-- 5. movies dengan genres yang dibuat menjadi 1 record menggunakan string_agg
SELECT m.title AS movies_title, STRING_AGG(CONCAT(a.first_name, ' ', a.last_name), ', ') AS actors
FROM movies m
JOIN movies_actors ON movies_actors.movie_id = m.id
JOIN actors a ON movies_actors.actor_id = a.id
GROUP BY m.title;