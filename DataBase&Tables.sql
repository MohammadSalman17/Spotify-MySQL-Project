## REAL WORLD PROJECT

CREATE database project;
USE PROJECT;

-- ==========================================
-- 1. TABLE CREATION
-- ==========================================

-- TABLE  1

CREATE TABLE plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    plan_name VARCHAR(50),
    price DECIMAL(5,2)
);
SELECT * FROM plans;

-- TABLE 2

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    plan_id INT,
    sign_up_date DATE,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);
SELECT * FROM users;

-- TABLE 3

CREATE TABLE artists (
    artist_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    country VARCHAR(50)
);
SELECT * FROM artists;

-- TABLE 4

CREATE TABLE albums (
    album_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(50),
    release_year INT,
    artist_id INT,
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);
SELECT * FROM albums;

-- TABLE 5

CREATE TABLE songs (
    song_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(50),
    duration INT, -- Duration in seconds
    genre VARCHAR(50),
    album_id INT,
    FOREIGN KEY (album_id) REFERENCES albums(album_id)
);
SELECT * FROM songs;

-- TABLE 6

CREATE TABLE listen_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    song_id INT,
    listen_date DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (song_id) REFERENCES songs(song_id)
);
SELECT * FROM listen_history;