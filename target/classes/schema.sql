-- Sales Order Management System Database Schema
-- PostgreSQL Implementation

-- Create database (run separately as postgres superuser)
-- CREATE DATABASE salesorderdb;

-- Connect to database
-- \c salesorderdb;

-- Customers Table
CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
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
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- CLOUD BLOCKER: No partitioning strategy for large tables
-- Sales Orders Table
CREATE TABLE sales_orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(20) DEFAULT 'PENDING',
    total_amount DECIMAL(18,2) NOT NULL,
    shipping_address VARCHAR(500),
    billing_address VARCHAR(500),
    payment_method VARCHAR(50),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(50),
    modified_by VARCHAR(50),
    CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- Order Items Table
CREATE TABLE order_items (
    item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    product_code VARCHAR(50),
    product_name VARCHAR(200),
    quantity INT NOT NULL,
    unit_price DECIMAL(18,2) NOT NULL,
    discount DECIMAL(18,2) DEFAULT 0.00,
    line_total DECIMAL(18,2) NOT NULL,
    tax_rate DECIMAL(5,2),
    CONSTRAINT fk_items_orders FOREIGN KEY (order_id)
        REFERENCES sales_orders(order_id) ON DELETE CASCADE
);

-- Products Table
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_code VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    category VARCHAR(50),
    unit_price DECIMAL(18,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    is_active BOOLEAN DEFAULT true,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- SUSTAINABILITY ISSUE: No proper audit trail table
-- User audit stored in application logs instead

-- PostgreSQL stored function to get orders by customer
CREATE OR REPLACE FUNCTION sp_get_orders_by_customer(p_customer_id BIGINT)
RETURNS TABLE (
    order_id BIGINT,
    order_number VARCHAR(50),
    customer_id BIGINT,
    order_date TIMESTAMP,
    order_status VARCHAR(20),
    total_amount DECIMAL(18,2),
    shipping_address VARCHAR(500),
    billing_address VARCHAR(500),
    payment_method VARCHAR(50),
    created_date TIMESTAMP,
    modified_date TIMESTAMP,
    created_by VARCHAR(50),
    modified_by VARCHAR(50),
    company_name VARCHAR(200),
    contact_name VARCHAR(100)
) AS $$
BEGIN
    RETURN QUERY
    SELECT o.order_id, o.order_number, o.customer_id, o.order_date,
           o.order_status, o.total_amount, o.shipping_address,
           o.billing_address, o.payment_method, o.created_date,
           o.modified_date, o.created_by, o.modified_by,
           c.company_name, c.contact_name
    FROM sales_orders o
    INNER JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.customer_id = p_customer_id
    ORDER BY o.order_date DESC;
END;
$$ LANGUAGE plpgsql;

-- PostgreSQL function to calculate order total
CREATE OR REPLACE FUNCTION fn_calculate_order_total(p_order_id BIGINT)
RETURNS DECIMAL(18,2) AS $$
DECLARE
    v_total DECIMAL(18,2);
BEGIN
    SELECT COALESCE(SUM(line_total), 0)
    INTO v_total
    FROM order_items
    WHERE order_id = p_order_id;

    RETURN v_total;
END;
$$ LANGUAGE plpgsql;

-- PostgreSQL trigger function to update order total
CREATE OR REPLACE FUNCTION trg_update_order_total()
RETURNS TRIGGER AS $$
BEGIN
    -- Update order totals for affected orders
    IF (TG_OP = 'DELETE') THEN
        UPDATE sales_orders
        SET total_amount = (
            SELECT COALESCE(SUM(line_total), 0)
            FROM order_items
            WHERE order_id = OLD.order_id
        ),
        modified_date = CURRENT_TIMESTAMP
        WHERE order_id = OLD.order_id;
        RETURN OLD;
    ELSE
        UPDATE sales_orders
        SET total_amount = (
            SELECT COALESCE(SUM(line_total), 0)
            FROM order_items
            WHERE order_id = NEW.order_id
        ),
        modified_date = CURRENT_TIMESTAMP
        WHERE order_id = NEW.order_id;
        RETURN NEW;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Create trigger
CREATE TRIGGER trg_update_order_total
AFTER INSERT OR UPDATE OR DELETE ON order_items
FOR EACH ROW
EXECUTE FUNCTION trg_update_order_total();

-- CLOUD BLOCKER: Non-optimal indexing strategy
-- Missing composite indexes for common queries
CREATE INDEX idx_orders_customer ON sales_orders(customer_id);
CREATE INDEX idx_orders_status ON sales_orders(order_status);
CREATE INDEX idx_orders_date ON sales_orders(order_date);

-- SUSTAINABILITY: Missing indexes on foreign keys
CREATE INDEX idx_items_order ON order_items(order_id);

-- PostgreSQL view
CREATE OR REPLACE VIEW vw_order_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.order_date,
    c.company_name,
    c.contact_name,
    o.order_status,
    o.total_amount,
    COUNT(oi.item_id) as item_count,
    TO_CHAR(o.order_date, 'MM/DD/YYYY') as formatted_date
FROM sales_orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_number, o.order_date,
         c.company_name, c.contact_name, o.order_status, o.total_amount;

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
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL, -- SECURITY: No hashing!
    role VARCHAR(20),
    is_active BOOLEAN DEFAULT true
);

-- SECURITY: Plaintext passwords!
INSERT INTO users (username, password, role)
VALUES
    ('admin', 'admin123', 'ADMIN'),
    ('manager', 'manager123', 'MANAGER'),
    ('sales', 'sales123', 'SALES');
