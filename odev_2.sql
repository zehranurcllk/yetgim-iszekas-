CREATE TABLE developers(
id SERIAL PRIMARY KEY,
company_name VARCHAR(100) NOT NULL,
country VARCHAR(50),
founded_year INT
);

SELECT * FROM developers;

CREATE TABLE genres(
id SERIAL PRIMARY KEY,
name VARCHAR(50) NOT NULL,
description TEXT
);

SELECT * FROM genres;

CREATE TABLE games (
id SERIAL PRIMARY KEY,
title VARCHAR (100) NOT NULL,
price DECIMAL(10,2),
release_date DATE,
rating DECIMAL(3,1),
developer_id INT,
FOREIGN KEY (developer_id) REFERENCES developers(id)
);

SELECT * FROM games;

CREATE TABLE games_genres(
id SERIAL PRIMARY KEY,
game_id INT,
genre_id INT,
FOREIGN KEY (game_id) REFERENCES GAMES(id) ON DELETE CASCADE,
FOREIGN KEY (genre_id) REFERENCES genres(id)
);

SELECT * FROM games_genres;



INSERT INTO developers (company_name, country, founded_year)
VALUES('Rockstar Games', 'USA', 1998),
('CD Project Red', 'Poland', 2002),
('Bethesda', 'USA', 1986),
('Ubisoft', 'France', 1986),
('Valve', 'USA', 1996);

SELECT * FROM developers;


INSERT INTO genres (name , description)
VALUES('RPG', 'Role Playing Game'),
('Open World', 'Large explorable world'),
('Horror', 'Scary themed games'),
('FPS', 'First Person Shooter'),
('Sports', 'Sports based games');

SELECT * FROM genres;

INSERT INTO games (title, price, release_date, rating, developer_id)
VALUES('The Witcher 3', 899.99, '2015-05-19', 9.5, 1),
('Cyberpunk 2077', 999.99, '2020-12-10', 8.5, 1),
('GTA V', 799.99, '2013-09-17', 9.7, 2),
('Red Dead Redemption 2', 899.99, '2018-10-26', 9.8, 2),
('Skyrim', 599.99, '2011-11-11', 9.4, 3),
('DOOM Eternal', 699.99, '2020-03-20', 9.0, 3),
('Assassins Creed Valhalla', 749.99, '2020-11-10', 8.8, 4),
('Far Cry 6', 699.99, '2021-10-07', 8.0, 4),
('Half-Life 2', 499.99, '2004-11-16', 9.6, 5),
('Counter Strike 2', 0.00, '2023-09-27', 9.2, 5);

SELECT * FROM games;



INSERT INTO games_genres (game_id, genre_id) VALUES
(1, 1), (1, 2),
(2, 1), (2, 2),
(3, 2),
(4, 2),
(5, 1),
(6, 4),
(7, 1), (7, 2),
(9, 4);

SELECT * FROM games_genres;


UPDATE games 
SET price = price * 0.9;

DELETE FROM games 
WHERE title = 'Far Cry 6';


SELECT g.title, g.price, d.company_name
FROM games g
JOIN developers d ON g.developer_id = d.id;

SELECT g.title, g.rating 
FROM games g
JOIN games_genres gg ON g.id = gg.game_id
JOIN genres ge ON gg.genre_id = ge.id
WHERE ge.name = 'RPG';


SELECT title, price 
FROM games
WHERE price > 500
ORDER BY price DESC;


SELECT title 
FROM games 
WHERE title LIKE '%War%';
