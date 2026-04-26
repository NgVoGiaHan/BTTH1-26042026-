CREATE DATABASE IF NOT EXISTS BookWormDB;
USE BookWormDB;

CREATE TABLE authors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    nationality VARCHAR(50)
);

CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(50),
    author_id INT,
    price DECIMAL(15, 2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES 
(N'Nguyễn Nhật Ánh', 1955, N'Việt Nam'),
(N'Conan Doyle', 1859, N'Anh'),
(N'Dale Carnegie', 1888, N'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES 
(N'Mắt Biếc', N'Văn học', 1, 110000, 1990),
(N'Cho tôi xin một vé đi tuổi thơ', N'Văn học', 1, 85000, 2008),
(N'Thám tử Sherlock Holmes', N'Trinh thám', 2, 150000, 1887),
(N'Dấu bộ tứ', N'Trinh thám', 2, 120000, 1890),
(N'Đắc Nhân Tâm', N'Kỹ năng', 3, 76000, 1936),
(N'Quẳng gánh lo đi và vui sống', N'Kỹ năng', 3, 82000, 1948),
(N'Cô gái đến từ hôm qua', N'Văn học', 1, 95000, 1989),
(N'Thung lũng sợ hãi', N'Trinh thám', 2, 135000, 1915);

INSERT INTO customers (full_name, email, phone) VALUES 
(N'Nguyễn Võ Gia Hân', 'giahan@gmail.com', '0901234567'),
(N'Hoàng Mai Phương', 'maiphuong@gmail.com', '0907654321'),
(N'Huỳnh Thị Ánh Hồng', 'anhhong@gmail.com', '0911223344'),
(N'Nguyễn Phương Vy', 'phuongvy@student.vn', '0988776655'),
(N'Đoàn Minh Anh', 'minhanh@edu.vn', '0944556677');

INSERT INTO customers (full_name, email, phone) VALUES 
(N'Người Nhập Trùng', 'giahan@gmail.com', '0888999000');

SELECT * FROM authors;
SELECT * FROM books;
SELECT * FROM customers;