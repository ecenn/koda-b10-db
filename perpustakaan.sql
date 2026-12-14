CREATE TABLE books (
    book_id INT GENERATED ALWAYS AS IDENTITY,
    title VARCHAR NOT NULL,
    author VARCHAR NOT NULL,
    category_id VARCHAR NOT NULL,
    bookshelf_id INT NOT NULL,
    PRIMARY KEY (book_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (bookshelf_id) REFERENCES bookshelves(bookshelf_id)
);

CREATE TABLE bookshelves (
    bookshelf_id INT NOT NULL,
    book_stock INT,
    PRIMARY KEY (bookshelf_id)
);

CREATE TABLE categories (
    category_id VARCHAR,  -- uuid
    category_name VARCHAR,  -- not null
    PRIMARY KEY (category_id)
);

CREATE TABLE librarians (
    librarian_id INT,
    librarian_name VARCHAR,
    PRIMARY KEY (librarian_id)
);

CREATE TABLE borrowing_system (
    borrow_date DATE,
    return_date DATE,
    borrower_id INT NOT NULL,
    book_id INT,
    librarian_id INT,
    PRIMARY KEY (borrow_date),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (librarian_id) REFERENCES librarians(librarian_id)
);

INSERT INTO categories (category_id, category_name)
VALUES
    ('CAT001', 'Self-Improvement'),
    ('CAT002', 'Finance'),
    ('CAT003', 'Fiction'),
    ('CAT004', 'Fantasy'),
    ('CAT005', 'History'),
    ('CAT006', 'Classic Literature'),
    ('CAT007', 'Science Fiction'),
    ('CAT008', 'Dystopian Fiction'),
    ('CAT009', 'Mystery'),
    ('CAT010', 'Romance');

INSERT INTO bookshelves (bookshelf_id, book_stock)
VALUES
    (1, 120),
    (2, 124),
    (3, 120),
    (4, 115),
    (5, 100),
    (6, 102),
    (7, 130),
    (8, 129),
    (9, 112),
    (10, 108);

INSERT INTO librarians (librarian_id, librarian_name)
VALUES
    (21, 'Jason'),
    (22, 'Kautsar'),
    (23, 'Ari'),
    (24, 'Yusron'),
    (25, 'Aldi'),
    (26, 'Azhar'),
    (27, 'Wahyu'),
    (28, 'Farhan'),
    (29, 'Hasbi'),
    (30, 'Raka');

INSERT INTO books (title, author, category_id, bookshelf_id)
VALUES
    ('Atomic Habits', 'James Clear', 'CAT001', 1),
    ('The Psychology of Money', 'Morgan Housel', 'CAT002', 2),
    ('Rich Dad Poor Dad', 'Robert T. Kiyosaki', 'CAT002', 2),
    ('The Alchemist', 'Paulo Coelho', 'CAT003', 3),
    ('Harry Potter and the Philosopher''s Stone', 'J.K. Rowling', 'CAT004', 3),
    ('The 7 Habits of Highly Effective People', 'Stephen R. Covey', 'CAT001', 1),
    ('Sapiens: A Brief History of Humankind', 'Yuval Noah Harari', 'CAT005', 4),
    ('The Subtle Art of Not Giving a F*ck', 'Mark Manson', 'CAT001', 1),
    ('1984', 'George Orwell', 'CAT008', 5),
    ('To Kill a Mockingbird', 'Harper Lee', 'CAT006', 5);

INSERT INTO borrowing_system (borrow_date, return_date, borrower_id, book_id, librarian_id)
VALUES
    ('2026-12-01', '2026-12-05', 101, 1, 21),
    ('2026-12-02', '2026-12-06', 102, 2, 22),
    ('2026-12-03', '2026-12-07', 103, 3, 23),
    ('2026-12-04', '2026-12-08', 104, 4, 24),
    ('2026-12-05', '2026-12-09', 105, 5, 25),
    ('2026-12-06', '2026-12-10', 106, 6, 26),
    ('2026-12-07', '2026-12-11', 107, 7, 27),
    ('2026-12-08', '2026-12-12', 108, 8, 28),
    ('2026-12-09', '2026-12-13', 109, 9, 29),
    ('2026-12-10', '2026-12-14', 110, 10, 30);