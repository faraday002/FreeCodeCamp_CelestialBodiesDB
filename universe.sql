CREATE DATABASE universe;
\c universe

CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    galaxy_type TEXT NOT NULL,
    age_in_millions_of_years NUMERIC,
    has_black_hole BOOLEAN NOT NULL,
    distance_from_earth INT NOT NULL
);

CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    star_type TEXT NOT NULL,
    temperature INT NOT NULL,
    is_visible BOOLEAN NOT NULL
);

CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    star_id INT NOT NULL REFERENCES star(star_id),
    has_life BOOLEAN NOT NULL,
    population NUMERIC,
    orbital_speed INT NOT NULL,
    radius INT NOT NULL
);

CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    radius INT NOT NULL,
    has_water BOOLEAN NOT NULL,
    orbit_time NUMERIC
);

CREATE TABLE comet (
    comet_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    speed INT NOT NULL,
    is_periodic BOOLEAN NOT NULL,
    composition TEXT NOT NULL
);

INSERT INTO galaxy (name, galaxy_type, age_in_millions_of_years, has_black_hole, distance_from_earth) VALUES
('Milky Way', 'Spiral', 13600, TRUE, 0),
('Andromeda', 'Spiral', 10000, TRUE, 2537000),
('Triangulum', 'Spiral', 12000, FALSE, 3000000),
('Whirlpool', 'Spiral', 14000, TRUE, 23000000),
('Sombrero', 'Elliptical', 13000, TRUE, 29000000),
('Cartwheel', 'Ring', 9000, FALSE, 500000000);

INSERT INTO star (name, galaxy_id, star_type, temperature, is_visible) VALUES
('Sun', 1, 'G-Type', 5778, TRUE),
('Proxima Centauri', 1, 'M-Type', 3042, TRUE),
('Sirius', 1, 'A-Type', 9940, TRUE),
('Rigel', 2, 'B-Type', 11000, TRUE),
('Vega', 2, 'A-Type', 9602, TRUE),
('Betelgeuse', 2, 'M-Type', 3500, TRUE);

INSERT INTO planet (name, star_id, has_life, population, orbital_speed, radius) VALUES
('Earth', 1, TRUE, 8000000000, 30, 6371),
('Mars', 1, FALSE, NULL, 24, 3389),
('Venus', 1, FALSE, NULL, 35, 6052),
('Mercury', 1, FALSE, NULL, 47, 2440),
('Jupiter', 1, FALSE, NULL, 13, 69911),
('Saturn', 1, FALSE, NULL, 9, 58232),
('Neptune', 1, FALSE, NULL, 5, 24622),
('Uranus', 1, FALSE, NULL, 6, 25362),
('Proxima b', 2, FALSE, NULL, 45, 7000),
('Sirius b', 3, FALSE, NULL, 60, 6000),
('Vega I', 5, FALSE, NULL, 55, 7000),
('Rigel I', 4, FALSE, NULL, 70, 10000);

INSERT INTO moon (name, planet_id, radius, has_water, orbit_time) VALUES
('Moon', 1, 1737, TRUE, 27.3),
('Phobos', 2, 11, FALSE, 0.3),
('Deimos', 2, 6, FALSE, 1.3),
('Io', 5, 1821, FALSE, 1.8),
('Europa', 5, 1560, TRUE, 3.5),
('Ganymede', 5, 2634, TRUE, 7.2),
('Callisto', 5, 2410, FALSE, 16.7),
('Titan', 6, 2575, TRUE, 16.0),
('Rhea', 6, 764, FALSE, 4.5),
('Iapetus', 6, 734, FALSE, 79.3),
('Ariel', 8, 579, FALSE, 2.5),
('Umbriel', 8, 585, FALSE, 4.1),
('Titania', 8, 789, TRUE, 8.7),
('Oberon', 8, 761, FALSE, 13.5),
('Triton', 7, 1353, TRUE, 5.9),
('Nereid', 7, 170, FALSE, 360.0),
('Charon', 2, 606, TRUE, 6.4),
('RigelMoon1', 12, 800, FALSE, 10.0),
('VegaMoon1', 11, 400, FALSE, 12.0),
('VegaMoon2', 11, 300, FALSE, 15.0);

INSERT INTO comet (name, speed, is_periodic, composition) VALUES
('Halley', 70, TRUE, 'Ice and Dust'),
('Encke', 64, TRUE, 'Carbon and Ice'),
('Hyakutake', 80, FALSE, 'Ammonia and Dust');
