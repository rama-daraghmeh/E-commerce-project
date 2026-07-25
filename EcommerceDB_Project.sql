CREATE DATABASE EcommerceDB;
USE EcommerceDB;
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(100) NOT NULL UNIQUE,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL,
    Phone NVARCHAR(20) NULL,

    IsDeleted BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL
);

CREATE TABLE Addresses (
    AddressID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    Street NVARCHAR(150) NOT NULL,
    City NVARCHAR(100) NOT NULL,
    Country NVARCHAR(100) NOT NULL,

    IsDeleted BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Addresses_Users
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE,
    Description NVARCHAR(255) NULL,

    IsDeleted BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL
);

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryID INT NOT NULL,
    Name NVARCHAR(150) NOT NULL,
    Description NVARCHAR(500) NULL,
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT NOT NULL,

    IsDeleted BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Products_Categories
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),

    CONSTRAINT CHK_Products_Price
    CHECK (Price >= 0),

    CONSTRAINT CHK_Products_Stock
    CHECK (StockQuantity >= 0)
);
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    Status NVARCHAR(50) NOT NULL,

    IsDeleted BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Orders_Users
    FOREIGN KEY (UserID) REFERENCES Users(UserID),

    CONSTRAINT CHK_Orders_TotalAmount
    CHECK (TotalAmount >= 0)
);

CREATE TABLE OrderItems (
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,

    IsDeleted BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_OrderItems_Orders
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),

    CONSTRAINT FK_OrderItems_Products
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),

    CONSTRAINT CHK_OrderItems_Quantity
    CHECK (Quantity > 0),

    CONSTRAINT CHK_OrderItems_UnitPrice
    CHECK (UnitPrice >= 0)
);
CREATE TABLE Payments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL UNIQUE,
    Amount DECIMAL(10,2) NOT NULL,
    Method NVARCHAR(50) NOT NULL,
    PaymentStatus NVARCHAR(50) NOT NULL,

    IsDeleted BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Payments_Orders
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),

    CONSTRAINT CHK_Payments_Amount
    CHECK (Amount >= 0)
);

CREATE TABLE Reviews (
    ReviewID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    ProductID INT NOT NULL,
    Rating INT NOT NULL,
    Comment NVARCHAR(500) NULL,

    IsDeleted BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Reviews_Users
    FOREIGN KEY (UserID) REFERENCES Users(UserID),

    CONSTRAINT FK_Reviews_Products
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),

    CONSTRAINT CHK_Reviews_Rating
    CHECK (Rating BETWEEN 1 AND 5)
);
CREATE TABLE Wishlists (
    WishlistID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL UNIQUE,

    IsDeleted BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_Wishlists_Users
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
CREATE TABLE WishlistItems (
    WishlistItemID INT IDENTITY(1,1) PRIMARY KEY,
    WishlistID INT NOT NULL,
    ProductID INT NOT NULL,

    IsDeleted BIT DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME NULL,

    CONSTRAINT FK_WishlistItems_Wishlists
    FOREIGN KEY (WishlistID) REFERENCES Wishlists(WishlistID),

    CONSTRAINT FK_WishlistItems_Products
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),

    CONSTRAINT UQ_WishlistItems
    UNIQUE (WishlistID, ProductID)
);
INSERT INTO Users (Username, Email, PasswordHash, Phone)
VALUES
('rama1', 'rama1@example.com', 'hash123', '0791111111'),
('sara2', 'sara2@example.com', 'hash456', '0792222222'),
('ahmad3', 'ahmad3@example.com', 'hash789', '0793333333');

INSERT INTO Categories (Name, Description)
VALUES
('Electronics', 'Electronic devices and accessories'),
('Clothes', 'Fashion and clothing products'),
('Books', 'Books and educational materials');


INSERT INTO Addresses (UserID, Street, City, Country)
VALUES
(1, 'University Street', 'Amman', 'Jordan'),
(1, 'Gardens Street', 'Amman', 'Jordan'),
(2, 'Main Street', 'Zarqa', 'Jordan');
SELECT * FROM Users;
SELECT * FROM Categories;
SELECT * FROM Addresses;



INSERT INTO Products
(CategoryID, Name, Description, Price, StockQuantity)
VALUES
(1, 'Wireless Mouse', 'Bluetooth wireless mouse', 15.99, 25),
(1, 'Keyboard', 'Mechanical keyboard', 45.00, 15),
(2, 'T-Shirt', 'Cotton T-Shirt', 12.50, 40),
(2, 'Jacket', 'Winter jacket', 60.00, 10),
(3, 'SQL Basics', 'Beginner SQL book', 20.00, 30),
(3, 'JavaScript Guide', 'JavaScript programming book', 25.00, 20);




INSERT INTO Orders
(UserID, TotalAmount, Status)
VALUES
(1, 60.99, 'Completed'),
(2, 72.50, 'Processing'),
(1, 25.00, 'Completed');
INSERT INTO OrderItems
(OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 1, 15.99),
(1, 2, 1, 45.00),

(2, 3, 1, 12.50),
(2, 4, 1, 60.00),

(3, 6, 1, 25.00);
INSERT INTO Payments
(OrderID, Amount, Method, PaymentStatus)
VALUES
(1, 60.99, 'Visa', 'Paid'),
(2, 72.50, 'Cash', 'Pending'),
(3, 25.00, 'MasterCard', 'Paid');
SELECT DB_NAME();
USE EcommerceDB;
INSERT INTO Reviews
(UserID, ProductID, Rating, Comment)
VALUES
(1, 1, 5, 'Very good mouse'),
(2, 1, 4, 'Good quality'),
(1, 2, 5, 'Excellent keyboard'),
(3, 3, 3, 'Average product'),
(2, 5, 4, 'Useful book');
INSERT INTO Wishlists
(UserID)
VALUES
(1),
(2),
(3);
INSERT INTO WishlistItems
(WishlistID, ProductID)
VALUES
(1, 4),
(1, 5),
(2, 1),
(2, 6),
(3, 2);
UPDATE Products
SET Price = 18.99,
    UpdatedAt = GETDATE()
WHERE ProductID = 1;
SELECT * 
FROM Products
WHERE ProductID = 1;


UPDATE Products
SET IsDeleted = 1,
    UpdatedAt = GETDATE()
WHERE ProductID = 3;



SELECT
    Orders.OrderID,
    Orders.TotalAmount,
    Orders.Status,
    Orders.CreatedAt,
    Users.UserID,
    Users.Username,
    Users.Email,
    Users.Phone
FROM Orders
INNER JOIN Users
    ON Orders.UserID = Users.UserID
WHERE Orders.IsDeleted = 0
ORDER BY Orders.CreatedAt DESC;



SELECT
    ProductID,
    Name,
    Price,
    StockQuantity
FROM Products
WHERE IsDeleted = 0
ORDER BY Price ASC;






SELECT
    Products.ProductID,
    Products.Name,
    AVG(CAST(Reviews.Rating AS DECIMAL(10,2))) AS AverageRating
FROM Products
LEFT JOIN Reviews
    ON Products.ProductID = Reviews.ProductID
    AND Reviews.IsDeleted = 0
WHERE Products.IsDeleted = 0
GROUP BY
    Products.ProductID,
    Products.Name;


    SELECT
    Products.ProductID,
    Products.Name,
    Products.Price
FROM Users
INNER JOIN Wishlists
    ON Users.UserID = Wishlists.UserID
INNER JOIN WishlistItems
    ON Wishlists.WishlistID = WishlistItems.WishlistID
INNER JOIN Products
    ON WishlistItems.ProductID = Products.ProductID
WHERE Users.UserID = 1
    AND Users.IsDeleted = 0
    AND Wishlists.IsDeleted = 0
    AND WishlistItems.IsDeleted = 0
    AND Products.IsDeleted = 0;

    SELECT
    Users.UserID,
    Users.Username,
    COUNT(Orders.OrderID) AS TotalOrders,
    SUM(Orders.TotalAmount) AS TotalSales
FROM Users
INNER JOIN Orders
    ON Users.UserID = Orders.UserID
WHERE Users.IsDeleted = 0
    AND Orders.IsDeleted = 0
    AND Orders.Status = 'Completed'
GROUP BY
    Users.UserID,
    Users.Username
ORDER BY TotalSales DESC;




SELECT
    ProductID,
    Name,
    Price,
    StockQuantity
FROM Products
WHERE Price BETWEEN 15 AND 50
    AND IsDeleted = 0
ORDER BY Price ASC;






SELECT TOP 5
    OrderID,
    UserID,
    TotalAmount,
    Status,
    CreatedAt
FROM Orders
WHERE IsDeleted = 0
ORDER BY CreatedAt DESC;







SELECT TOP 5
    OrderID,
    UserID,
    TotalAmount,
    Status,
    CreatedAt
FROM Orders
WHERE IsDeleted = 0
ORDER BY CreatedAt DESC;



SELECT
    ProductID,
    Name,
    Price
FROM Products
WHERE IsDeleted = 0
ORDER BY ProductID
OFFSET 0 ROWS
FETCH NEXT 3 ROWS ONLY;