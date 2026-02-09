-- =============================================
-- Sales Order Management System - Complete Database Schema
-- Microsoft SQL Server Implementation
-- =============================================
-- PORTABILITY BLOCKER: MSSQL-specific syntax throughout
-- =============================================

USE master;
GO

-- Drop database if exists (for clean install)
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'SalesOrderDB')
BEGIN
    ALTER DATABASE SalesOrderDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SalesOrderDB;
END
GO

-- Create database
CREATE DATABASE SalesOrderDB;
GO

USE SalesOrderDB;
GO

-- =============================================
-- TABLE DEFINITIONS
-- =============================================

-- Customers Table
-- PORTABILITY BLOCKER: IDENTITY syntax, DATETIME2, BIT types
CREATE TABLE customers (
    customer_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    customer_code VARCHAR(20) NOT NULL UNIQUE,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20),
    fax VARCHAR(20),
    address VARCHAR(200),
    address2 VARCHAR(200),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(10),
    country VARCHAR(50),
    region VARCHAR(50),
    credit_limit DECIMAL(18,2),
    current_balance DECIMAL(18,2) DEFAULT 0.00,
    account_status VARCHAR(20) DEFAULT 'ACTIVE',
    payment_terms VARCHAR(50),
    tax_id VARCHAR(50),
    website VARCHAR(200),
    notes TEXT,
    created_date DATETIME2 DEFAULT GETDATE(),
    modified_date DATETIME2 DEFAULT GETDATE(),
    created_by VARCHAR(50) DEFAULT 'SYSTEM',
    modified_by VARCHAR(50) DEFAULT 'SYSTEM'
);
GO

-- Products Table
CREATE TABLE products (
    product_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    product_code VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    category VARCHAR(50),
    subcategory VARCHAR(50),
    brand VARCHAR(100),
    manufacturer VARCHAR(100),
    unit_price DECIMAL(18,2) NOT NULL,
    cost_price DECIMAL(18,2),
    list_price DECIMAL(18,2),
    stock_quantity INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    reorder_quantity INT DEFAULT 50,
    unit_of_measure VARCHAR(20),
    weight DECIMAL(10,2),
    dimensions VARCHAR(50),
    is_active BIT DEFAULT 1,
    is_featured BIT DEFAULT 0,
    is_discounted BIT DEFAULT 0,
    discount_percentage DECIMAL(5,2),
    created_date DATETIME2 DEFAULT GETDATE(),
    modified_date DATETIME2 DEFAULT GETDATE()
);
GO

-- Sales Orders Table
-- CLOUD BLOCKER: No partitioning strategy
CREATE TABLE sales_orders (
    order_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    order_date DATETIME2 DEFAULT GETDATE(),
    required_date DATETIME2,
    shipped_date DATETIME2,
    order_status VARCHAR(20) DEFAULT 'PENDING',
    order_priority VARCHAR(20) DEFAULT 'NORMAL',
    subtotal_amount DECIMAL(18,2) DEFAULT 0.00,
    tax_amount DECIMAL(18,2) DEFAULT 0.00,
    shipping_cost DECIMAL(18,2) DEFAULT 0.00,
    discount_amount DECIMAL(18,2) DEFAULT 0.00,
    total_amount DECIMAL(18,2) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'PENDING',
    payment_method VARCHAR(50),
    payment_reference VARCHAR(100),
    shipping_method VARCHAR(50),
    shipping_address VARCHAR(500),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(50),
    shipping_zip VARCHAR(10),
    shipping_country VARCHAR(50),
    billing_address VARCHAR(500),
    billing_city VARCHAR(100),
    billing_state VARCHAR(50),
    billing_zip VARCHAR(10),
    billing_country VARCHAR(50),
    tracking_number VARCHAR(100),
    notes TEXT,
    internal_notes TEXT,
    created_date DATETIME2 DEFAULT GETDATE(),
    modified_date DATETIME2 DEFAULT GETDATE(),
    created_by VARCHAR(50) DEFAULT 'SYSTEM',
    modified_by VARCHAR(50) DEFAULT 'SYSTEM',
    CONSTRAINT FK_orders_customers FOREIGN KEY (customer_id) 
        REFERENCES customers(customer_id)
);
GO

-- Order Items Table
CREATE TABLE order_items (
    item_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    product_code VARCHAR(50),
    product_name VARCHAR(200),
    quantity INT NOT NULL,
    unit_price DECIMAL(18,2) NOT NULL,
    discount_percentage DECIMAL(5,2) DEFAULT 0.00,
    discount_amount DECIMAL(18,2) DEFAULT 0.00,
    tax_rate DECIMAL(5,2) DEFAULT 0.00,
    tax_amount DECIMAL(18,2) DEFAULT 0.00,
    line_total DECIMAL(18,2) NOT NULL,
    notes TEXT,
    CONSTRAINT FK_items_orders FOREIGN KEY (order_id) 
        REFERENCES sales_orders(order_id) ON DELETE CASCADE,
    CONSTRAINT FK_items_products FOREIGN KEY (product_id) 
        REFERENCES products(product_id)
);
GO

-- Suppliers Table
CREATE TABLE suppliers (
    supplier_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    supplier_code VARCHAR(20) NOT NULL UNIQUE,
    company_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(200),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(10),
    country VARCHAR(50),
    payment_terms VARCHAR(50),
    is_active BIT DEFAULT 1,
    created_date DATETIME2 DEFAULT GETDATE()
);
GO

-- Product Suppliers (Many-to-Many)
CREATE TABLE product_suppliers (
    product_supplier_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    product_id BIGINT NOT NULL,
    supplier_id BIGINT NOT NULL,
    supplier_product_code VARCHAR(50),
    unit_cost DECIMAL(18,2),
    lead_time_days INT,
    minimum_order_quantity INT,
    is_preferred BIT DEFAULT 0,
    CONSTRAINT FK_prodsup_products FOREIGN KEY (product_id) 
        REFERENCES products(product_id),
    CONSTRAINT FK_prodsup_suppliers FOREIGN KEY (supplier_id) 
        REFERENCES suppliers(supplier_id)
);
GO

-- Inventory Transactions Table
CREATE TABLE inventory_transactions (
    transaction_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    product_id BIGINT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL, -- IN, OUT, ADJUSTMENT
    quantity INT NOT NULL,
    transaction_date DATETIME2 DEFAULT GETDATE(),
    reference_number VARCHAR(50),
    reference_type VARCHAR(50), -- PURCHASE, SALE, ADJUSTMENT, RETURN
    notes TEXT,
    created_by VARCHAR(50),
    CONSTRAINT FK_invtrans_products FOREIGN KEY (product_id) 
        REFERENCES products(product_id)
);
GO

-- SECURITY ISSUE: Users table with plaintext passwords
CREATE TABLE users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL, -- SECURITY: No hashing!
    full_name VARCHAR(100),
    email VARCHAR(100),
    role VARCHAR(20),
    department VARCHAR(50),
    is_active BIT DEFAULT 1,
    last_login DATETIME2,
    failed_login_attempts INT DEFAULT 0,
    created_date DATETIME2 DEFAULT GETDATE(),
    modified_date DATETIME2 DEFAULT GETDATE()
);
GO

-- Audit Log Table (minimal - SUSTAINABILITY ISSUE)
CREATE TABLE audit_log (
    log_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    table_name VARCHAR(50),
    record_id BIGINT,
    action VARCHAR(20), -- INSERT, UPDATE, DELETE
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(50),
    changed_date DATETIME2 DEFAULT GETDATE()
);
GO

-- =============================================
-- INDEXES
-- =============================================
-- CLOUD BLOCKER: Non-optimal indexing strategy

-- Customer indexes
CREATE INDEX idx_customers_status ON customers(account_status);
CREATE INDEX idx_customers_city ON customers(city);
CREATE INDEX idx_customers_country ON customers(country);

-- Product indexes
CREATE INDEX idx_products_category ON products(category);
CREATE INDEX idx_products_active ON products(is_active);
CREATE INDEX idx_products_price ON products(unit_price);

-- Order indexes
CREATE INDEX idx_orders_customer ON sales_orders(customer_id);
CREATE INDEX idx_orders_status ON sales_orders(order_status);
CREATE INDEX idx_orders_date ON sales_orders(order_date);
CREATE INDEX idx_orders_payment_status ON sales_orders(payment_status);

-- Order items indexes
CREATE INDEX idx_items_order ON order_items(order_id);
CREATE INDEX idx_items_product ON order_items(product_id);

-- Inventory indexes
CREATE INDEX idx_invtrans_product ON inventory_transactions(product_id);
CREATE INDEX idx_invtrans_date ON inventory_transactions(transaction_date);
GO

-- =============================================
-- STORED PROCEDURES
-- =============================================
-- PORTABILITY BLOCKER: MSSQL-specific syntax

-- Get orders by customer
CREATE PROCEDURE sp_GetOrdersByCustomer
    @customer_id BIGINT,
    @status VARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        o.*,
        c.company_name,
        c.contact_name,
        c.email,
        c.phone,
        (SELECT COUNT(*) FROM order_items WHERE order_id = o.order_id) as item_count
    FROM sales_orders o
    INNER JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.customer_id = @customer_id
        AND (@status IS NULL OR o.order_status = @status)
    ORDER BY o.order_date DESC;
END
GO

-- Get customer order summary
CREATE PROCEDURE sp_GetCustomerOrderSummary
    @customer_id BIGINT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        COUNT(*) as total_orders,
        SUM(total_amount) as total_spent,
        AVG(total_amount) as average_order_value,
        MAX(order_date) as last_order_date,
        SUM(CASE WHEN order_status = 'COMPLETED' THEN 1 ELSE 0 END) as completed_orders,
        SUM(CASE WHEN order_status = 'PENDING' THEN 1 ELSE 0 END) as pending_orders
    FROM sales_orders
    WHERE customer_id = @customer_id;
END
GO

-- Get low stock products
CREATE PROCEDURE sp_GetLowStockProducts
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        product_id,
        product_code,
        product_name,
        category,
        stock_quantity,
        reorder_level,
        reorder_quantity,
        (reorder_level - stock_quantity) as shortage
    FROM products
    WHERE stock_quantity <= reorder_level
        AND is_active = 1
    ORDER BY (reorder_level - stock_quantity) DESC;
END
GO

-- Get sales by date range
CREATE PROCEDURE sp_GetSalesByDateRange
    @start_date DATETIME2,
    @end_date DATETIME2
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        CAST(order_date AS DATE) as sale_date,
        COUNT(*) as order_count,
        SUM(total_amount) as total_sales,
        AVG(total_amount) as average_order_value,
        SUM(subtotal_amount) as subtotal,
        SUM(tax_amount) as tax,
        SUM(shipping_cost) as shipping
    FROM sales_orders
    WHERE order_date >= @start_date 
        AND order_date <= @end_date
        AND order_status NOT IN ('CANCELLED', 'VOID')
    GROUP BY CAST(order_date AS DATE)
    ORDER BY sale_date;
END
GO

-- =============================================
-- FUNCTIONS
-- =============================================
-- PORTABILITY BLOCKER: MSSQL-specific functions

-- Calculate order total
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

-- Get customer credit available
CREATE FUNCTION dbo.fn_GetCustomerCreditAvailable(@customer_id BIGINT)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @credit_limit DECIMAL(18,2);
    DECLARE @current_balance DECIMAL(18,2);
    
    SELECT 
        @credit_limit = credit_limit,
        @current_balance = current_balance
    FROM customers
    WHERE customer_id = @customer_id;
    
    RETURN ISNULL(@credit_limit, 0) - ISNULL(@current_balance, 0);
END
GO

-- Get product stock value
CREATE FUNCTION dbo.fn_GetProductStockValue(@product_id BIGINT)
RETURNS DECIMAL(18,2)
AS
BEGIN
    DECLARE @quantity INT;
    DECLARE @cost DECIMAL(18,2);
    
    SELECT 
        @quantity = stock_quantity,
        @cost = ISNULL(cost_price, unit_price)
    FROM products
    WHERE product_id = @product_id;
    
    RETURN ISNULL(@quantity, 0) * ISNULL(@cost, 0);
END
GO

-- =============================================
-- TRIGGERS
-- =============================================
-- PORTABILITY BLOCKER: MSSQL-specific trigger syntax

-- Update order totals when items change
CREATE TRIGGER trg_UpdateOrderTotal
ON order_items
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Update order totals
    UPDATE sales_orders
    SET 
        subtotal_amount = (
            SELECT ISNULL(SUM(line_total), 0)
            FROM order_items
            WHERE order_id = sales_orders.order_id
        ),
        total_amount = (
            SELECT ISNULL(SUM(line_total), 0)
            FROM order_items
            WHERE order_id = sales_orders.order_id
        ) + ISNULL(shipping_cost, 0) - ISNULL(discount_amount, 0),
        modified_date = GETDATE()
    WHERE order_id IN (
        SELECT DISTINCT order_id FROM inserted
        UNION
        SELECT DISTINCT order_id FROM deleted
    );
END
GO

-- Update inventory when order is shipped
CREATE TRIGGER trg_UpdateInventoryOnShipment
ON sales_orders
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    
    -- When order status changes to SHIPPED, reduce inventory
    IF UPDATE(order_status)
    BEGIN
        INSERT INTO inventory_transactions (product_id, transaction_type, quantity, reference_number, reference_type, notes)
        SELECT 
            oi.product_id,
            'OUT',
            -oi.quantity,
            i.order_number,
            'SALE',
            'Inventory reduced due to order shipment'
        FROM inserted i
        INNER JOIN deleted d ON i.order_id = d.order_id
        INNER JOIN order_items oi ON i.order_id = oi.order_id
        WHERE i.order_status = 'SHIPPED' 
            AND d.order_status != 'SHIPPED';
        
        -- Update product stock quantity
        UPDATE p
        SET stock_quantity = stock_quantity - oi.quantity
        FROM products p
        INNER JOIN order_items oi ON p.product_id = oi.product_id
        INNER JOIN inserted i ON oi.order_id = i.order_id
        INNER JOIN deleted d ON i.order_id = d.order_id
        WHERE i.order_status = 'SHIPPED' 
            AND d.order_status != 'SHIPPED';
    END
END
GO

-- =============================================
-- VIEWS
-- =============================================
-- PORTABILITY BLOCKER: MSSQL-specific view syntax

-- Order Summary View
CREATE VIEW vw_OrderSummary
AS
SELECT 
    o.order_id,
    o.order_number,
    o.order_date,
    o.order_status,
    o.payment_status,
    c.customer_id,
    c.customer_code,
    c.company_name,
    c.contact_name,
    c.email,
    c.phone,
    o.total_amount,
    o.payment_method,
    COUNT(oi.item_id) as item_count,
    SUM(oi.quantity) as total_quantity,
    CONVERT(VARCHAR, o.order_date, 101) as formatted_date,
    DATEDIFF(day, o.order_date, GETDATE()) as days_old
FROM sales_orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY 
    o.order_id, o.order_number, o.order_date, o.order_status, o.payment_status,
    c.customer_id, c.customer_code, c.company_name, c.contact_name, 
    c.email, c.phone, o.total_amount, o.payment_method;
GO

-- Product Inventory View
CREATE VIEW vw_ProductInventory
AS
SELECT 
    p.product_id,
    p.product_code,
    p.product_name,
    p.category,
    p.subcategory,
    p.unit_price,
    p.cost_price,
    p.stock_quantity,
    p.reorder_level,
    p.is_active,
    CASE 
        WHEN p.stock_quantity <= p.reorder_level THEN 'LOW STOCK'
        WHEN p.stock_quantity = 0 THEN 'OUT OF STOCK'
        ELSE 'IN STOCK'
    END as stock_status,
    (p.stock_quantity * ISNULL(p.cost_price, p.unit_price)) as inventory_value
FROM products p;
GO

-- Customer Performance View
CREATE VIEW vw_CustomerPerformance
AS
SELECT 
    c.customer_id,
    c.customer_code,
    c.company_name,
    c.contact_name,
    c.account_status,
    COUNT(DISTINCT o.order_id) as total_orders,
    SUM(o.total_amount) as total_revenue,
    AVG(o.total_amount) as average_order_value,
    MAX(o.order_date) as last_order_date,
    DATEDIFF(day, MAX(o.order_date), GETDATE()) as days_since_last_order
FROM customers c
LEFT JOIN sales_orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id, c.customer_code, c.company_name, 
    c.contact_name, c.account_status;
GO

PRINT 'Database schema created successfully!';
PRINT 'Ready for sample data insertion...';
GO
