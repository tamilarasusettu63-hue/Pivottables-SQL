-- Sample sales database (made up for practice)
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    city        TEXT NOT NULL
);

CREATE TABLE orders (
    order_id    INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    product     TEXT NOT NULL,
    quantity    INTEGER NOT NULL,
    amount      INTEGER NOT NULL,   -- total order value in INR
    order_date  TEXT NOT NULL,      -- YYYY-MM-DD
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES
 (1,'John Smith','Chennai'),(2,'Priya Nair','Kochi'),(3,'Arun Kumar','Chennai'),
 (4,'Mary Johnson','Mumbai'),(5,'Rahul Sharma','Delhi'),(6,'Anita Desai','Mumbai'),
 (7,'David Lee','Chennai'),(8,'Sneha Reddy','Hyderabad'),(9,'Meera Iyer','Kochi'),
 (10,'Tom Baker','Delhi');

INSERT INTO orders VALUES
 (101,1,'Notebook',3,135,'2025-03-12'),
 (102,2,'Desk Lamp',1,350,'2025-03-13'),
 (103,3,'Pen Pack',10,200,'2025-03-14'),
 (104,4,'Backpack',2,1598,'2025-03-15'),
 (105,5,'Water Bottle',4,796,'2025-03-16'),
 (106,6,'USB Drive',2,598,'2025-03-17'),
 (107,7,'Notebook',5,225,'2025-03-18'),
 (108,8,'Desk Lamp',2,700,'2025-03-19'),
 (109,10,'Water Bottle',1,199,'2025-03-20'),
 (110,9,'Backpack',1,799,'2025-03-21'),
 (111,1,'USB Drive',3,897,'2025-03-22'),
 (112,3,'Backpack',1,799,'2025-03-23'),
 (113,4,'Desk Lamp',3,1050,'2025-03-24'),
 (114,6,'Notebook',8,360,'2025-03-25'),
 (115,2,'Backpack',2,1598,'2025-03-26'),
 (116,5,'USB Drive',1,299,'2025-03-27'),
 (117,8,'Pen Pack',6,120,'2025-03-28'),
 (118,7,'Desk Lamp',1,350,'2025-03-29'),
 (119,9,'Water Bottle',3,597,'2025-03-30'),
 (120,1,'Backpack',1,799,'2025-03-31');
