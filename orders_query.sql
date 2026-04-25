create table orders (
	order_id serial primary key,
	customer_name varchar default 0,
	food_item varchar default 0,
	category varchar default 0,
	price int,
	quantity int,
	order_date date,
	city varchar default 0
);

INSERT INTO orders (customer_name, food_item, category, price, quantity, order_date, city) VALUES
('Amit', 'Pizza', 'Fast Food', 300, 2, '2024-04-01', 'Pune'),
('Sneha', 'Burger', 'Fast Food', 150, 1, '2024-04-02', 'Mumbai'),
('Rahul', 'Biryani', 'Main Course', 250, 3, '2024-04-03', 'Delhi'),
('Priya', 'Pasta', 'Fast Food', 200, 2, '2024-04-04', 'Pune'),
('Karan', 'Thali', 'Main Course', 180, 1, '2024-04-05', 'Nagpur'),
('Neha', 'Pizza', 'Fast Food', 320, 1, '2024-04-06', 'Mumbai'),
('Vikas', 'Biryani', 'Main Course', 270, 2, '2024-04-07', 'Bangalore'),
('Anjali', 'Sandwich', 'Snacks', 120, 2, '2024-04-08', 'Pune'),
('Rohit', 'Pasta', 'Fast Food', 220, 1, '2024-04-09', 'Delhi'),
('Pooja', 'Burger', 'Fast Food', 160, 3, '2024-04-10', 'Mumbai'),
('Suresh', 'Thali', 'Main Course', 190, 2, '2024-04-11', 'Pune'),
('Meena', 'Sandwich', 'Snacks', 130, 1, '2024-04-12', 'Nagpur'),
('Arjun', 'Pizza', 'Fast Food', 350, 2, '2024-04-13', 'Bangalore'),
('Kavita', 'Biryani', 'Main Course', 260, 1, '2024-04-14', 'Mumbai'),
('Deepak', 'Pasta', 'Fast Food', 210, 2, '2024-04-15', 'Delhi'),
('Nisha', 'Burger', 'Fast Food', 170, 2, '2024-04-16', 'Pune'),
('Ramesh', 'Thali', 'Main Course', 200, 1, '2024-04-17', 'Nagpur'),
('Swati', 'Sandwich', 'Snacks', 140, 3, '2024-04-18', 'Mumbai'),
('Akash', 'Pizza', 'Fast Food', 330, 1, '2024-04-19', 'Bangalore'),
('Divya', 'Biryani', 'Main Course', 280, 2, '2024-04-20', 'Pune');

select * from orders

-- WHERE Conditions 

select * from orders
where city = 'Pune';

select * from orders
where price > 250;

select * from orders 
where category = 'Fast Food' AND city = 'Mumbai';

select * from orders
where quantity between 2 and 3;

select * from orders 
where food_item in ('Pizza','Biryani');

select * from orders 
where customer_name like 'A%';

select * from orders 
where city != 'Delhi';

select * from orders 
where order_date > '2024-04-10';

select city, SUM(price * quantity) as total_sales
from orders
group by city;

select * from orders 
where price > 200 and quantity >= 2 and city = 'Pune';

select * from orders 
where category = 'Fast Food' or price > 300;

select * from orders 
where not category = 'Snacks';





