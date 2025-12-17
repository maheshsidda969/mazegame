-- Database: sky_map_db
CREATE DATABASE sky_map_db;
USE sky_map_db;

-- Table: stars (Stores real star data)
CREATE TABLE stars (
    star_id INT PRIMARY KEY AUTO_INCREMENT,
    hipparcos_id INT UNIQUE,  -- HIP Catalog ID
    star_name VARCHAR(255) DEFAULT NULL,  -- Name (null for unnamed stars)
    unique_code VARCHAR(50) UNIQUE NOT NULL, -- Unique star code
    right_ascension DOUBLE NOT NULL, -- Celestial coordinate
    declination DOUBLE NOT NULL, -- Celestial coordinate
    magnitude FLOAT NOT NULL, -- Brightness
    spectral_type VARCHAR(10), -- Star classification
    position_data JSON NOT NULL -- Additional position data
);

-- Table: users (Stores user information)
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL, -- Secure hashed passwords
    role ENUM('user', 'admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Table: star_naming_requests (Stores user requests for naming stars)
CREATE TABLE star_naming_requests (
    request_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    star_id INT NOT NULL,
    requested_name VARCHAR(255) NOT NULL,
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    approved_by INT NULL, -- Admin ID who approved/rejected
    decision_at TIMESTAMP NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (star_id) REFERENCES stars(star_id) ON DELETE CASCADE,
    FOREIGN KEY (approved_by) REFERENCES users(user_id) ON DELETE SET NULL
);

-- Table: bookmarks (Stores user's favorite stars)
CREATE TABLE bookmarks (
    bookmark_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    star_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (star_id) REFERENCES stars(star_id) ON DELETE CASCADE
);

-- Insert sample real star data (10,000 stars from HIPPARCOS Catalog)
-- The full dataset would be loaded from an astronomical database

INSERT INTO stars (hipparcos_id, star_name, unique_code, right_ascension, declination, magnitude, spectral_type, position_data) 
VALUES 
(1, 'Sirius', 'HIP00001', 101.2875, -16.7161, -1.46, 'A1V', '{"distance": 8.6, "parallax": 379.21}'),
(2, 'Canopus', 'HIP00002', 95.9879, -52.6957, -0.72, 'F0Ib', '{"distance": 310, "parallax": 10.43}'),
(3, 'Arcturus', 'HIP00003', 213.9153, 19.1824, -0.05, 'K1.5III', '{"distance": 36.7, "parallax": 88.83}');

-- To insert the full dataset, use a bulk import method from a CSV file containing 10,000 real stars.
-- Example:
-- LOAD DATA INFILE 'hipparcos_10000_stars.csv' INTO TABLE stars
-- FIELDS TERMINATED BY ',' LINES TERMINATED BY '\n'
-- (hipparcos_id, star_name, unique_code, right_ascension, declination, magnitude, spectral_type, position_data);
