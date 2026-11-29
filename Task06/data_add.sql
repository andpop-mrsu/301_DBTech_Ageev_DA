INSERT INTO users (name, email, gender) VALUES 
('Студент 1 (Вы)', 'student1@group.ru', 'M'),
('Сосед 1', 'sosed1@group.ru', 'M'),
('Сосед 2', 'sosed2@group.ru', 'F'),
('Сосед 3', 'sosed3@group.ru', 'M'),
('Сосед 4', 'sosed4@group.ru', 'F');

INSERT INTO movies (title, release_year, genre) VALUES 
('Матрица', 1999, 'Фантастика'),
('Джентльмены', 2019, 'Комедия'),
('Зеленая миля', 1999, 'Драма');

INSERT INTO reviews (user_id, movie_id, rating, review_text) 
VALUES 
(
    (SELECT id FROM users WHERE email = 'student1@group.ru'), 
    (SELECT id FROM movies WHERE title = 'Матрица'), 
    5, 'Классика кино!'
),
(
    (SELECT id FROM users WHERE email = 'sosed1@group.ru'), 
    (SELECT id FROM movies WHERE title = 'Джентльмены'), 
    4, 'Смешно и стильно.'
),
(
    (SELECT id FROM users WHERE email = 'sosed2@group.ru'), 
    (SELECT id FROM movies WHERE title = 'Зеленая миля'), 
    5, 'Очень трогательный фильм.'
);