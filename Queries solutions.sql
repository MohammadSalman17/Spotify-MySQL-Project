##-------- QUERIES --------

-- solution 1 
SELECT plans.plan_name,plans.price,users.email FROM plans,users
WHERE plans.plan_name = 'premium';

-- solution 2 
SELECT email FROM users
WHERE plan_id = 2;

-- solution 3
SELECT title,duration FROM songs
WHERE duration > 240 ;

-- solution 4
SELECT name,email from users
WHERE sign_up_date < '2023-03-01'
ORDER BY sign_up_date ASC;

-- solution 5
SELECT COUNT(artist_id) FROM artists;

-- solution 6
SELECT genre,COUNT(song_id) FROM songs
GROUP BY genre
ORDER BY COUNT(song_id) DESC;

-- solution 7
SELECT AVG(duration) FROM songs;

-- solution 8
SELECT artists.name,COUNT(album_id) FROM artists JOIN albums
ON artists.artist_id = albums.artist_id 
GROUP BY artists.name
ORDER BY COUNT(album_id) DESC
LIMIT 1 ;

-- solution 9
SELECT users.name,songs.title,listen_history.listen_date
FROM listen_history JOIN users
ON users.user_id = listen_history.user_id
JOIN songs
ON listen_history.song_id = songs.song_id
ORDER BY listen_history.listen_date DESC;