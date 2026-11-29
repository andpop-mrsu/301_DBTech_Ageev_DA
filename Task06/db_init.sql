PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    gender TEXT NOT NULL CHECK (gender IN ('M', 'F')),
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE movies (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    release_year INTEGER,
    genre TEXT NOT NULL
);

CREATE TABLE reviews (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    movie_id INTEGER NOT NULL,
    rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE RESTRICT
);

CREATE INDEX idx_users_name ON users(name);
CREATE INDEX idx_movies_title_year ON movies(title, release_year);

INSERT INTO users (name, email, gender) VALUES 
('Иван Иванов', 'ivan@example.com', 'M'),
('Анна Петрова', 'anna@example.com', 'F');

INSERT INTO movies (title, release_year, genre) VALUES 
('Начало', 2010, 'Фантастика'),
('Титаник', 1997, 'Драма');

INSERT INTO reviews (user_id, movie_id, rating, review_text) VALUES 
(1, 1, 5, 'Отличный фильм!'),
(2, 1, 4, 'Хорошо, но сложно понять.'),
(1, 2, 3, 'Нормально.');