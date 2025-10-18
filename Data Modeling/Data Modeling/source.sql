-- Databricks notebook source
create table if not exists datamodeling.default.source(
  order_id int primary key,
  order_date date,
  customer_id int,
  customr_name varchar(100),
  customer_email varchar(100),
  product_id int ,
  product_name varchar(100),
  product_category varchar(50),
  unit_price decimal(10,2),
  quantity int,
  payment_type varchar(50),
  country varchar(100),
  last_updated Date
)

-- COMMAND ----------

insert into datamodeling.default.source(
    order_id,
    order_date,
    customer_id,
    customr_name,
    customer_email,
    product_id,
    product_name,
    product_category,
    unit_price,
    quantity,
    payment_type,
    country,
    last_updated)
values 
 (1, '2025-10-01', 101, 'Habiba Ahmed', 'habiba@example.com', 501, 'Wireless Mouse', 'Electronics', 25.50, 2, 'Credit Card', 'Egypt', '2025-10-02'),
(2, '2025-10-02', 102, 'Omar Khaled', 'omar.k@example.com', 502, 'Bluetooth Headphones', 'Electronics', 59.99, 1, 'Cash', 'UAE', '2025-10-03'),
(3, '2025-10-03', 103, 'Sara Hassan', 'sara.hassan@example.com', 503, 'Office Chair', 'Furniture', 120.00, 1, 'PayPal', 'Saudi Arabia', '2025-10-04'),
(4, '2025-10-04', 104, 'Ahmed Nabil', 'ahmed.nabil@example.com', 504, 'Running Shoes', 'Fashion', 89.99, 3, 'Credit Card', 'Egypt', '2025-10-05'),
(5, '2025-10-05', 105, 'Laila Mostafa', 'laila.m@example.com', 505, 'Smart Watch', 'Electronics', 199.99, 1, 'Debit Card', 'Kuwait', '2025-10-06'),
(6, '2025-10-06', 106, 'Youssef Ali', 'youssef.ali@example.com', 506, 'T-shirt', 'Fashion', 15.75, 4, 'Cash', 'Jordan', '2025-10-07'),
(7, '2025-10-07', 107, 'Mona Samir', 'mona.s@example.com', 507, 'Laptop', 'Electronics', 899.99, 1, 'Credit Card', 'Qatar', '2025-10-08'),
(8, '2025-10-08', 108, 'Karim Adel', 'karim.adel@example.com', 508, 'Coffee Maker', 'Home Appliances', 75.50, 2, 'PayPal', 'Oman', '2025-10-09'),
(9, '2025-10-09', 109, 'Nour Hany', 'nour.h@example.com', 509, 'Novel - The Alchemist', 'Books', 12.99, 5, 'Debit Card', 'Bahrain', '2025-10-09'),
(10, '2025-10-09', 110, 'Salma Tarek', 'salma.t@example.com', 510, 'Desk Lamp', 'Home Decor', 35.25, 2, 'Credit Card', 'Egypt', '2025-10-09');

-- COMMAND ----------

select * from datamodeling.default.source;

-- COMMAND ----------

insert into datamodeling.default.source(
    order_id,
    order_date,
    customer_id,
    customr_name,
    customer_email,
    product_id,
    product_name,
    product_category,
    unit_price,
    quantity,
    payment_type,
    country,
    last_updated)
values 
 (11, '2025-10-10', 111, 'mai ahmed', 'mai@example.com', 501, 'Wireless Mouse', 'Electronics', 25.50, 2, 'Credit Card', 'Egypt', '2025-10-10'),
(12, '2025-10-13', 112, 'Omar ahmed', 'omar@example.com', 502, 'Bluetooth Headphones', 'Electronics', 59.99, 1, 'Cash', 'UAE', '2025-10-13'),
(13, '2025-10-23', 113, 'Sara ahemd', 'saraahmed@example.com', 503, 'Office Chair', 'Furniture', 120.00, 1, 'PayPal', 'Saudi Arabia', '2025-10-23')