USE ExerciseDB;

DROP TABLE IF EXISTS Product;

CREATE TABLE Product (
    ProductID   INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(60) NOT NULL,
    Category    VARCHAR(30) NOT NULL DEFAULT 'General',
    Price       DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    StockQty    INT NOT NULL DEFAULT 0,
    IsActive    TINYINT(1) NOT NULL DEFAULT 1,
    CreatedAt   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- only name and price, the other columns take their default values
INSERT INTO Product (ProductName, Price)
VALUES ('Wireless Mouse', 25.50);

-- some optional columns are given here
INSERT INTO Product (ProductName, Category, Price, StockQty)
VALUES ('Mechanical Keyboard', 'Accessories', 79.99, 40);

-- name only, everything else stays default
INSERT INTO Product (ProductName)
VALUES ('USB-C Cable');

-- all columns, and this product is not active
INSERT INTO Product (ProductName, Category, Price, StockQty, IsActive)
VALUES ('27-inch Monitor', 'Display', 229.00, 12, 0);

SELECT * FROM Product;