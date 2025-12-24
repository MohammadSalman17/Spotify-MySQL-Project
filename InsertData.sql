-- ==========================================
-- 2. DATA POPULATION
-- ==========================================

-- 1. PLANS

INSERT INTO plans (plan_name, price) VALUES 
('Free', 0.00), 
('Premium', 9.99), 
('Family', 14.99);

-- 2. USERS

INSERT INTO users (name, email, plan_id, sign_up_date) VALUES 
('Alice', 'alice@email.com', 2, '2023-01-10'),
('Bob', 'bob@email.com', 1, '2023-01-12'),
('Charlie', 'charlie@email.com', 2, '2023-01-15'),
('David', 'david@email.com', 3, '2023-01-20'),
('Eve', 'eve@email.com', 1, '2023-02-05'),
('Frank', 'frank@email.com', 2, '2023-02-10'),
('Grace', 'grace@email.com', 2, '2023-02-15'),
('Heidi', 'heidi@email.com', 3, '2023-02-20'),
('Ivan', 'ivan@email.com', 1, '2023-03-01'),
('Judy', 'judy@email.com', 2, '2023-03-05'),
('Kevin', 'kevin@email.com', 1, '2023-03-10'),
('Laura', 'laura@email.com', 3, '2023-03-15'),
('Mike', 'mike@email.com', 2, '2023-04-01'),
('Nina', 'nina@email.com', 1, '2023-04-05'),
('Oscar', 'oscar@email.com', 2, '2023-04-10'),
('Pam', 'pam@email.com', 3, '2023-04-15'),
('Quinn', 'quinn@email.com', 1, '2023-05-01'),
('Rachel', 'rachel@email.com', 2, '2023-05-05'),
('Steve', 'steve@email.com', 2, '2023-05-10'),
('Tina', 'tina@email.com', 3, '2023-05-15'),
('Ursula', 'ursula@email.com', 1, '2023-06-01'),
('Victor', 'victor@email.com', 2, '2023-06-05'),
('Wendy', 'wendy@email.com', 1, '2023-06-10'),
('Xander', 'xander@email.com', 2, '2023-06-15'),
('Yara', 'yara@email.com', 3, '2023-07-01'),
('Zack', 'zack@email.com', 1, '2023-07-05'),
('Aaron', 'aaron@email.com', 2, '2023-07-10'),
('Bella', 'bella@email.com', 2, '2023-07-15'),
('Carl', 'carl@email.com', 3, '2023-08-01'),
('Diana', 'diana@email.com', 1, '2023-08-05');

-- 3. ARTISTS

INSERT INTO artists (name, country) VALUES 
('The Midnight', 'USA'), 
('Daft Punk', 'France'), 
('Coldplay', 'UK'), 
('BTS', 'South Korea'),
('Fleetwood Mac', 'UK'),
('The Weeknd', 'Canada'),          
('Metallica', 'USA'),
('Bad Bunny', 'Puerto Rico'),
('Adele', 'UK'),
('Queen', 'UK');

-- 4. ALBUMS

INSERT INTO albums (title, release_year, artist_id) VALUES 
('Endless Summer', 2016, 1), 
('Discovery', 2001, 2), 
('Parachutes', 2000, 3), 
('Butter', 2021, 4),
('Rumours', 1977, 5),
('After Hours', 2020, 6),
('Master of Puppets', 1986, 7),
('Un Verano Sin Ti', 2022, 8),
('25', 2015, 9),
('A Night at the Opera', 1975, 10),
('Random Access Memories', 2013, 2),
('A Rush of Blood', 2002, 3),
('Map of the Soul', 2020, 4),
('Starboy', 2016, 6),
('Ride the Lightning', 1984, 7),
('YHLQMDLG', 2020, 8),
('21', 2011, 9),
('News of the World', 1977, 10),
('Monsters', 2020, 1),
('Heroes', 2022, 1);

-- 5. SONGS (FIXED: Added the 30th song so IDs match!)

INSERT INTO songs (title, duration, genre, album_id) VALUES 
-- The Midnight (1,2,3)
('Sunset', 240, 'Synthwave', 1), ('Vampires', 280, 'Synthwave', 1), ('America 2', 260, 'Synthwave', 19),
-- Daft Punk (4,5,6)
('One More Time', 312, 'Electronic', 2), ('Aerodynamic', 207, 'Electronic', 2), ('Get Lucky', 368, 'Electronic', 11),
-- Coldplay (7,8,9)
('Yellow', 269, 'Rock', 3), ('The Scientist', 309, 'Rock', 12), ('Clocks', 307, 'Rock', 12),
-- BTS (10,11,12)
('Butter', 164, 'Pop', 4), ('Dynamite', 199, 'Pop', 4), ('On', 246, 'K-Pop', 13),
-- Fleetwood Mac (13,14)
('Dreams', 257, 'Rock', 5), ('The Chain', 268, 'Rock', 5),
-- The Weeknd (15,16,17)
('Blinding Lights', 200, 'Pop', 6), ('Starboy', 230, 'Pop', 14), ('Save Your Tears', 215, 'Pop', 6),
-- Metallica (18,19,20)
('Master of Puppets', 515, 'Metal', 7), ('Enter Sandman', 331, 'Metal', 7), ('Fade to Black', 417, 'Metal', 15),
-- Bad Bunny (21,22,23)
('Moscow Mule', 245, 'Reggaeton', 8), ('Tití Me Preguntó', 243, 'Reggaeton', 8), ('Safaera', 295, 'Reggaeton', 16),
-- Adele (24,25,26)
('Hello', 295, 'Pop', 9), ('Someone Like You', 285, 'Pop', 17), ('Rolling in the Deep', 228, 'Pop', 17),
-- Queen (27,28,29, 30!!) <-- The Fix
('Bohemian Rhapsody', 354, 'Rock', 10), ('We Will Rock You', 121, 'Rock', 18), ('Radio Ga Ga', 348, 'Rock', 18), ('Don\'t Stop Me Now', 209, 'Rock', 18);

-- 6. LISTEN HISTORY (This will now work because ID 30 exists!)

INSERT INTO listen_history (user_id, song_id, listen_date) VALUES 
-- Alice (User 1) loves Synthwave and Rock
(1, 1, '2023-10-01 08:30:00'), (1, 2, '2023-10-01 09:00:00'), (1, 3, '2023-10-02 10:00:00'), (1, 28, '2023-10-02 11:00:00'),
(1, 1, '2023-10-03 08:30:00'), (1, 29, '2023-10-04 14:00:00'), (1, 30, '2023-10-05 18:00:00'), (1, 1, '2023-10-06 09:00:00'),

-- Charlie (User 3) loves Pop and The Weeknd
(3, 16, '2023-10-01 12:00:00'), (3, 16, '2023-10-01 12:05:00'), (3, 16, '2023-10-01 12:10:00'), 
(3, 17, '2023-10-02 15:00:00'), (3, 18, '2023-10-03 16:00:00'), (3, 25, '2023-10-04 10:00:00'), (3, 26, '2023-10-05 11:00:00'),

-- Daft Punk Fans
(2, 4, '2023-10-02 13:00:00'), (2, 5, '2023-10-02 13:05:00'), (2, 6, '2023-10-02 13:10:00'),
(6, 4, '2023-10-03 14:00:00'), (6, 6, '2023-10-03 14:10:00'),
(9, 6, '2023-10-04 09:00:00'), (9, 6, '2023-10-04 09:05:00'),

-- The Metalheads
(15, 19, '2023-10-05 20:00:00'), (15, 20, '2023-10-05 20:10:00'), (15, 21, '2023-10-05 20:20:00'),
(20, 19, '2023-10-06 21:00:00'), (20, 19, '2023-10-06 21:10:00'),

-- The K-Pop Stans
(4, 10, '2023-10-01 07:00:00'), (4, 11, '2023-10-01 07:05:00'), (4, 12, '2023-10-01 07:10:00'),
(8, 10, '2023-10-02 08:00:00'), (8, 10, '2023-10-02 08:05:00'),
(12, 10, '2023-10-03 12:00:00'), (12, 11, '2023-10-03 12:05:00'),

-- Random Listens
(1, 28, '2023-10-07 10:00:00'), (2, 28, '2023-10-07 10:05:00'), (3, 28, '2023-10-07 10:10:00'), (4, 28, '2023-10-07 10:15:00'),
(5, 7, '2023-10-08 14:00:00'), (5, 8, '2023-10-08 14:05:00'),
(7, 13, '2023-10-09 16:00:00'), (7, 14, '2023-10-09 16:10:00'),
(10, 22, '2023-10-10 18:00:00'), (10, 23, '2023-10-10 18:05:00'),
(11, 25, '2023-10-11 11:00:00'), (11, 26, '2023-10-11 11:05:00'),
(13, 1, '2023-10-12 09:00:00'), (13, 2, '2023-10-12 09:05:00'),
(14, 4, '2023-10-13 13:00:00'), (14, 5, '2023-10-13 13:05:00'),
(16, 16, '2023-10-14 15:00:00'), (16, 17, '2023-10-14 15:05:00'),
(17, 28, '2023-10-15 17:00:00'), (17, 29, '2023-10-15 17:10:00'),
(18, 10, '2023-10-16 19:00:00'), (18, 11, '2023-10-16 19:05:00'),
(19, 13, '2023-10-17 21:00:00'), (19, 14, '2023-10-17 21:05:00'),
(21, 19, '2023-10-18 08:00:00'), (21, 20, '2023-10-18 08:05:00'),
(22, 22, '2023-10-19 10:00:00'), (22, 23, '2023-10-19 10:05:00'),
(23, 25, '2023-10-20 12:00:00'), (23, 26, '2023-10-20 12:05:00'),
(24, 1, '2023-10-21 14:00:00'), (24, 2, '2023-10-21 14:05:00'),
(25, 4, '2023-10-22 16:00:00'), (25, 5, '2023-10-22 16:05:00'),
(26, 16, '2023-10-23 18:00:00'), (26, 17, '2023-10-23 18:05:00'),
(27, 28, '2023-10-24 20:00:00'), (27, 29, '2023-10-24 20:05:00'),
(1, 16, '2023-10-25 09:00:00'), (2, 16, '2023-10-25 09:05:00'), (3, 16, '2023-10-25 09:10:00'), 
(30, 16, '2023-10-25 09:15:00'), (29, 16, '2023-10-25 09:20:00'), (28, 16, '2023-10-25 09:25:00');
