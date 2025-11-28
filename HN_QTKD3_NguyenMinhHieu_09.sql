-- Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL (20 điểm)
-- Câu 1. Tạo CSDL và các bảng (10 điểm)
create database RestaurantDB;
use  RestaurantDB;

create table Customers(
customer_id INT primary key auto_increment,
customer_name VARCHAR(100) not null,
phone VARCHAR(15),
email VARCHAR(100) unique,
loyalty_level VARCHAR(20)
);

create table Dishes(
dish_id INT primary key auto_increment,
dish_name VARCHAR(100) not null,
price DECIMAL(10, 2),
category VARCHAR(50)
);

create table Orders( 
order_id INT primary key auto_increment,
customer_id INT, 
foreign key (customer_id) references Customers(customer_id),
dish_id INT,
foreign key (dish_id) references Dishes(dish_id),
table_number INT,
order_date DATETIME,
quantity INT
);

-- Câu 2: Thêm dữ liệu (10 điểm)
insert into Customers values
(1,'Nguyen Van An', '0901111111', 'an.nguyen@email.com', 'Gold'),
(2,'Tran Thi Binh', '0902222222', 'binh.tran@email.com', 'Silver'),
(3,'Le Van Cuong', '0903333333', 'cuong.le@email.com', 'New'),
(4,'Pham Thi Dung', '0904444444', 'dung.pham@email.com', 'Gold'),
(5,'Hoang Van Em', '0905555555', 'em.hoang@email.com', 'New'),
(6,'Do Thi Hoa', '0906666666', 'hoa.do@email.com', 'Silver'),
(7,'Vu Van Giang', '0907777777', 'giang.vu@email.com', 'Gold'),
(8,'Bui Thi Hang', '0908888888', 'hang.bui@email.com', 'New'),
(9,'Ngo Van Hung', '0909999999', 'hung.ngo@email.com', 'Silver'),
(10,'Trinh Thi Khoi', '0910000000', 'khoi.trinh@email.com', 'New');

insert into Dishes values
(1,'Nem Ran', 50000, 'Khai vi'),
(2,'Salad Nga', 45000, 'Khai vi'),
(3,'Pho Bo', 60000, 'Mon chinh'),
(4,'Bun Cha', 65000, 'Mon chinh'),
(5,'Com Rang Dua Bo', 70000, 'Mon chinh'),
(6,'Bo Bit Tet', 150000, 'Mon chinh'),
(7,'My Y Sot Kem', 120000, 'Mon chinh'),
(8,'Banh Flan', 25000, 'Trang mieng'),
(9,'Che Hat Sen', 30000, 'Trang mieng'),
(10,'Canh Cua Ca Phao', 40000, 'Mon phu');

insert into Orders values
(1,1, 1, 10, '2024-03-01 12:00:00', 2),
(2,2, 2, 5, '2024-03-01 12:15:00', 1),
(3,3, 3, 2, '2024-03-01 12:30:00', 3),
(4,4, 4, 8, '2024-03-02 18:00:00', 2),
(5,5, 5, 4, '2024-03-02 18:30:00', 1),
(6,6, 6, 1, '2024-03-02 19:00:00', 2),
(7,7, 7, 3, '2024-03-03 12:00:00', 1),
(8,8, 8, 6, '2024-03-03 13:00:00', 5),
(9,9, 9, 7, '2024-03-04 19:30:00', 2),
(10,10, 10, 9, '2023-12-20 20:00:00', 1);

-- PHẦN 2: THAO TÁC DỮ LIỆU (DML) - (15 điểm)
-- Câu 3: Cập nhật dữ liệu (10 điểm)
-- Cập nhật giá (price) của món "Bo Bit Tet" thành 180000.
update dishes
set price = 180000
where dish_name = "Bo Bit Tet";
-- Cập nhật số bàn (table_number) của đơn hàng có order_id = 1 thành 12.
update Orders
set table_number = 12
where order_id = 1;

-- Câu 4: Cập nhật dữ liệu (5 điểm)
-- Xóa các đơn hàng trong bảng Orders có năm gọi món (order_date) là 2023.
delete from Orders
where year(order_date) = 2023;
-- Xóa món ăn có tên "Canh Cua Ca Phao" khỏi bảng Dishes.
delete from dishes
where dish_name = "Canh Cua Ca Phao";

-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 5: Truy vấn cơ bản (20 điểm)
-- Lấy ra danh sách các món ăn thuộc danh mục (category) là "Mon chinh".
select * from dishes
where category = "Mon Chinh";
-- Lấy ra danh sách các khách hàng có hạng thành viên (loyalty_level) là "Gold".
select * from customers
where loyalty_level = 'Gold';
-- Lấy ra các món ăn có giá (price) lớn hơn 100,000.
select * from dishes
where price > 100000;
-- Tìm kiếm các khách hàng có email chứa chữ "gmail" hoặc "email".
select * from customers
where email like "%email%" or "%gmail%";
-- Lấy ra thông tin của 3 đơn hàng mới nhất
select * from orders
order by order_date desc
limit 3;

-- Câu 6: Truy vấn nhiều bảng (20 điểm)
-- Lấy ra danh sách gồm: Tên khách hàng (customer_name), Tên món ăn (dish_name), Số lượng (quantity) và Ngày gọi (order_date).
SELECT c.customer_name,d.dish_name,od.quantity,o.order_date
FROM orders o
JOIN customers c     ON o.customer_id = c.customer_id
JOIN orders od ON o.order_id = od.order_id
JOIN dishes d          ON od.dish_id = d.dish_id;

-- Lấy ra tên món ăn và giá tiền của các đơn hàng mà khách hàng "Nguyen Van An" đã gọi.
SELECT d.dish_name, d.price
FROM orders o
JOIN customers c     ON o.customer_id = c.customer_id
JOIN orders od ON o.order_id = od.order_id
JOIN dishes d          ON od.dish_id = d.dish_id
WHERE c.customer_name = 'Nguyen Van An';
-- Hiển thị tên khách hàng và tổng tiền phải trả cho đơn hàng đó (Công thức: price * quantity, đặt tên cột là TotalBill).
SELECT c.customer_name,o.order_id,SUM(d.price * od.quantity) AS TotalBill
FROM orders o
JOIN customers c     ON o.customer_id = c.customer_id
JOIN orders od ON o.order_id = od.order_id
JOIN dishes d          ON od.dish_id = d.dish_id
GROUP BY o.order_id, c.customer_name;
-- Hiển thị danh sách các món ăn thuộc loại "Khai vi" và tên khách hàng đã gọi chúng.
SELECT d.dish_name,c.customer_name
FROM orders o
JOIN customers c     ON o.customer_id = c.customer_id
JOIN orders od ON o.order_id = od.order_id
JOIN dishes d          ON od.dish_id = d.dish_id
WHERE d.category = 'Khai vi';

-- Câu 7: Truy vấn gom nhóm (15 điểm)
-- Thống kê số lượng món ăn có trong mỗi danh mục (category).
SELECT category,COUNT(*) AS SoLuongMon
FROM dishes
GROUP BY category;
-- Tính giá trung bình (price) của các món ăn trong thực đơn.
SELECT AVG(price) AS GiaTrungBinh
FROM dishes;
-- Tìm những danh mục (category) có từ 2 món ăn trở lên.
SELECT category,COUNT(*) AS SoMon
FROM dishes
GROUP BY category
HAVING COUNT(*) >= 2;

-- Câu 8: Truy vấn lồng (10 điểm)
-- Hãy viết các câu lệnh để thực hiện yêu cầu sau:

-- Tìm thông tin món ăn (dish_name, price) có giá cao nhất trong nhà hàng.








