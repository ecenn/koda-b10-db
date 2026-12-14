-- ERD (https://dbdiagram.io/d/Movies-68aea65f1e7a611967ce40b3)

-- 1. tahun rilis lebih dari 2000
SELECT title, release_date
FROM movies
WHERE extract(year FROM release_date) > 2000;

-- 2. akhiran nama pertama 's'
SELECT last_name, first_name
FROM actors
WHERE lower(first_name) LIKE '%s';

-- 3. rating antara 5 & 7 dan tahun rilis 2004 sampai 2006
SELECT title, rating, release_date
FROM movies
WHERE rating BETWEEN 5.0 AND 7.0
AND extract(year FROM release_date) BETWEEN 2004 AND 2006;

-- 4. rating 6
SELECT title, rating
FROM movies
WHERE rating = 6.0;