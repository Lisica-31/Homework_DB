INSERT INTO author (first_name, last_name, country) VALUES
('Аркадий', 'Стругацкий', 'СССР'),
('Борис', 'Стругацкий', 'СССР'),
('Александр', 'Пушкин', 'Россия'),
('Михаил', 'Лермонтов', 'Россия'),
('Фёдор', 'Достоевский', 'Россия'),
('Лев', 'Толстой', 'Россия'),
('Рэй', 'Брэдбери', 'США');


INSERT INTO publisher (name, city, contact_email) VALUES
('АСТ', 'Москва', 'info@ast.ru'),
('Эксмо', 'Москва', 'contact@eksmo.ru'),
('Азбука', 'Санкт-Петербург', 'editors@azbooka.ru');


INSERT INTO genre (name, description) VALUES
('Фантастика', 'Научная фантастика и фэнтези'),
('Классика', 'Русская и зарубежная классическая литература'),
('Антиутопия', 'Социально-философская проза');

INSERT INTO books (title, publisher_id, genre_id, author_ids, isbn, publish_year, language) VALUES
('Пикник на обочине', 1, 1, ARRAY[1, 2], '978-5-17-090123-4', 2021, 'ru'),
('Евгений Онегин', 3, 2, ARRAY[3], '978-5-389-01111-1', 2020, 'ru'),
('Герой нашего времени', 3, 2, ARRAY[4], '978-5-389-02222-2', 2021, 'ru'),
('Преступление и наказание', 3, 2, ARRAY[5], '978-5-389-04926-0', 2022, 'ru'),
('Война и мир', 2, 2, ARRAY[6], '978-5-04-103333-3', 2023, 'ru'),
('451 градус по Фаренгейту', 2, 3, ARRAY[7], '978-5-04-098765-2', 2021, 'ru'),
('Трудно быть богом', 1, 1, ARRAY[1, 2], '978-5-17-088776-6', 2022, 'ru');

INSERT INTO copy (book_id, inventory_number, condition, status) VALUES
(1, 'INV-001', 'good', 'lent'),
(1, 'INV-002', 'new', 'available'),
(2, 'INV-003', 'good', 'lent'),
(3, 'INV-004', 'new', 'available'),
(4, 'INV-005', 'worn', 'available'),
(5, 'INV-006', 'new', 'available'),
(5, 'INV-007', 'good', 'lent'),
(6, 'INV-008', 'good', 'available'),
(7, 'INV-009', 'new', 'available');


INSERT INTO lib_member (first_name, last_name, email, phone, status) VALUES
('Иван', 'Петров', 'ivan.petrov@example.com', '+79001112233', 'active'),
('Анна', 'Смирнова', 'anna.smirnova@example.com', '+79002223344', 'active'),
('Дмитрий', 'Козлов', 'dmitry.kozlov@example.com', '+79003334455', 'active'),
('Елена', 'Новикова', 'elena.novikova@example.com', '+79004445566', 'active');


INSERT INTO lending (copy_id, member_id, lending_date, due_date, return_date, status) VALUES
(1, 1, CURRENT_DATE - INTERVAL '90 days',  CURRENT_DATE - INTERVAL '76 days', CURRENT_DATE - INTERVAL '78 days', 'returned'),
(2, 2, CURRENT_DATE - INTERVAL '60 days',  CURRENT_DATE - INTERVAL '46 days', CURRENT_DATE - INTERVAL '40 days', 'returned'),
(1, 3, CURRENT_DATE - INTERVAL '10 days',  CURRENT_DATE + INTERVAL '4 days',  NULL, 'active'),
(9, 4, CURRENT_DATE - INTERVAL '30 days',  CURRENT_DATE - INTERVAL '16 days', CURRENT_DATE - INTERVAL '16 days', 'returned'),
(6, 1, CURRENT_DATE - INTERVAL '120 days', CURRENT_DATE - INTERVAL '106 days', CURRENT_DATE - INTERVAL '107 days', 'returned'),
(7, 2, CURRENT_DATE - INTERVAL '5 days',   CURRENT_DATE + INTERVAL '9 days',  NULL, 'active'),
(5, 3, CURRENT_DATE - INTERVAL '45 days',  CURRENT_DATE - INTERVAL '31 days', CURRENT_DATE - INTERVAL '25 days', 'returned'),
(3, 4, CURRENT_DATE - INTERVAL '7 days',   CURRENT_DATE + INTERVAL '7 days',  NULL, 'active'),
(4, 1, CURRENT_DATE - INTERVAL '20 days',  CURRENT_DATE - INTERVAL '6 days',  CURRENT_DATE - INTERVAL '6 days', 'returned'),
(8, 1, CURRENT_DATE - INTERVAL '400 days', CURRENT_DATE - INTERVAL '386 days', CURRENT_DATE - INTERVAL '387 days', 'returned');


INSERT INTO fine (lending_id, amount, paid, issued_date) VALUES
(2, 300.00, TRUE,  CURRENT_DATE - INTERVAL '40 days'),
(7, 450.00, FALSE, CURRENT_DATE - INTERVAL '25 days');


INSERT INTO reservation_queue (book_id, member_id, reservation_date, position, status) VALUES
(1, 4, CURRENT_DATE - INTERVAL '3 days', 1, 'waiting'),
(5, 3, CURRENT_DATE - INTERVAL '2 days', 1, 'waiting'),
(6, 2, CURRENT_DATE - INTERVAL '1 day',  1, 'waiting'),
(6, 4, CURRENT_DATE - INTERVAL '1 day',  2, 'waiting');
