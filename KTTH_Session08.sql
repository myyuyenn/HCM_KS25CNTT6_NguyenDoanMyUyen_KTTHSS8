CREATE DATABASE BookStoreDB;
USE BookStoreDB;

CREATE TABLE Category(
category_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
category_name VARCHAR(100) NOT NULL,
description VARCHAR(255)
);

CREATE TABLE Book (
book_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
title VARCHAR(150) NOT NULL,
status INT DEFAULT 1,
publish_date DATE,
price DECIMAL,
category_id INT,
FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE BookOrder(
order_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
customer_name VARCHAR(100) NOT NULL,
book_id INT,
FOREIGN KEY (book_id) REFERENCES Book(book_id) ON DELETE CASCADE,
order_date DATE DEFAULT (CURRENT_DATE),
delivery_date DATE
);
-- Câu 2: Thêm cột author_name vào bảng Book
ALTER TABLE Book
ADD COLUMN author_name VARCHAR(100) NOT NULL;
-- Sửa kiểu dữ liệu: Thay đổi cột customer_name trong bảng BookOrder 
ALTER TABLE BookOrder 
MODIFY COLUMN customer_name VARCHAR(200);
-- Thêm ràng buộc: Thêm ràng buộc CHECK cho bảng BookOrder để đảm bảo delivery_date luôn lớn hơn hoặc bằng order_date.
ALTER TABLE BookOrder
ADD CONSTRAINT chk_delivery_order_date CHECK (delivery_date >= order_date);
-- Câu 3: Thao tác dữ liệu
-- bảng categogy 
INSERT INTO Category (category_name,description)
VALUES ('IT & Tech','Sách lập trình'),
('Business','Sách kinh doanh'),
('Novel','Tiểu thuyết');
-- bảng book
INSERT INTO Book VALUES 
('1','Clean Code','1','2020-05-10','500000','1','Robert C. Martin'),
('2','Đắc Nhân Tâm','0','2018-08-20','150000','2','Dale Carnegie'),
('3','JavaScript Nâng cao','1','2023-01-15','350000','1','Kyle Simpson'),
('4','Nhà Giả Kim','0','2015-11-25','12000','3','Paulo Coelho');
-- bảng bookorder
INSERT INTO BookOrder VALUES
('101','Nguyen Hai Nam','1','2025-01-10','2025-01-15'),
('102','Tran Bao Ngoc','3','2025-02-05','2025-02-10'),
('103','Le Hoang Yen','4','2025-03-12','NULL');
-- cập nhật dữ liệu
UPDATE Book 
SET price = price + 50000
WHERE category_id = 1;

UPDATE BookOrder 
SET delivery_date ='2025-12-31'
WHERE delivery_date IS NULL;

-- Xóa dữ liệu
DELETE FROM  BookOrder
WHERE order_date < '2025-02-01';
-- Truy vấn dữ liệu nâng cao
-- CASE & AS
SELECT title, author_name,
       CASE WHEN status = 1 THEN 'Còn hàng' ELSE 'Hết hàng' END AS status_name
FROM Book;

-- Hàm hệ thống: viết hoa title và tính số năm xuất bản
SELECT UPPER(title) AS title_upper,
       TIMESTAMPDIFF(YEAR, publish_date, CURDATE()) AS years_since_publish
FROM Book;

-- INNER JOIN: title, price, category_name
SELECT b.title, b.price, c.category_name
FROM Book b
INNER JOIN Category c ON b.category_id = c.category_id;

-- ORDER BY & LIMIT: 2 cuốn sách giá cao nhất
SELECT title, price
FROM Book
ORDER BY price DESC
LIMIT 2;

-- GROUP BY & HAVING: thể loại có >= 2 sách
SELECT c.category_name, COUNT(b.book_id) AS num_books
FROM Book b
JOIN Category c ON b.category_id = c.category_id
GROUP BY c.category_name
HAVING COUNT(b.book_id) >= 2;

-- Scalar Subquery: sách có giá > giá trung bình
SELECT title, price
FROM Book
WHERE price > (SELECT AVG(price) FROM Book);

-- IN Operator Subquery: sách đã từng được đặt hàng
SELECT title, author_name
FROM Book
WHERE book_id IN (SELECT book_id FROM BookOrder);

-- Correlated Subquery: sách có giá cao nhất trong thể loại
SELECT title, price, category_id
FROM Book b
WHERE price = (
    SELECT MAX(price)
    FROM Book
    WHERE category_id = b.category_id
);





