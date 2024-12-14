CREATE TABLE Inventory(
    IngredientID VARCHAR(50) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Quantity INT NOT NULL,
    Unit VARCHAR(10) NOT NULL,
    Content JSONB NOT NULL
);

CREATE TABLE Menu_items(
    ID VARCHAR(50) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Description TEXT NOT NULL,
    Price FLOAT NOT NULL,
    Content JSONB NOT NULL
);

CREATE TABLE Orders(
    OrderID VARCHAR(50) PRIMARY KEY,
    CustomerName VARCHAR(50) NOT NULL,
    Status ENUM('open', 'closed'),
    CreatedAt DATETIME NOT NULL,
    Content JSONB NOT NULL
);

CREATE TABLE Inventory_transactions(
    TransactionID INTEGER PRIMARY KEY AUTOINCREMENT,
    IngredientID VARCHAR(50) NOT NULL,
    Date DATETIME NOT NULL,
    QuantityChanged INT NOT NULL,
    Type ENUM('add', 'sub', 'info changed'),
    Content JSONB NOT NULL,
    CHECK Type = (
        CASE Type
            WHEN QuantityChanged > 0 THEN 'add' ,
            WHEN QuantityChanged < 0 THEN 'sub',
            ELSE 'info changed'
        END
    ),
    FOREIGN KEY (IngredientID) REFERENCES Inventory (IngredientID)
);

CREATE TABLE Menu_item_ingredients(
    ItemID VARCHAR(50) NOT NULL,
    IngredientID VARCHAR(50) NOT NULL,
    Quantity INT NOT NULL,
    Content JSONB NOT NULL,
    FOREIGN KEY (IngredientID) REFERENCES Inventory (IngredientID),
    FOREIGN KEY (ItemID) REFERENCES Menu_items (ID)
);

CREATE TABLE Price_history(
    MenuID VARCHAR(50) NOT NULL,
    Price FLOAT NOT NULL,
    ChangedAt DATETIME NOT NULL,
    Content JSONB NOT NULL,
    FOREIGN KEY (MenuID) REFERENCES Menu_items (ID)
);

CREATE TABLE Order_items(
    MenuID VARCHAR(50) NOT NULL,
    OrderID VARCHAR(50) NOT NULL,
    Quantity INT NOT NULL,
    Content JSONB NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders (OrderID),
    FOREIGN KEY (MenuID) REFERENCES Menu_items (ID)
);

CREATE TABLE Order_status_history(
    OrderID VARCHAR(50) NOT NULL,
    CreatedAt DATETIME NOT NULL,
    Changed BOOLEAN DEFAULT('false'),
    ClosedAt DATETIME NOT NULL,
    Content JSONB NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders (OrderID)
);