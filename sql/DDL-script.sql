DROP TABLE IF EXISTS author CASCADE;
DROP TABLE IF EXISTS publisher CASCADE;
DROP TABLE IF EXISTS genre CASCADE;
DROP TABLE IF EXISTS books CASCADE;
DROP TABLE IF EXISTS copy CASCADE;
DROP TABLE IF EXISTS lib_member CASCADE;
DROP TABLE IF EXISTS lending CASCADE;
DROP TABLE IF EXISTS fine CASCADE;
DROP TABLE IF EXISTS reservation_queue CASCADE;


CREATE TABLE author (
    author_id    SERIAL PRIMARY KEY,
    first_name   VARCHAR(100) NOT NULL,
    last_name    VARCHAR(100) NOT NULL,
    country      VARCHAR(100)
);

CREATE TABLE publisher (
    publisher_id  SERIAL PRIMARY KEY,
    name          VARCHAR(200) NOT NULL UNIQUE,
    city          VARCHAR(100),
    contact_email VARCHAR(200) CHECK (contact_email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
);

CREATE TABLE genre (
    genre_id    SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE books (
    book_id      SERIAL PRIMARY KEY,
    title        VARCHAR(300) NOT NULL,
    publisher_id INT NOT NULL REFERENCES publisher(publisher_id) ON DELETE RESTRICT,
    genre_id     INT NOT NULL REFERENCES genre(genre_id) ON DELETE RESTRICT,
    author_ids   INT[] NOT NULL DEFAULT '{}',
    isbn         VARCHAR(20) UNIQUE,
    publish_year INT CHECK (publish_year BETWEEN 1000 AND 2100),
    language     VARCHAR(50) DEFAULT 'ru'
);

CREATE TABLE copy (
    copy_id          SERIAL PRIMARY KEY,
    book_id          INT NOT NULL REFERENCES books(book_id) ON DELETE CASCADE,
    inventory_number VARCHAR(50) NOT NULL UNIQUE,
    condition        VARCHAR(30) CHECK (condition IN ('new','good','worn','damaged')),
    status           VARCHAR(30) NOT NULL DEFAULT 'available'
                     CHECK (status IN ('available','lent','reserved','repair','lost')),
    acquired_date    DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE lib_member (
    member_id         SERIAL PRIMARY KEY,
    first_name        VARCHAR(100) NOT NULL,
    last_name         VARCHAR(100) NOT NULL,
    email             VARCHAR(200) NOT NULL UNIQUE,
    phone             VARCHAR(30),
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status            VARCHAR(20) NOT NULL DEFAULT 'active'
                      CHECK (status IN ('active','blocked','inactive'))
);

CREATE TABLE lending (
    lending_id   SERIAL PRIMARY KEY,
    copy_id      INT NOT NULL REFERENCES copy(copy_id) ON DELETE RESTRICT,
    member_id    INT NOT NULL REFERENCES lib_member(member_id) ON DELETE RESTRICT,
    lending_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date     DATE NOT NULL,
    return_date  DATE,
    status       VARCHAR(20) NOT NULL DEFAULT 'active'
                 CHECK (status IN ('active','returned','overdue','lost')),
    CHECK (due_date >= lending_date),
    CHECK (return_date IS NULL OR return_date >= lending_date)
);

CREATE TABLE fine (
    fine_id     SERIAL PRIMARY KEY,
    lending_id  INT NOT NULL UNIQUE REFERENCES lending(lending_id) ON DELETE CASCADE,
    amount      NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    paid        BOOLEAN NOT NULL DEFAULT FALSE,
    issued_date DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE reservation_queue (
    reservation_id   SERIAL PRIMARY KEY,
    book_id          INT NOT NULL REFERENCES books(book_id) ON DELETE CASCADE,
    member_id        INT NOT NULL REFERENCES lib_member(member_id) ON DELETE CASCADE,
    reservation_date DATE NOT NULL DEFAULT CURRENT_DATE,
    position         INT CHECK (position > 0),
    status           VARCHAR(20) NOT NULL DEFAULT 'waiting'
                     CHECK (status IN ('waiting','fulfilled','cancelled'))
);



CREATE INDEX idx_books_publisher  ON books(publisher_id);
CREATE INDEX idx_books_genre      ON books(genre_id);
CREATE INDEX idx_books_author_ids ON books USING GIN (author_ids);
CREATE INDEX idx_copy_book        ON copy(book_id);
CREATE INDEX idx_lending_member   ON lending(member_id);
CREATE INDEX idx_lending_copy     ON lending(copy_id);
CREATE INDEX idx_lending_due      ON lending(due_date);
CREATE INDEX idx_resq_book        ON reservation_queue(book_id);
CREATE INDEX idx_resq_member      ON reservation_queue(member_id);
CREATE UNIQUE INDEX idx_lending_active_copy ON lending(copy_id) WHERE status = 'active';



CREATE INDEX idx_lending_date ON lending(lending_date);

CREATE INDEX idx_resq_waiting_date ON reservation_queue(book_id, reservation_date)
WHERE status = 'waiting';

