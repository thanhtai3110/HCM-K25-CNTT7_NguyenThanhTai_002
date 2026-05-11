CREATE DATABASE IF NOT EXISTS  shop_db;

USE shop_db;

CREATE TABLE IF NOT EXISTS   Categories (
	category_id VARCHAR(10) PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE IF NOT EXISTS   Products (
	product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Available',
    category_id VARCHAR(10) ,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE IF NOT EXISTS   Orders (
	order_id INT PRIMARY KEY AUTO_INCREMENT ,
    order_date DATETIME NOT NULL ,
    total_amount DECIMAL(15,2),
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS   Order_detail (
	detail_id INT PRIMARY KEY AUTO_INCREMENT ,
    order_id INT NOT NULL,
    product_id VARCHAR(10) NOT NULL,
    quantity INT NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,
    
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Categories (category_id,category_name,description)
VALUES
('C01','Coffee','All types of coffee beans and brews'),
('C02','Tea & Fruit','Fresh fruit juices and tea'),
('C03','Bakery','Cakes and pastries');

INSERT INTO Products (product_id,product_name,price,status,category_id)
VALUES
('P001','Espresso',35000,'Available','C01'),
('P002','Matcha Latte',45000,'Available','C02'),
('P003','Tiramisu',55000,'Available','C03'),
('P004','Cold Brew',50000,'Out of Stock','C01'),
('P005','Croissant',30000,'Available','C03');

INSERT INTO Orders (order_date,total_amount,customer_name)
VALUES 
('2025-01-01 08:30:00',80000,'Mr. An'),
('2025-01-01 09:15:00',45000,'Ms. Hoa'),
('2025-01-02 14:00:00',140000,'Mr. Binh'),
('2025-01-03 10:00:00','35000','Anonymous'),
('2025-01-03 11:20:00','90000','Ms. Lan');

INSERT INTO Order_detail (order_id,product_id,quantity,subtotal)
VALUES
('1','P001','1',35000),
('1','P004','1',50000),
('3','P002','3',135000),
('3','P001','2',70000),
('5','P003','2',110000);

-- Chuyển trạng thái (status) của sản phẩm 'Cold Brew' sang 'Available'
SET SQL_SAFE_UPDATES = 0;

UPDATE Products
SET status = 'Available'
WHERE product_id = 'P004';

-- Tăng giá bán (price) thêm 10% cho tất cả các sản phẩm 
-- thuộc danh mục 'Bakery' (mã 'C03')

UPDATE Products
SET price = price * 1.1
WHERE category_id = 'C03';


-- Xóa các chi tiết đơn hàng (order_details) có số lượng  bằng 0 
-- hoặc tổng chi tiết đơn nhỏ hơn 50000 

DELETE FROM Order_detail 
WHERE subtotal < 50000;

SET SQL_SAFE_UPDATES = 1;

-- Liệt kê product_id, product_name, price của các sản phẩm có giá từ 40,000 trở lên và đang còn hàng (Available).
SELECT product_id, product_name, price FROM Products
WHERE price >= 40000 AND status = 'Available';

-- Lấy thông tin order_id, order_date, customer_name của 
-- các khách hàng có tên bắt đầu bằng chữ 'M'
SELECT order_id, order_date, customer_name FROM Orders
 WHERE customer_name LIKE 'M%';

-- product_name, price. Sắp xếp theo giá giảm dần.
SELECT product_name, price FROM Products
order by price DESC;

-- Lấy 3 đơn hàng mới nhất (dựa vào order_date)
SELECT order_date,total_amount,customer_name FROM Orders
WHERE order_date  > '2025-01-01 08:30:00'
LIMIT 3;

-- Hiển thị danh sách sản phẩm, bỏ qua 2 sản phẩm đầu tiên và lấy 3 sản phẩm tiếp theo
 SELECT * FROM Products
 LIMIT 3 OFFSET 2;
 
 -- Hiển thị product_name, price và 
 -- tên danh mục (category_name) của từng sản phẩm
 SELECT P.product_name, P.price, C.category_name
FROM Products P
INNER JOIN Categories C 
ON P.category_id = C.category_id;

-- Lấy danh sách sản phẩm có giá cao hơn giá trung bình của 
-- tất cả sản phẩm trong quán
SELECT * FROM Products 
WHERE price > (SELECT AVG(price) FROM Products) ;













