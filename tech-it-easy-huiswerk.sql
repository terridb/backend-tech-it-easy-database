DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS televisions_wallbrackets_combination;
DROP TABLE IF EXISTS televisions;
DROP TABLE IF EXISTS remotecontrollers;
DROP TABLE IF EXISTS cimodules;
DROP TABLE IF EXISTS wallbrackets;

CREATE TABLE users
(
	userId serial PRIMARY KEY,
	username varchar(127) NOT NULL UNIQUE,
	password varchar(127) NOT NULL,
	address varchar(255) NOT NULL,
	jobTitle varchar(255) NOT NULL,
	payScale int,
	daysOff int
);

CREATE TABLE remotecontrollers
(
	productId serial PRIMARY KEY,
	productName varchar(255) NOT NULL UNIQUE,
	brand varchar(255) NOT NULL,
	price decimal NOT NULL,
	currentStock int NOT NULL,
	sold int NOT NULL,
	type varchar(255) NOT NULL,
	smart boolean NOT NULL,
	batteryType varchar(127) NOT NULL
);

CREATE TABLE cimodules
(
	productId serial PRIMARY KEY,
	productName varchar(255) NOT NULL UNIQUE,
	brand varchar(255) NOT NULL,
	price decimal NOT NULL,
	currentStock int NOT NULL,
	sold int NOT NULL,
	type varchar(255) NOT NULL,
	provider varchar(127) NOT NULL,
	encoding varchar(255) NOT NULL
);

CREATE TABLE wallbrackets
(
	productId serial PRIMARY KEY,
	productName varchar(255) NOT NULL UNIQUE,
	brand varchar(255) NOT NULL,
	price decimal NOT NULL,
	currentStock int NOT NULL,
	sold int NOT NULL,
	type varchar(255) NOT NULL,
	adjustable boolean NOT NULL, 
	height decimal NOT NULL,
	width decimal NOT NULL
);

CREATE TABLE televisions
(
	productId serial PRIMARY KEY,
	productName varchar(255) NOT NULL UNIQUE,
	brand varchar(255) NOT NULL,
	price decimal NOT NULL,
	currentStock int NOT NULL,
	sold int NOT NULL,
	type varchar(255) NOT NULL,
	height decimal NOT NULL,
	width decimal NOT NULL,
	screenQuality varchar(127) NOT NULL,
	screenType varchar(127) NOT NULL,
	wifi boolean NOT NULL,
	smartTv boolean NOT NULL,
	voiceControl boolean NOT NULL,
	hdr boolean NOT NULL,
	remoteId int,
	cimoduleId int,
	FOREIGN KEY (remoteId) REFERENCES remotecontrollers(productId),
	FOREIGN KEY (cimoduleId) REFERENCES cimodules(productId)
);

CREATE TABLE televisions_wallbrackets_combination
(
	televisionId int,
	wallbracketId int,
	FOREIGN KEY (televisionId) REFERENCES televisions(productId),
	FOREIGN KEY (wallbracketId) REFERENCES wallbrackets(productId)
);

INSERT INTO cimodules(productName, brand, price, currentStock, sold, type, provider, encoding)
VALUES
('Super goede CiModule', 'Quantis', 52.50, 51, 32, 'cimodule', 'ZigNoNo', 'Encoding 1'),
('ModuleCi', 'Quantis', 42.50, 43, 12, 'cimodule', 'Odidobo', 'Encoding 4');

INSERT INTO wallbrackets(productName, brand, price, currentStock, sold, type, adjustable, height, width)
VALUES
('Die Hangt Goed', 'Stevige Hekken BV', 99.99, 13, 21, 'wallbracket', true, 100, 40),
('Goed Die Hangt', 'Philips', 89.99, 84, 31, 'wallbracket', false, 50, 67),
('Hangbare Goederen', 'HP', 70, 47, 19, 'wallbracket', true, 90, 70);

INSERT INTO remotecontrollers(productName, brand, price, currentStock, sold, type, smart, batteryType)
VALUES
('Goed Bereikt', 'Samsung', 19.99, 680, 28, 'remotecontroller', true, 'AA');

INSERT INTO televisions(productName, brand, price, currentStock, sold, type, height, width, screenQuality, screenType, wifi, smartTv, voiceControl, hdr, remoteId, cimoduleId)
VALUES
('Super gave TV', 'Samsung', 699.99, 78, 120, 'tv', 108, 189.5, 'Uitstekend', 'LED', true, true, false, false, 1, 2),
('Stomme TV', 'Nokia', 239.50, 400, 3, 'tv', 43, 73, 'Slecht', 'Bakstenen', false, false, false, false, 1, 1),
('Veletisie', 'Samsung', 499.99, 64, 61, 'tv', 96, 168, 'Uitstekend', 'OLED', true, true, true, true, 1, 2);

INSERT INTO televisions_wallbrackets_combination(televisionId, wallbracketId)
VALUES
(3, 1),
(3, 2),
(1, 3);

select * from televisions;