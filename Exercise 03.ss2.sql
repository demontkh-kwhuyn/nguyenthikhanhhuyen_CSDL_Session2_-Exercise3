create table customers (
id_CM int primary key auto_increment,
full_name varchar(100) not null,
email varchar(100) not null unique,
age int check (age >=0 and age <=120)
);

create table orders (
id_OD int primary key auto_increment,
date_OD datetime default current_timestamp,
total_amount decimal(10,2) not null default 0 check (total_amount >= 0),
id_CM int not null,
constraint customer_order
foreign key(id_CM) references customers(id_CM)
on delete cascade  -- tuy chon xoa khach hang
);