CREATE TABLE authors (
	auth_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year YEAR CHECK (birth_year > 1950 AND birth_year < 2026) ,
    nationality VARCHAR(20) NOT NULL
);

CREATE TABLE books (
	book_id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category ENUM("Kinhdi","Hanhdong","romantic"),
    price DECIMAL(12,4) NOT NULL  DEFAULT 0 CHECK ( price >= 0 ),
    publish_year INT CHECK (publish_year <= YEAR(CURDATE())),
    auth_id INT,	
    FOREIGN KEY (auth_id) REFERENCES authors(auth_id)
);

CREATE TABLE customers (
	customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone char(11) NOT NULL UNIQUE,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);