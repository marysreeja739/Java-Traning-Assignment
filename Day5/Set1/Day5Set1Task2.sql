
CREATE DATABASE RetailInventory;
USE RetailInventory;

CREATE TABLE Supplier (
    SupplierID VARCHAR(10) PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL UNIQUE,
    SupplierPhone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Warehouse (
    WarehouseID INT PRIMARY KEY AUTO_INCREMENT,
    Warehouse VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Product (
    SKU VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    SupplierID VARCHAR(10) NOT NULL,
    ReorderLevel INT NOT NULL DEFAULT 0,
    FOREIGN KEY (SupplierID)
    REFERENCES Supplier(SupplierID)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
    CHECK (ReorderLevel >= 0)
);

CREATE TABLE Inventory_Stock (
    SKU VARCHAR(10),
    WarehouseID INT,
    Quantity INT NOT NULL DEFAULT 0,
    PRIMARY KEY (SKU, WarehouseID),
    FOREIGN KEY (SKU)
    REFERENCES Product(SKU)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
    FOREIGN KEY (WarehouseID)
    REFERENCES Warehouse(WarehouseID)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
    CHECK (Quantity >= 0)
);
