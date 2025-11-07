CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_name VARCHAR(100),
    quantity INT,
    price NUMERIC(10,2)
);

INSERT INTO customers (customer_name, city) VALUES
('Nguyen Van A', 'Ha Noi'),
('Tran Thi B', 'Da Nang'),
('Le Van C', 'Ho Chi Minh'),
('Pham Thi D', 'Can Tho'),
('Do Van E', 'Hai Phong');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-11-01', 1500000.00),
(2, '2025-11-02', 2300000.00),
(3, '2025-11-03', 1800000.00),
(4, '2025-11-04', 1200000.00),
(5, '2025-11-05', 2100000.00);

INSERT INTO order_items (order_id, product_name, quantity, price) VALUES
(1, 'Apple Watch SE', 1, 750000.00),
(1, 'Apple Watch Band', 1, 300000.00),
(2, 'iPhone 15 Pro Case', 2, 450000.00),
(3, 'AirPods Pro', 1, 1800000.00),
(4, 'MacBook Charger 67W', 1, 1200000.00);


/*
 ALIAS:
Hiển thị danh sách tất cả các đơn hàng với các cột:
Tên khách (customer_name)
Ngày đặt hàng (order_date)
Tổng tiền (total_amount)
 */

 select c.customer_name as "Ten Khach", o.order_date as "Ngay Dat", o.total_amount as "Tong Tien"
     from orders o
 join customers c on c.customer_id = o.customer_id;

/*
 Aggregate Functions:
Tính các thông tin tổng hợp:
Tổng doanh thu (SUM(total_amount))
Trung bình giá trị đơn hàng (AVG(total_amount))
Đơn hàng lớn nhất (MAX(total_amount))
Đơn hàng nhỏ nhất (MIN(total_amount))
Số lượng đơn hàng (COUNT(order_id))
 */
 select sum(o.total_amount) as tong_doanh_thu
     from orders o;

select avg(o.total_amount) as gia_trung_binh
    from orders o;

select max(o.total_amount)
    from orders o;

select min(o.total_amount)
    from orders o;

select count(o.order_id)
    from orders o;

/*
 GROUP BY / HAVING:
Tính tổng doanh thu theo từng thành phố
chỉ hiển thị những thành phố có tổng doanh thu lớn hơn 10.000
 */
select c.city, sum(o.total_amount) as tong_doanh_thu
    from orders o
join customers c on o.customer_id = c.customer_id
group by c.city
having sum(o.total_amount) > 10000;

/*
JOIN:
Liệt kê tất cả các sản phẩm đã bán, kèm:
Tên khách hàng
Ngày đặt hàng
Số lượng và giá
(JOIN 3 bảng customers, orders, order_items)
 */

select c.customer_name as ten_khach_hang, o.order_date as ngay_dat, oi.quantity as so_luong, oi.price as gia
    from customers c
join orders o on c.customer_id = o.customer_id
join order_items oi on o.order_id = oi.order_id;

/*
 Subquery:
Tìm tên khách hàng có tổng doanh thu cao nhất.
Gợi ý: Dùng SUM(total_amount) trong subquery để tìm MAX
 */

select c.customer_name ,sum(o.total_amount) as tong_tien
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id
having sum(o.total_amount) = (
select max(tong_tien) from (
select sum(o.total_amount) as tong_tien
    from orders o
group by o.customer_id) as tong_tien);

/*
 UNION và INTERSECT:
Dùng UNION để hiển thị danh sách tất cả thành phố có khách hàng hoặc có đơn hàng
Dùng INTERSECT để hiển thị các thành phố vừa có khách hàng vừa có đơn hàng
 */

select city from customers;

union

select c.city
    from orders o
join customers c on c.customer_id = o.customer_id;


select city from customers;

intersect

select c.city
from orders o
         join customers c on c.customer_id = o.customer_id;
