--- Question 1 

-- Drop child tables first to avoid foreign key constraint errors
DROP TABLE IF EXISTS OrderProduct;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS ProductDetail_1NF;

-- Create the ProductDetail_1NF table to store order and customer information
CREATE TABLE ProductDetail_1NF (
  OrderID INT PRIMARY KEY,           -- Unique identifier for each order
  CustomerName VARCHAR(100)          -- Name of the customer
);

-- Insert sample data into ProductDetail_1NF
INSERT INTO ProductDetail_1NF (OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Create the Product table to store product information
-- Use the correct auto-increment syntax for your SQL dialect
-- For MySQL:
CREATE TABLE Product (
  ProductID INT AUTO_INCREMENT PRIMARY KEY,  -- Unique identifier for each product
  ProductName VARCHAR(50)                    -- Name of the product
);


-- Insert sample products into the Product table
INSERT INTO Product (ProductName)
VALUES
('Laptop'),
('Mouse'),
('Tablet'),
('Keyboard'),
('Phone');

-- Create the OrderProduct table to represent the many-to-many relationship between orders and products
CREATE TABLE OrderProduct (
  OrderID INT,                          -- Foreign key referencing ProductDetail_1NF
  ProductID INT,                        -- Foreign key referencing Product
  PRIMARY KEY (OrderID, ProductID),     -- Composite primary key
  FOREIGN KEY (OrderID) REFERENCES ProductDetail_1NF(OrderID),
  FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

-- Insert data into OrderProduct to represent each product per order
INSERT INTO OrderProduct (OrderID, ProductID) VALUES
(101, 1), -- John Doe, Laptop
(101, 2), -- John Doe, Mouse
(102, 3), -- Jane Smith, Tablet
(102, 4), -- Jane Smith, Keyboard
(102, 2), -- Jane Smith, Mouse
(103, 5); -- Emily Clark, Phone

-- Select and display the order details along with the product names
SELECT 
  od.OrderID,
  od.CustomerName,
  p.ProductName
FROM ProductDetail_1NF od
JOIN OrderProduct op ON od.OrderID = op.OrderID
JOIN Product p ON op.ProductID = p.ProductID;

--- Question 2

-- Drop tables if they exist
DROP TABLE IF EXISTS OrderProduct_2NF;
DROP TABLE IF EXISTS OrderDetail_2NF;

-- Table for order and customer info
CREATE TABLE OrderDetail_2NF (
  OrderID INT PRIMARY KEY,
  CustomerName VARCHAR(100)
);

INSERT INTO OrderDetail_2NF (OrderID, CustomerName) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Table for order-product-quantity info
CREATE TABLE OrderProduct_2NF (
  OrderID INT,
  Product VARCHAR(50),
  Quantity INT,
  PRIMARY KEY (OrderID, Product),
  FOREIGN KEY (OrderID) REFERENCES OrderDetail_2NF(OrderID)
);

INSERT INTO OrderProduct_2NF (OrderID, Product, Quantity) VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- To view the full order details:
SELECT o.OrderID, o.CustomerName, op.Product, op.Quantity
FROM OrderDetail_2NF o
JOIN OrderProduct_2NF op ON o.OrderID = op.OrderID;




