-- 1. List all users subscribed to the Premium plan?

SELECT 
	name, email
FROM
	Users
WHERE plan = 'Premium';
	
-- 2. Retrieve all movies in the Drama genre with a rating higher than 8.5:
SELECT
	title,
    genre,
    rating
FROM
	Movies
WHERE genre = 'Drama' AND rating >8.5;
-- 3. Find the average rating of all movies released after 2015:
SELECT
	AVG(rating) AS Avg_rating
FROM
	Movies
WHERE release_year > 2015;

-- 4. List the names of users who have watched the movie Stranger Things along with their completion percentage:
SELECT
	U.name,
    U.email,
    M.title,
    WH.completion_percentage
FROM
	Users U
JOIN
	WatchHistory wh ON U.user_id = WH. user_id
JOIN
	Movies m ON WH.movie_id = m.movie_id
Where m.title = 'Stranger Things';

-- 5. Find the name of the user(s) who rated a movie the highest among all reviews:

SELECT
	U.name,
    U.email
From Users U
JOIN Reviews R ON U.user_id = R.user_id
WHERE R.rating = (SELECT MAX(rating) FROM Reviews);

-- 6. Calculate the number of movies watched by each user and sort by the highest count:

SELECT
	U.name,
    U.email,
    COUNT(WH.watch_id) AS Movies_watched
FROM Users U
JOIN
	WatchHistory WH ON U.user_id = WH.user_id
GROUP BY U.user_id
ORDER BY movies_watched DESC;

-- 7.List all movies watched by John Doe, including their genre, rating, and his completion percentage:

SELECT
	U.name,
    M.title,
    M.genre,
    M.rating,
    WH.completion_percentage
FROM
	Movies m 
JOIN
	WatchHistory WH ON WH.movie_id = M.movie_id
JOIN
	Users u ON U.user_id = WH.user_id
WHERE U.name = 'John Doe';

-- 8.Update the movie's rating for Stranger Things:

UPDATE Movies
SET rating = '9'
WHERE title = 'Stranger Things';
-- 9.Remove all reviews for movies with a rating below 4.0:

DELETE FROM Reviews
WHERE rating < 4.0;

-- 10. Fetch all users who have reviewed a movie but have not watched it completely (completion percentage < 100):

SELECT 
	U.name
FROM
	Users U
JOIN
	Reviews R ON U.user_id = R.user_id
JOIN
	WatchHistory WH ON WH.user_id = U.user_id AND R.Movie_id = WH.movie_id
WHERE 
	WH.completion_percentage < 100;
    
-- 11. List all movies watched by John Doe along with their genre and his completion percentage:
SELECT
	U.name,
    M.title,
    M.genre,
    M.rating,
    WH.completion_percentage
FROM
	Movies m 
JOIN
	WatchHistory WH ON WH.movie_id = M.movie_id
JOIN
	Users u ON U.user_id = WH.user_id
WHERE U.name = 'John Doe';


-- 12.Retrieve all users who have reviewed the movie Stranger Things, including their review text and rating:
SELECT
	U.name,
    U.email,
    R.review_text,
    R.rating
FROM
	Users U
JOIN
	Reviews R ON U.user_id = R.user_id
JOIN
	Movies m ON R.movie_id = m.movie_id
Where m.title = 'Stranger Things';

-- 13. Fetch the watch history of all users, including their name, email, movie title, genre, watched date, and completion percentage:

SELECT 
	U.name,
    U.email,
    M.title,
    M.genre,
    WH.watched_date,
    WH.Completion_percentage
FROM
	Users U
JOIN
	WatchHistory WH ON U.user_id = WH.user_id
JOIN 
	Movies M ON WH.movie_id = M.movie_id;
	
-- 14.List all movies along with the total number of reviews and average rating for each movie, including only movies with at least two reviews:

SELECT
	M.title,
    COUNT(R.review_id) AS total_reviews, 
    AVG(R.rating) AS average_rating 
FROM 
	Movies M
JOIN 
	Reviews R ON M.movie_id = R.movie_id
GROUP BY 
	M.movie_id
HAVING 
	COUNT(R.review_id) >= 2;
