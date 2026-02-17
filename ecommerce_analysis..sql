-- =========================
-- CUSTOMERS TABLE
-- =========================
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(20),
    city VARCHAR(15)
);

INSERT INTO customers VALUES
(101, 'Komal', 'Delhi'),
(102, 'Aditya', 'Haryana');

-- =========================
-- ORDERS TABLE
-- =========================
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders VALUES
(1, 101, '2025-03-25'),
(2, 102, '2025-09-10');

-- =========================
-- PRODUCTS TABLE
-- =========================
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(10),
    category VARCHAR(15),
    price DOUBLE PRECISION
);

INSERT INTO products VALUES
(1, 'powder', 'fashion', 250),
(2, 'chocolate', 'food', 100),
(3, 'cake', 'food', 500);

-- =========================
-- ORDER_ITEMS TABLE
-- =========================
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items VALUES
(201, 1, 1, 100),
(202, 2, 2, 150),
(203, 2, 2, 50),
(204, 1, 1, 110);


--Show the customer name and their order ID.
select c.name,
o.order_id from customers c
join orders o
on c.customer_id=o.customer_id


--Show the customer name, order ID, and order date for each order.
select c.name,
o.order_id, 
o.order_date from customers c 
join orders o 
on c.customer_id=o.customer_id


--Show the order ID, product name, and quantity for each order item.
select ot.order_id,
p.product_name,
ot.quantity from order_items ot
join products p
on ot.product_id=p.product_id


--Show only the orders that contain products from the food category.
select p.product_name,
p.category,
ot.order_id from products p
join order_items ot
on p.product_id=ot.order_id
where category='food'


--Show the total quantity ordered by each customer.
SELECT
    c.name,
    SUM(oi.quantity) AS total_quantity
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.name;


--Show the product name and total quantity sold for each product.
select p.product_name,
sum(oi.quantity) from products p
left join order_items oi
on p.product_id = oi.product_id
group by p.product_name;


--Show the orders where the same product was ordered more than once in the same order.
select order_id,
product_id from order_items
group by order_id, product_id
having count(*)>1;


