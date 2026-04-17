create database shopmanager;
use shopmanager;

create table Categories (
category_id int primary key , 
category_name varchar(100) not null 
);

create table Products (
product_id int primary key,
product_name varchar(100) not null,
price decimal (10,2) not null check (price>0),
stock int not null check(stock >= 0),
category_id INT, 
foreign key  (category_id ) references  Categories(category_id)
);

insert into Categories (category_id,category_name)
values 
(1,"điện tử"),
(2,"thời trang");

insert into Products (product_id ,product_name ,price ,stock,category_id)
values 
(1 , iPhone_15 ,  25000000 , 10 , 1),
(2 , Samsung_S23 , 20000000 , 5 , 1),
(3 , Áo_sơ_mi_nam , 500000 , 50 , 2),
(4 , Giày_thể_thao , 1200000 , 20 , 2);

update Products
set price ="26000000"
where product_id = 1;

update Products
set stock = stock*10
where Categories ="điện tử";


