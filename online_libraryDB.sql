-- CREATE DATABASE `online_libraryDB`;

-- create tables 
CREATE TABLE IF NOT EXISTS `authors`(
    `author_id` INT PRIMARY KEY AUTO_INCREMENT,
    `author_name` VARCHAR(50) NOT NULL,
    `birth_year` INT NOT NULL
);
CREATE TABLE IF NOT EXISTS `books`(
    `book_id` INT PRIMARY KEY AUTO_INCREMENT,
    `book_genre` ENUM("FICTION", "NON-FICTION"),
    `isbn` INT NOT NULL,
    `title` VARCHAR(50) NOT NULL,
    `publication_year` INT NOT NULL,
    `copies_available` INT NOT NULL,
    `timestamp` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS `members`(
    `member_id` INT PRIMARY KEY AUTO_INCREMENT,
    `full_name` VARCHAR(50) NOT NULL,
    `email` VARCHAR(50) NOT NULL,
    `membership_date` INT NOT NULL
);
CREATE TABLE IF NOT EXISTS `loan`(
    `loan_id` INT PRIMARY KEY AUTO_INCREMENT,
    `loan_date` INT NOT NULL,
    `loan_return` INT NOT NULL
);

SET FOREIGN_KEY_CHECKS = 0;

-- AUTHORS (engine fix)
ALTER TABLE authors ENGINE=InnoDB;

-- BOOKS FIXES
ALTER TABLE books 
ADD COLUMN author_id INT NOT NULL,
MODIFY isbn VARCHAR(20) NOT NULL;

ALTER TABLE books ENGINE=InnoDB;

ALTER TABLE books
ADD CONSTRAINT fk_books_authors
FOREIGN KEY (author_id)
REFERENCES authors(author_id);

-- MEMBERS FIXES
ALTER TABLE members
MODIFY membership_date DATE NOT NULL,
MODIFY email VARCHAR(100) NOT NULL;

ALTER TABLE members ENGINE=InnoDB;

-- LOAN FIXES
ALTER TABLE loan
ADD COLUMN book_id INT NOT NULL,
ADD COLUMN member_id INT NOT NULL,
MODIFY loan_date DATE NOT NULL,
MODIFY loan_return DATE;

ALTER TABLE loan ENGINE=InnoDB;

ALTER TABLE loan
ADD CONSTRAINT fk_loan_books
FOREIGN KEY (book_id)
REFERENCES books(book_id);

ALTER TABLE loan
ADD CONSTRAINT fk_loan_members
FOREIGN KEY (member_id)
REFERENCES members(member_id);

ALTER TABLE loan
ADD CONSTRAINT chk_loan_dates
CHECK (loan_return IS NULL OR loan_return > loan_date);

-- OPTIONAL CONSTRAINTS
ALTER TABLE books ADD UNIQUE (isbn);
ALTER TABLE members ADD UNIQUE (email);

SET FOREIGN_KEY_CHECKS = 1;