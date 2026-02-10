-- =============================================
-- Sales Order Management System - Complete Database Schema
-- PostgreSQL Implementation
-- =============================================
-- Converted from Microsoft SQL Server
-- =============================================

-- Drop database if exists (run as superuser)
-- DROP DATABASE IF EXISTS salesorderdb;

-- Create database (run as superuser)
-- CREATE DATABASE salesorderdb;

-- Connect to database
-- \c salesorderdb;

-- =============================================
-- TABLE DEFINITIONS
-- =============================================

-- Customers Table
CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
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
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(50) DEFAULT 'SYSTEM',
    modified_by VARCHAR(50) DEFAULT 'SYSTEM'
);

-- Products Table
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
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
    is_active BOOLEAN DEFAULT true,
    is_featured BOOLEAN DEFAULT false,
    is_discounted BOOLEAN DEFAULT false,
    discount_percentage DECIMAL(5,2),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Sales Orders Table
CREATE TABLE sales_orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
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
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(50) DEFAULT 'SYSTEM',
    modified_by VARCHAR(50) DEFAULT 'SYSTEM',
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
    discount_percentage DECIMAL(5,2) DEFAULT 0.00,
    discount_amount DECIMAL(18,2) DEFAULT 0.00,
    tax_rate DECIMAL(5,2) DEFAULT 0.00,
    tax_amount DECIMAL(18,2) DEFAULT 0.00,
    line_total DECIMAL(18,2) NOT NULL,
    notes TEXT,
    CONSTRAINT fk_items_orders FOREIGN KEY (order_id)
        REFERENCES sales_orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_items_products FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- Suppliers Table
CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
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
    is_active BOOLEAN DEFAULT true,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Product Suppliers (Many-to-Many)
CREATE TABLE product_suppliers (
    product_supplier_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    supplier_id BIGINT NOT NULL,
    supplier_product_code VARCHAR(50),
    unit_cost DECIMAL(18,2),
    lead_time_days INT,
    minimum_order_quantity INT,
    is_preferred BOOLEAN DEFAULT false,
    CONSTRAINT fk_prodsup_products FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    CONSTRAINT fk_prodsup_suppliers FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id)
);

-- Inventory Transactions Table
CREATE TABLE inventory_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL, -- IN, OUT, ADJUSTMENT
    quantity INT NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reference_number VARCHAR(50),
    reference_type VARCHAR(50), -- PURCHASE, SALE, ADJUSTMENT, RETURN
    notes TEXT,
    created_by VARCHAR(50),
    CONSTRAINT fk_invtrans_products FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- SECURITY ISSUE: Users table with plaintext passwords
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL, -- SECURITY: No hashing!
    full_name VARCHAR(100),
    email VARCHAR(100),
    role VARCHAR(20),
    department VARCHAR(50),
    is_active BOOLEAN DEFAULT true,
    last_login TIMESTAMP,
    failed_login_attempts INT DEFAULT 0,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Audit Log Table
CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    record_id BIGINT,
    action VARCHAR(20), -- INSERT, UPDATE, DELETE
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(50),
    changed_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =============================================
-- INDEXES
-- =============================================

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

-- =============================================
-- STORED PROCEDURES (PostgreSQL Functions)
-- =============================================

-- Get orders by customer
CREATE OR REPLACE FUNCTION sp_get_orders_by_customer(
    p_customer_id BIGINT,
    p_status VARCHAR(20) DEFAULT NULL
)
RETURNS TABLE (
    order_id BIGINT,
    order_number VARCHAR(50),
    customer_id BIGINT,
    order_date TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    order_status VARCHAR(20),
    order_priority VARCHAR(20),
    subtotal_amount DECIMAL(18,2),
    tax_amount DECIMAL(18,2),
    shipping_cost DECIMAL(18,2),
    discount_amount DECIMAL(18,2),
    total_amount DECIMAL(18,2),
    payment_status VARCHAR(20),
    payment_method VARCHAR(50),
    company_name VARCHAR(200),
    contact_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    item_count BIGINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        o.order_id, o.order_number, o.customer_id, o.order_date,
        o.required_date, o.shipped_date, o.order_status, o.order_priority,
        o.subtotal_amount, o.tax_amount, o.shipping_cost, o.discount_amount,
        o.total_amount, o.payment_status, o.payment_method,
        c.company_name, c.contact_name, c.email, c.phone,
        (SELECT COUNT(*) FROM order_items WHERE order_items.order_id = o.order_id)
    FROM sales_orders o
    INNER JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.customer_id = p_customer_id
        AND (p_status IS NULL OR o.order_status = p_status)
    ORDER BY o.order_date DESC;
END;
$$ LANGUAGE plpgsql;

-- Get customer order summary
CREATE OR REPLACE FUNCTION sp_get_customer_order_summary(p_customer_id BIGINT)
RETURNS TABLE (
    total_orders BIGINT,
    total_spent DECIMAL(18,2),
    average_order_value DECIMAL(18,2),
    last_order_date TIMESTAMP,
    completed_orders BIGINT,
    pending_orders BIGINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        COUNT(*)::BIGINT,
        COALESCE(SUM(sales_orders.total_amount), 0),
        COALESCE(AVG(sales_orders.total_amount), 0),
        MAX(sales_orders.order_date),
        SUM(CASE WHEN sales_orders.order_status = 'COMPLETED' THEN 1 ELSE 0 END)::BIGINT,
        SUM(CASE WHEN sales_orders.order_status = 'PENDING' THEN 1 ELSE 0 END)::BIGINT
    FROM sales_orders
    WHERE sales_orders.customer_id = p_customer_id;
END;
$$ LANGUAGE plpgsql;

-- Get low stock products
CREATE OR REPLACE FUNCTION sp_get_low_stock_products()
RETURNS TABLE (
    product_id BIGINT,
    product_code VARCHAR(50),
    product_name VARCHAR(200),
    category VARCHAR(50),
    stock_quantity INT,
    reorder_level INT,
    reorder_quantity INT,
    shortage INT
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        p.product_id,
        p.product_code,
        p.product_name,
        p.category,
        p.stock_quantity,
        p.reorder_level,
        p.reorder_quantity,
        (p.reorder_level - p.stock_quantity) as shortage
    FROM products p
    WHERE p.stock_quantity <= p.reorder_level
        AND p.is_active = true
    ORDER BY (p.reorder_level - p.stock_quantity) DESC;
END;
$$ LANGUAGE plpgsql;

-- Get sales by date range
CREATE OR REPLACE FUNCTION sp_get_sales_by_date_range(
    p_start_date TIMESTAMP,
    p_end_date TIMESTAMP
)
RETURNS TABLE (
    sale_date DATE,
    order_count BIGINT,
    total_sales DECIMAL(18,2),
    average_order_value DECIMAL(18,2),
    subtotal DECIMAL(18,2),
    tax DECIMAL(18,2),
    shipping DECIMAL(18,2)
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        order_date::DATE,
        COUNT(*)::BIGINT,
        COALESCE(SUM(sales_orders.total_amount), 0),
        COALESCE(AVG(sales_orders.total_amount), 0),
        COALESCE(SUM(sales_orders.subtotal_amount), 0),
        COALESCE(SUM(sales_orders.tax_amount), 0),
        COALESCE(SUM(sales_orders.shipping_cost), 0)
    FROM sales_orders
    WHERE order_date >= p_start_date
        AND order_date <= p_end_date
        AND order_status NOT IN ('CANCELLED', 'VOID')
    GROUP BY order_date::DATE
    ORDER BY sale_date;
END;
$$ LANGUAGE plpgsql;

-- =============================================
-- FUNCTIONS
-- =============================================

-- Calculate order total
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

-- Get customer credit available
CREATE OR REPLACE FUNCTION fn_get_customer_credit_available(p_customer_id BIGINT)
RETURNS DECIMAL(18,2) AS $$
DECLARE
    v_credit_limit DECIMAL(18,2);
    v_current_balance DECIMAL(18,2);
BEGIN
    SELECT
        credit_limit,
        current_balance
    INTO v_credit_limit, v_current_balance
    FROM customers
    WHERE customer_id = p_customer_id;

    RETURN COALESCE(v_credit_limit, 0) - COALESCE(v_current_balance, 0);
END;
$$ LANGUAGE plpgsql;

-- Get product stock value
CREATE OR REPLACE FUNCTION fn_get_product_stock_value(p_product_id BIGINT)
RETURNS DECIMAL(18,2) AS $$
DECLARE
    v_quantity INT;
    v_cost DECIMAL(18,2);
BEGIN
    SELECT
        stock_quantity,
        COALESCE(cost_price, unit_price)
    INTO v_quantity, v_cost
    FROM products
    WHERE product_id = p_product_id;

    RETURN COALESCE(v_quantity, 0) * COALESCE(v_cost, 0);
END;
$$ LANGUAGE plpgsql;

-- =============================================
-- TRIGGERS
-- =============================================

-- Update order totals when items change
CREATE OR REPLACE FUNCTION trg_update_order_total_func()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'DELETE') THEN
        UPDATE sales_orders
        SET
            subtotal_amount = (
                SELECT COALESCE(SUM(line_total), 0)
                FROM order_items
                WHERE order_id = OLD.order_id
            ),
            total_amount = (
                SELECT COALESCE(SUM(line_total), 0)
                FROM order_items
                WHERE order_id = OLD.order_id
            ) + COALESCE(shipping_cost, 0) - COALESCE(discount_amount, 0),
            modified_date = CURRENT_TIMESTAMP
        WHERE order_id = OLD.order_id;
        RETURN OLD;
    ELSE
        UPDATE sales_orders
        SET
            subtotal_amount = (
                SELECT COALESCE(SUM(line_total), 0)
                FROM order_items
                WHERE order_id = NEW.order_id
            ),
            total_amount = (
                SELECT COALESCE(SUM(line_total), 0)
                FROM order_items
                WHERE order_id = NEW.order_id
            ) + COALESCE(shipping_cost, 0) - COALESCE(discount_amount, 0),
            modified_date = CURRENT_TIMESTAMP
        WHERE order_id = NEW.order_id;
        RETURN NEW;
    END IF;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_order_total
AFTER INSERT OR UPDATE OR DELETE ON order_items
FOR EACH ROW
EXECUTE FUNCTION trg_update_order_total_func();

-- Update inventory when order is shipped
CREATE OR REPLACE FUNCTION trg_update_inventory_on_shipment_func()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'UPDATE' AND NEW.order_status = 'SHIPPED' AND OLD.order_status != 'SHIPPED') THEN
        -- Insert inventory transactions
        INSERT INTO inventory_transactions (product_id, transaction_type, quantity, reference_number, reference_type, notes)
        SELECT
            oi.product_id,
            'OUT',
            -oi.quantity,
            NEW.order_number,
            'SALE',
            'Inventory reduced due to order shipment'
        FROM order_items oi
        WHERE oi.order_id = NEW.order_id;

        -- Update product stock quantity
        UPDATE products p
        SET stock_quantity = stock_quantity - oi.quantity
        FROM order_items oi
        WHERE p.product_id = oi.product_id
            AND oi.order_id = NEW.order_id;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_inventory_on_shipment
AFTER UPDATE ON sales_orders
FOR EACH ROW
EXECUTE FUNCTION trg_update_inventory_on_shipment_func();

-- =============================================
-- VIEWS
-- =============================================

-- Order Summary View
CREATE OR REPLACE VIEW vw_order_summary AS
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
    TO_CHAR(o.order_date, 'MM/DD/YYYY') as formatted_date,
    CURRENT_DATE - o.order_date::DATE as days_old
FROM sales_orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY
    o.order_id, o.order_number, o.order_date, o.order_status, o.payment_status,
    c.customer_id, c.customer_code, c.company_name, c.contact_name,
    c.email, c.phone, o.total_amount, o.payment_method;

-- Product Inventory View
CREATE OR REPLACE VIEW vw_product_inventory AS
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
    (p.stock_quantity * COALESCE(p.cost_price, p.unit_price)) as inventory_value
FROM products p;

-- Customer Performance View
CREATE OR REPLACE VIEW vw_customer_performance AS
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
    CURRENT_DATE - MAX(o.order_date)::DATE as days_since_last_order
FROM customers c
LEFT JOIN sales_orders o ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id, c.customer_code, c.company_name,
    c.contact_name, c.account_status;

-- Success message
DO $$
BEGIN
    RAISE NOTICE 'Database schema created successfully!';
    RAISE NOTICE 'Ready for sample data insertion...';
END $$;
