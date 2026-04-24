create database ShopManager; 
use ShopManager;

create table categories (
    category_id int primary key auto_increment,
    category_name varchar(255) not null
);

create table products (
    product_id int primary key auto_increment,
    product_name varchar(255) not null,
    price decimal(12,2) not null check (price >= 0),
    stock int not null check (stock >= 0),
    category_id int,
    foreign key (category_id) references categories(category_id)
);

insert into categories values 
(1,'Điện tử'), 
(2, 'Thời trang');

insert into products values 
(1, 'Iphone 15', 25000000, 10, 1), 
(2, 'Samsung S23', 20000000, 5, 1), 
(3, 'Áo sơ mi nam', 500000, 50, 2), 
(4, 'Giày thể thao', 120000, 20, 2);

update products 
set price = 26000000 
where product_id = 1;

update products
set stock = stock + 10 
where category_id = 1;

delete from products
where product_id = 4;

delete from products
where price < 1000000;

select * from products;

select * from products where stock > 15;

select * from products
where price between 1000000 and 25000000;

select * from products
where product_name != 'iPhone 15'
and stock > 0;

select * from products
where category_id != 1
and price > 500000;
