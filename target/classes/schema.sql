-- Sales Order Management System Database Schema
-- MSSQL Server Specific Implementation

-- PORTABILITY BLOCKER: MSSQL-specific syntax and features

USE master;
GO

-- Create database
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'SalesOrderDB')
BEGIN
    CREATE DATABASE SalesOrderDB;
END
GO

USE SalesOrderDB;
GO

-- PORTABILITY BLOCKER: MSSQL-specific identity syntax
-- Customers Table
CREATE TABLE customers (
    customer_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    customer_code VARCHAR(20) NOT NULL UNIQUE,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(200),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(10),
    country VARCHAR(50),
    credit_limit DECIMAL(18,2),
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    created_date DATETIME2 DEFAULT GETDATE(), -- MSSQL-specific
    modified_date DATETIME2 DEFAULT GETDATE()
);

-- CLOUD BLOCKER: No partitioning strategy for large tables
-- Sales Orders Table
CREATE TABLE sales_orders (
    order_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    order_date DATETIME2 DEFAULT GETDATE(),
    order_status VARCHAR(20) DEFAULT 'PENDING',
    total_amount DECIMAL(18,2) NOT NULL,
    shipping_address VARCHAR(500),
    billing_address VARCHAR(500),
    payment_method VARCHAR(50),
    created_date DATETIME2 DEFAULT GETDATE(),
    modified_date DATETIME2 DEFAULT GETDATE(),
    created_by VARCHAR(50),
    modified_by VARCHAR(50),
    CONSTRAINT FK_orders_customers FOREIGN KEY (customer_id) 
        REFERENCES customers(customer_id)
);

-- Order Items Table
CREATE TABLE order_items (
    item_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    product_code VARCHAR(50),
    product_name VARCHAR(200),
    quantity INT NOT NULL,
    unit_price DECIMAL(18,2) NOT NULL,
    discount DECIMAL(18,2) DEFAULT 0.00,
    line_total DECIMAL(18,2) NOT NULL,
    tax_rate DECIMAL(5,2),
    CONSTRAINT FK_items_orders FOREIGN KEY (order_id) 
        REFERENCES sales_orders(order_id) ON DELETE CASCADE
);

-- Products Table
CREATE TABLE products (
    product_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    product_code VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    category VARCHAR(50),
    unit_price DECIMAL(18,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    is_active BIT DEFAULT 1, -- MSSQL-specific BIT type
    created_date DATETIME2 DEFAULT GETDATE(),
    modified_date DATETIME2 DEFAULT GETDATE()
);

-- SUSTAINABILITY ISSUE: No proper audit trail table
-- User audit stored in application logs instead

-- PORTABILITY BLOCKER: MSSQL-specific stored procedure syntax
GO
CREATE PROCEDURE sp_GetOrdersByCustomer
    @customer_id BIGINT
AS
BEGIN
    -- MSSQL-specific syntax
    SET NOCOUNT ON;
    
    SELECT o.*, c.company_name, c.contact_name
    FROM sales_orders o
    INNER JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.customer_id = @customer_id
    ORDER BY o.order_date DESC;
END
GO

-- PORTABILITY BLOCKER: MSSQL-specific function
CREATE FUNCTION dbo.fn_CalculateOrderTotal(@order_id BIGINT)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @total DECIMAL(18,2);
    
    SELECT @total = SUM(line_total)
    FROM order_items
    WHERE order_id = @order_id;
    
    RETURN ISNULL(@total, 0);
END
GO

-- PORTABILITY BLOCKER: MSSQL-specific trigger syntax
CREATE TRIGGER trg_UpdateOrderTotal
ON order_items
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    -- MSSQL-specific syntax
    SET NOCOUNT ON;
    
    -- Update order totals
    UPDATE sales_orders
    SET total_amount = (
        SELECT SUM(line_total)
        FROM order_items
        WHERE order_id = sales_orders.order_id
    ),
    modified_date = GETDATE()
    WHERE order_id IN (
        SELECT DISTINCT order_id FROM inserted
        UNION
        SELECT DISTINCT order_id FROM deleted
    );
END
GO

-- CLOUD BLOCKER: Non-optimal indexing strategy
-- Missing composite indexes for common queries
CREATE INDEX idx_orders_customer ON sales_orders(customer_id);
CREATE INDEX idx_orders_status ON sales_orders(order_status);
CREATE INDEX idx_orders_date ON sales_orders(order_date);

-- SUSTAINABILITY: Missing indexes on foreign keys
CREATE INDEX idx_items_order ON order_items(order_id);

-- PORTABILITY BLOCKER: MSSQL-specific view syntax
GO
CREATE VIEW vw_OrderSummary
AS
SELECT 
    o.order_id,
    o.order_number,
    o.order_date,
    c.company_name,
    c.contact_name,
    o.order_status,
    o.total_amount,
    COUNT(oi.item_id) as item_count,
    -- MSSQL-specific CONVERT function
    CONVERT(VARCHAR, o.order_date, 101) as formatted_date
FROM sales_orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_number, o.order_date, 
         c.company_name, c.contact_name, o.order_status, o.total_amount;
GO

-- Sample Data Insertion
INSERT INTO customers (customer_code, company_name, contact_name, email, phone, city, state, country)
VALUES 
    ('CUST001', 'Acme Corporation', 'John Smith', 'john@acme.com', '555-0101', 'New York', 'NY', 'USA'),
    ('CUST002', 'Tech Solutions Inc', 'Jane Doe', 'jane@techsol.com', '555-0102', 'San Francisco', 'CA', 'USA'),
    ('CUST003', 'Global Traders LLC', 'Bob Johnson', 'bob@globaltraders.com', '555-0103', 'Chicago', 'IL', 'USA');

INSERT INTO products (product_code, product_name, description, category, unit_price, stock_quantity)
VALUES 
    ('PROD001', 'Laptop Computer', 'High-performance business laptop', 'Electronics', 1299.99, 50),
    ('PROD002', 'Office Chair', 'Ergonomic office chair', 'Furniture', 299.99, 100),
    ('PROD003', 'Monitor 27"', '4K Ultra HD Monitor', 'Electronics', 449.99, 75),
    ('PROD004', 'Wireless Mouse', 'Ergonomic wireless mouse', 'Accessories', 29.99, 200),
    ('PROD005', 'Keyboard', 'Mechanical keyboard', 'Accessories', 79.99, 150);

-- SECURITY ISSUE: Sample admin user with weak password stored in plaintext
CREATE TABLE users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL, -- SECURITY: No hashing!
    role VARCHAR(20),
    is_active BIT DEFAULT 1
);

-- SECURITY: Plaintext passwords!
INSERT INTO users (username, password, role)
VALUES 
    ('admin', 'admin123', 'ADMIN'),
    ('manager', 'manager123', 'MANAGER'),
    ('sales', 'sales123', 'SALES');

GO
