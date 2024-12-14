-- Create ENUM types
CREATE TYPE order_status AS ENUM ('open', 'closed');
CREATE TYPE transaction_type AS ENUM ('add', 'sub', 'info changed');

-- Create Inventory table
CREATE TABLE Inventory (
    IngredientID VARCHAR(50) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Quantity INT NOT NULL,
    Unit VARCHAR(10) NOT NULL,
    Content JSONB NOT NULL
);

-- Create Menu_items table
CREATE TABLE Menu_items (
    ID VARCHAR(50) PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Description TEXT NOT NULL,
    Price FLOAT NOT NULL,
    Content JSONB NOT NULL
);

-- Create Orders table
CREATE TABLE Orders (
    OrderID VARCHAR(50) PRIMARY KEY,
    CustomerName VARCHAR(50) NOT NULL,
    Status order_status,  -- Use ENUM type
    CreatedAt TIMESTAMP NOT NULL,  -- Use TIMESTAMP instead of DATETIME
    Content JSONB NOT NULL
);

-- Create Inventory_transactions table
CREATE TABLE Inventory_transactions (
    TransactionID SERIAL PRIMARY KEY,  -- Use SERIAL for auto-incrementing
    IngredientID VARCHAR(50) NOT NULL,
    Date TIMESTAMP NOT NULL,  -- Use TIMESTAMP instead of DATETIME
    QuantityChanged INT NOT NULL,
    Type transaction_type,  -- Use ENUM type
    Content JSONB NOT NULL,
    CHECK (
        (Type = 'add' AND QuantityChanged > 0) OR
        (Type = 'sub' AND QuantityChanged < 0) OR
        (Type = 'info changed' AND QuantityChanged = 0)
    ),
    FOREIGN KEY (IngredientID) REFERENCES Inventory (IngredientID)
);

-- Create Menu_item_ingredients table
CREATE TABLE Menu_item_ingredients (
    ItemID VARCHAR(50) NOT NULL,
    IngredientID VARCHAR(50) NOT NULL,
    Quantity INT NOT NULL,
    Content JSONB NOT NULL,
    FOREIGN KEY (IngredientID) REFERENCES Inventory (IngredientID),
    FOREIGN KEY (ItemID) REFERENCES Menu_items (ID)
);

-- Create Price_history table
CREATE TABLE Price_history (
    MenuID VARCHAR(50) NOT NULL,
    Price FLOAT NOT NULL,
    ChangedAt TIMESTAMP NOT NULL,  -- Use TIMESTAMP instead of DATETIME
    Content JSONB NOT NULL,
    FOREIGN KEY (MenuID) REFERENCES Menu_items (ID)
);

-- Create Order_items table
CREATE TABLE Order_items (
    MenuID VARCHAR(50) NOT NULL,
    OrderID VARCHAR(50) NOT NULL,
    Quantity INT NOT NULL,
    Content JSONB NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders (OrderID),
    FOREIGN KEY (MenuID) REFERENCES Menu_items (ID)
);

-- Create Order_status_history table
CREATE TABLE Order_status_history (
    OrderID VARCHAR(50) NOT NULL,
    CreatedAt TIMESTAMP NOT NULL,  -- Use TIMESTAMP instead of DATETIME
    Changed BOOLEAN DEFAULT FALSE,  -- Default 'false' for BOOLEAN
    ClosedAt TIMESTAMP,  -- Use TIMESTAMP instead of DATETIME
    Content JSONB NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders (OrderID)
);
