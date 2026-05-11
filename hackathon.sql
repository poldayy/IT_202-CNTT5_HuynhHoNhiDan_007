create database hackathon;
use hackathon;

create table customers(
	customer_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null unique
);

create table brands(
	brand_id varchar(5) primary key,
    brand_name varchar(100) not null unique
);


create table products(
	product_id varchar(5) primary key,
    product_name varchar(100) not null unique,
    
    brand_id varchar(5) not null,
    foreign key(brand_id) references brands(brand_id),
    
    price decimal(10,2) not null,
    stock int not null
);

create table orders(
	order_id int primary key auto_increment,
    
    customer_id varchar(5) not null,
    foreign key(customer_id) references customers(customer_id),
    
    product_id varchar(5) not null,
    foreign key(product_id) references products(product_id),
    
    
    status varchar(20) not null, 
    order_date date not null
);


-- insert customers
insert into customers
values
('C01', 'Nguyễn Văn An', 'an.nv@gmail.com', '0911111111'),
('C02', 'Nguyễn Thị Mai', 'mai.nt@gmail.com', '0922222222'),
('C03', 'Trần Quang Hải', 'hai.tq@gmail.com', '0933333333'),
('C04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0944444444'),
('C05', 'Vũ Đức Đam', 'dam.vd@gmail.com', '0955555555');


-- insert brands
insert into brands
values
('B01', 'Apple'),
('B02', 'Samsung'),
('B03', 'Sony'),
('B04', 'Dell');


-- insert products
insert into products
values
('P01', 'iPnhone 15 Pro Max', 'B01', 30000000, 10),
('P02', 'Macbook Pro M3', 'B01', 45000000, 5),
('P03', 'Galaxy S24 Ultra', 'B02', 25000000, 20),
('P04', 'PLayStaion 5', 'B03', 15000000, 8),
('P05', 'Dell XPS 15', 'B04', 35000000, 15);


-- insert orders
insert into orders
values
(1, 'C01', 'P01', 'Pending', '2025-10-01'),
(2, 'C02', 'P03', 'Completed', '2025-10-02'),
(3, 'C01', 'P02', 'Completed', '2025-10-03'),
(4, 'C04', 'P05', 'Cancelled', '2025-10-04'),
(5, 'C05', 'P01', 'Pending', '2025-10-05');

-- Part 1
-- Cau 3
update products
set stock = 10
where product_name = 'Dell XPS 15';

update products
set price = price * 1.05
where product_name = 'Dell XPS 15';


-- Cau 4
update customers
set phone = '0999999999'
where customer_id = 'C03';


-- Cau 5
delete from orders
where status = 'Completed'
and order_date < '2025-10-03';

-- Part 2
-- Cau 6
select product_id, product_name, price
from products
where price between 15000000 and 30000000
and stock > 0;

-- Cau 7
select full_name, email
from customers
where full_name like 'Nguyễn%';

-- Cau 8
select order_id, customer_id, order_date
from orders
order by order_date desc;

-- Cau 9
select *
from products
order by price desc
limit 3;

-- Cau 10
select product_name, stock 
from products
limit 2
offset 2;

-- part 3
-- Cau 11
select o.order_id, c.full_name, p.product_name, o.order_date
from orders o
join customers c
on c.customer_id = o.customer_id
join products p
on p.product_id = o.product_id
where status = 'Completed';

-- Cau 12
select b.brand_name, p.product_name
from brands b
left join products p
on p.brand_id = b.brand_id;

-- Cau 13
select status, count(order_id) as total_orders
from orders
group by status;

-- Cau 14
select o.customer_id, c.full_name, count(o.order_id) as total_orders
from orders o
join customers c
on c.customer_id = o.customer_id
group by customer_id
having count(o.order_id) >= 2;

-- Cau 15
select product_id, product_name, price
from products
where price < (select avg(price) 
				from products);
                

-- Cau 16
select c.full_name, c.phone 
from orders o
join customers c
on c.customer_id = o.customer_id
join products p
on p.product_id = o.product_id
where p.product_name = 'iPnhone 15 Pro Max';