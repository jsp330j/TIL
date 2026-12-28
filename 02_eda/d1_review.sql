create schema if not exists library;
set search_path to library; -- 작업할 스키마 지정


-- ==========================================
-- 1. members 테이블: 회원 정보
-- ==========================================

CREATE TABLE members (
    member_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    joined_on DATE NOT NULL DEFAULT CURRENT_DATE
);


-- ==========================================
-- 2. books 테이블: 도서 정보
-- ==========================================

CREATE TABLE books (
    isbn CHAR(13) PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    published INTEGER,

    -- ISBN은 숫자 13자리만 허용
    CONSTRAINT chk_books_isbn
        CHECK (isbn ~ '^[0-9]{13}$'),

    -- 출판 연도는 1450~2100년만 허용
    CONSTRAINT chk_books_published
        CHECK (published BETWEEN 1450 AND 2100)
);


-- ==========================================
-- 3. authors 테이블: 저자 정보
-- ==========================================

CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);


-- ==========================================
-- 4. book_authors 테이블: 도서-저자 연결
-- ==========================================

CREATE TABLE book_authors (
    isbn CHAR(13) NOT NULL,
    author_id INTEGER NOT NULL,

    -- 두 컬럼을 조합한 복합 기본키
    PRIMARY KEY (isbn, author_id),

    -- books 테이블 참조
    CONSTRAINT fk_book_authors_books
        FOREIGN KEY (isbn)
        REFERENCES books(isbn),

    -- authors 테이블 참조
    CONSTRAINT fk_book_authors_authors
        FOREIGN KEY (author_id)
        REFERENCES authors(author_id)
);


-- ==========================================
-- 5. copies 테이블: 도서 실물 보유 정보
-- ==========================================

CREATE TABLE copies (
    copy_id SERIAL PRIMARY KEY,
    isbn CHAR(13) NOT NULL,
    shelf VARCHAR(10) NOT NULL,

    -- books 테이블 참조
    CONSTRAINT fk_copies_books
        FOREIGN KEY (isbn)
        REFERENCES books(isbn)
);


-- ==========================================
-- 6. loans 테이블: 도서 대여 정보
-- ==========================================

CREATE TABLE loans (
    loan_id SERIAL PRIMARY KEY,
    member_id INTEGER NOT NULL,
    copy_id INTEGER NOT NULL,
    loaned_on DATE NOT NULL,
    due_on DATE NOT NULL,
    returned_on DATE,

    -- 회원 테이블 참조
    CONSTRAINT fk_loans_members
        FOREIGN KEY (member_id)
        REFERENCES members(member_id),

    -- 실물 도서 테이블 참조
    CONSTRAINT fk_loans_copies
        FOREIGN KEY (copy_id)
        REFERENCES copies(copy_id),

    -- 반납 예정일은 대여일 이후 또는 당일
    CONSTRAINT chk_loans_due_on
        CHECK (due_on >= loaned_on),

    -- 실제 반납일은 대여일 이후 또는 당일
    CONSTRAINT chk_loans_returned_on
        CHECK (
            returned_on IS NULL
            OR returned_on >= loaned_on
        )
);

-- ==========================================
-- 1. 회원 샘플 데이터 (members)
-- ==========================================

INSERT INTO members (name, email, joined_on)
VALUES
('김민수', 'minsu@example.com', '2025-01-10'),
('이지은', 'jieun@example.com', '2025-02-15'),
('박서준', 'seojun@example.com', '2025-03-20'),
('최유진', 'yujin@example.com', '2025-04-05'),
('정하늘', 'haneul@example.com', '2025-05-12'),
('강도윤', 'doyun@example.com', '2025-06-18'),
('윤서연', 'seoyeon@example.com', '2025-07-22'),
('장현우', 'hyunwoo@example.com', '2025-08-30'),
('한지민', 'jimin@example.com', '2025-09-14'),
('오수빈', 'subin@example.com', '2025-10-01');


-- ==========================================
-- 2. 도서 샘플 데이터 (books)
-- ==========================================

INSERT INTO books (isbn, title, published)
VALUES
('9780132350884', 'Clean Code', 2008),
('9780201616224', 'The Pragmatic Programmer', 1999),
('9780134685991', 'Effective Java', 2017),
('9780596007126', 'Head First Design Patterns', 2004),
('9780131103627', 'The C Programming Language', 1988),
('9781491950296', 'Fluent Python', 2015),
('9780134494166', 'Clean Architecture', 2017),
('9780262033848', 'Introduction to Algorithms', 2009),
('9781617296086', 'Grokking Algorithms', 2016),
('9780134757599', 'Refactoring', 2018);


-- ==========================================
-- 3. 저자 샘플 데이터 (authors)
-- ==========================================

INSERT INTO authors (name)
VALUES
('Robert C. Martin'),
('Andrew Hunt'),
('David Thomas'),
('Joshua Bloch'),
('Eric Freeman'),
('Elisabeth Robson'),
('Brian W. Kernighan'),
('Dennis M. Ritchie'),
('Luciano Ramalho'),
('Martin Fowler');


-- ==========================================
-- 4. 도서-저자 연결 데이터 (book_authors)
-- ==========================================

INSERT INTO book_authors (isbn, author_id)
VALUES
('9780132350884', 1),
('9780201616224', 2),
('9780201616224', 3),
('9780134685991', 4),
('9780596007126', 5),
('9780596007126', 6),
('9780131103627', 7),
('9780131103627', 8),
('9781491950296', 9),
('9780134494166', 1);


-- ==========================================
-- 5. 실물 도서 샘플 데이터 (copies)
-- ==========================================

INSERT INTO copies (isbn, shelf)
VALUES
('9780132350884', 'A-01'),
('9780201616224', 'A-02'),
('9780201616224', 'A-03'),
('9780134685991', 'B-01'),
('9780596007126', 'B-02'),
('9780131103627', 'B-03'),
('9781491950296', 'C-01'),
('9780134494166', 'C-02'),
('9780262033848', 'C-03'),
('9781617296086', 'D-01');


-- ==========================================
-- 6. 대여 샘플 데이터 (loans)
-- ==========================================

INSERT INTO loans
    (member_id, copy_id, loaned_on, due_on, returned_on)
VALUES
(1, 1, '2026-01-01', '2026-01-14', '2026-01-10'),
(2, 2, '2026-01-03', '2026-01-16', '2026-01-15'),
(3, 3, '2026-01-05', '2026-01-18', NULL),
(4, 4, '2026-01-07', '2026-01-20', '2026-01-19'),
(5, 5, '2026-01-09', '2026-01-22', NULL),
(6, 6, '2026-01-11', '2026-01-24', '2026-01-20'),
(7, 7, '2026-01-13', '2026-01-26', NULL),
(8, 8, '2026-01-15', '2026-01-28', '2026-01-25'),
(9, 9, '2026-01-17', '2026-01-30', NULL),
(10, 10, '2026-01-19', '2026-02-01', NULL);
