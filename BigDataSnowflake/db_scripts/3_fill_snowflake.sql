insert into pets (type, name, breed)
select distinct customer_pet_type, customer_pet_name, customer_pet_breed
from mock_data;

insert into customers (
	first_name,	last_name,	age,
	email,	country, postal_code, pet_id)
select mock_data.customer_first_name, mock_data.customer_last_name,
	mock_data.customer_age,	mock_data.customer_email,
	mock_data.customer_country, mock_data.customer_postal_code,
	pets.id
from mock_data join pets on
mock_data.customer_pet_name = pets.name and
mock_data.customer_pet_type = pets.type and
mock_data.customer_pet_breed =pets.breed;

insert into stores (name, location, city,
	state, country, phone, email)
select distinct store_name, store_location, store_city,
	store_state, store_country, store_phone, store_email from mock_data;


insert into suppliers (name, contact, email,
	phone, address, city, country)
select distinct supplier_name, supplier_contact, supplier_email,
	supplier_phone, supplier_address, supplier_city, supplier_country from mock_data;


insert into products (name,	category, price, quantity, 
	weight,	color, size, brand,	material, description,
	rating,	reviews, release_date, expiry_date,	pet_category,
	supplier_id)
select mock_data.product_name, mock_data.product_category,
mock_data.product_price, mock_data.product_quantity, 
mock_data.product_weight, mock_data.product_color,
mock_data.product_size, mock_data.product_brand,
mock_data.product_material, mock_data.product_description,
mock_data.product_rating, mock_data.product_reviews,
mock_data.product_release_date, mock_data.product_expiry_date,
mock_data.pet_category, suppliers.id
from mock_data join suppliers
on mock_data.supplier_email = suppliers.email;


insert into sellers (first_name, last_name,
    email, country,	postal_code)
select seller_first_name, seller_last_name,
    seller_email, seller_country,	seller_postal_code
from mock_data;

insert into sales (date, customer_id, seller_id,
	product_id,	store_id, quantity,	total_price)
select mock_data.sale_date, mock_data.sale_customer_id,
mock_data.sale_seller_id, mock_data.sale_product_id,
stores.id, mock_data.sale_quantity,	mock_data.sale_total_price
from mock_data 
join stores on mock_data.store_email = stores.email;



