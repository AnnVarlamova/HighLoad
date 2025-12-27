create table pets (
	id serial primary key,
	type varchar(50),
	name varchar(50),
	breed varchar(50)
);

create table customers (
	id serial primary key,
	first_name varchar(50),
	last_name varchar(50),
	age int4,
	email varchar(50),
	country varchar(50),
	postal_code varchar(50),
	pet_id int4 references  pets(id)
);

create table suppliers (
	id serial primary key, 
	name varchar(50),
	contact varchar(50),
	email varchar(50),
	phone varchar(50),
	address varchar(50),
	city varchar(50),
	country varchar(50)
);

create table products (
	id serial primary key,
	name varchar(50),
	category varchar(50),
	price float4, 
	quantity int4, 
	weight float4,
	color varchar(50),
	size varchar(50),
	brand varchar(50),
	material varchar(50),
	description varchar(1024),
	rating float4,
	reviews int4,
	release_date date,
	expiry_date date,
	pet_category varchar(50),
	supplier_id int4 references suppliers(id)
);

create table stores (
	id serial primary key, 
	name varchar(50),
	location varchar(50),
	city varchar(50),
	state varchar(50),
	country varchar(50),
	phone varchar(50),
	email varchar(50)	
);

create table sellers (
	id serial primary key,
	first_name varchar(50),
	last_name varchar(50),
	email varchar(50),
	country varchar(50),
	postal_code varchar(50)
);

create table sales (
	id serial primary key,
	date date,
	customer_id int4 references customers(id),
	seller_id int4 references sellers(id),
	product_id int4 references products(id),
	store_id int4 references stores(id),
	quantity int4,
	total_price float4
);









