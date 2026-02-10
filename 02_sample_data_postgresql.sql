-- =============================================
-- Sales Order Management System - Sample Data
-- Microsoft SQL Server Implementation
-- =============================================
-- This script inserts realistic sample data for testing
-- =============================================

-- \c salesorderdb;
-- PostgreSQL compatible

-- Starting sample data insertion...
-- PostgreSQL compatible

-- =============================================
-- CUSTOMERS DATA (50 customers)
-- =============================================
-- Inserting customers...

-- PostgreSQL uses SERIAL, no need to set identity

INSERT INTO customers (customer_id, customer_code, company_name, contact_name, contact_title, email, phone, address, city, state, zip_code, country, credit_limit, account_status, payment_terms)
VALUES 
    (1, 'CUST001', 'Acme Corporation', 'John Smith', 'CEO', 'john.smith@acme.com', '555-0101', '123 Main St', 'New York', 'NY', '10001', 'USA', 50000.00, 'ACTIVE', 'Net 30'),
    (2, 'CUST002', 'Tech Solutions Inc', 'Jane Doe', 'CTO', 'jane.doe@techsol.com', '555-0102', '456 Tech Ave', 'San Francisco', 'CA', '94102', 'USA', 75000.00, 'ACTIVE', 'Net 30'),
    (3, 'CUST003', 'Global Traders LLC', 'Bob Johnson', 'Manager', 'bob.johnson@globaltraders.com', '555-0103', '789 Commerce Blvd', 'Chicago', 'IL', '60601', 'USA', 100000.00, 'ACTIVE', 'Net 45'),
    (4, 'CUST004', 'Mega Retail Corp', 'Alice Williams', 'Procurement Head', 'alice.w@megaretail.com', '555-0104', '321 Retail Way', 'Los Angeles', 'CA', '90001', 'USA', 150000.00, 'ACTIVE', 'Net 30'),
    (5, 'CUST005', 'Prime Distributors', 'Charlie Brown', 'Director', 'charlie@primedist.com', '555-0105', '654 Distribution Dr', 'Houston', 'TX', '77001', 'USA', 80000.00, 'ACTIVE', 'Net 45'),
    (6, 'CUST006', 'Elite Enterprises', 'Diana Prince', 'VP Sales', 'diana.prince@elite.com', '555-0106', '987 Enterprise Ln', 'Phoenix', 'AZ', '85001', 'USA', 60000.00, 'ACTIVE', 'Net 30'),
    (7, 'CUST007', 'Smart Systems Ltd', 'Edward Norton', 'Owner', 'edward@smartsys.com', '555-0107', '147 Systems Rd', 'Philadelphia', 'PA', '19101', 'USA', 45000.00, 'ACTIVE', 'Net 15'),
    (8, 'CUST008', 'Digital Dynamics', 'Fiona Green', 'CEO', 'fiona@digitaldyn.com', '555-0108', '258 Digital Pkwy', 'San Antonio', 'TX', '78201', 'USA', 90000.00, 'ACTIVE', 'Net 30'),
    (9, 'CUST009', 'Alpha Industries', 'George Harris', 'Purchasing Manager', 'george.h@alphaindustries.com', '555-0109', '369 Industry St', 'San Diego', 'CA', '92101', 'USA', 120000.00, 'ACTIVE', 'Net 45'),
    (10, 'CUST010', 'Beta Solutions', 'Hannah Miller', 'Director', 'hannah@betasol.com', '555-0110', '741 Solution Ave', 'Dallas', 'TX', '75201', 'USA', 70000.00, 'ACTIVE', 'Net 30'),
    (11, 'CUST011', 'Gamma Tech', 'Ian Cooper', 'VP Operations', 'ian.cooper@gammatech.com', '555-0111', '852 Tech Center', 'San Jose', 'CA', '95101', 'USA', 85000.00, 'ACTIVE', 'Net 30'),
    (12, 'CUST012', 'Delta Manufacturing', 'Julia Roberts', 'Procurement', 'julia@deltamfg.com', '555-0112', '963 Factory Rd', 'Austin', 'TX', '78701', 'USA', 110000.00, 'ACTIVE', 'Net 45'),
    (13, 'CUST013', 'Epsilon Trading', 'Kevin White', 'Manager', 'kevin@epsilontrade.com', '555-0113', '159 Trade St', 'Jacksonville', 'FL', '32099', 'USA', 55000.00, 'ACTIVE', 'Net 30'),
    (14, 'CUST014', 'Zeta Logistics', 'Laura Black', 'CEO', 'laura@zetalog.com', '555-0114', '357 Logistics Ln', 'Columbus', 'OH', '43085', 'USA', 95000.00, 'ACTIVE', 'Net 30'),
    (15, 'CUST015', 'Theta Services', 'Michael Brown', 'Director', 'michael@thetaserv.com', '555-0115', '753 Service Rd', 'Indianapolis', 'IN', '46201', 'USA', 65000.00, 'ACTIVE', 'Net 30'),
    (16, 'CUST016', 'Omega Systems', 'Nancy Davis', 'VP', 'nancy@omegasys.com', '555-0116', '951 System Way', 'Charlotte', 'NC', '28201', 'USA', 75000.00, 'ACTIVE', 'Net 45'),
    (17, 'CUST017', 'Sigma Electronics', 'Oscar Martinez', 'Buyer', 'oscar@sigmaelec.com', '555-0117', '246 Electronics Blvd', 'Seattle', 'WA', '98101', 'USA', 130000.00, 'ACTIVE', 'Net 30'),
    (18, 'CUST018', 'Lambda Corp', 'Patricia Wilson', 'Manager', 'patricia@lambdacorp.com', '555-0118', '468 Corporate Dr', 'Denver', 'CO', '80201', 'USA', 80000.00, 'ACTIVE', 'Net 30'),
    (19, 'CUST019', 'Kappa Industries', 'Quinn Taylor', 'Director', 'quinn@kappaindustries.com', '555-0119', '579 Industry Ave', 'Boston', 'MA', '02101', 'USA', 100000.00, 'ACTIVE', 'Net 45'),
    (20, 'CUST020', 'Mu Enterprises', 'Rachel Adams', 'CEO', 'rachel@muenterprise.com', '555-0120', '680 Enterprise Pkwy', 'Nashville', 'TN', '37201', 'USA', 60000.00, 'ACTIVE', 'Net 30'),
    (21, 'CUST021', 'Nu Trading Co', 'Samuel Lee', 'Owner', 'samuel@nutrade.com', '555-0121', '791 Trading St', 'Portland', 'OR', '97201', 'USA', 45000.00, 'ACTIVE', 'Net 15'),
    (22, 'CUST022', 'Xi Solutions', 'Tara Moore', 'VP', 'tara@xisolutions.com', '555-0122', '802 Solution Ln', 'Las Vegas', 'NV', '89101', 'USA', 70000.00, 'ACTIVE', 'Net 30'),
    (23, 'CUST023', 'Omicron Tech', 'Uma Patel', 'CTO', 'uma@omicrotech.com', '555-0123', '913 Tech Rd', 'Detroit', 'MI', '48201', 'USA', 85000.00, 'ACTIVE', 'Net 30'),
    (24, 'CUST024', 'Rho Manufacturing', 'Victor Garcia', 'Manager', 'victor@rhomfg.com', '555-0124', '024 Factory St', 'Memphis', 'TN', '37501', 'USA', 90000.00, 'ACTIVE', 'Net 45'),
    (25, 'CUST025', 'Tau Logistics', 'Wendy Chen', 'Director', 'wendy@taulog.com', '555-0125', '135 Logistics Ave', 'Baltimore', 'MD', '21201', 'USA', 75000.00, 'ACTIVE', 'Net 30'),
    (26, 'CUST026', 'Upsilon Retail', 'Xavier Rodriguez', 'Buyer', 'xavier@upsilonretail.com', '555-0126', '246 Retail Blvd', 'Milwaukee', 'WI', '53201', 'USA', 55000.00, 'ACTIVE', 'Net 30'),
    (27, 'CUST027', 'Phi Distribution', 'Yolanda Kim', 'CEO', 'yolanda@phidist.com', '555-0127', '357 Distribution Dr', 'Albuquerque', 'NM', '87101', 'USA', 65000.00, 'ACTIVE', 'Net 30'),
    (28, 'CUST028', 'Chi Systems', 'Zachary Liu', 'VP', 'zachary@chisys.com', '555-0128', '468 System Way', 'Tucson', 'AZ', '85701', 'USA', 80000.00, 'ACTIVE', 'Net 45'),
    (29, 'CUST029', 'Psi Electronics', 'Amy Wong', 'Manager', 'amy@psielec.com', '555-0129', '579 Electronics Rd', 'Fresno', 'CA', '93701', 'USA', 70000.00, 'ACTIVE', 'Net 30'),
    (30, 'CUST030', 'Eta Services', 'Brian Martinez', 'Director', 'brian@etaserv.com', '555-0130', '680 Service St', 'Sacramento', 'CA', '94201', 'USA', 60000.00, 'ACTIVE', 'Net 30'),
    (31, 'CUST031', 'Iota Trading', 'Carol Johnson', 'Owner', 'carol@iotatrade.com', '555-0131', '791 Trade Ave', 'Kansas City', 'MO', '64101', 'USA', 50000.00, 'INACTIVE', 'Net 30'),
    (32, 'CUST032', 'Zeta Corp', 'David Lee', 'CEO', 'david@zetacorp.com', '555-0132', '802 Corporate Ln', 'Mesa', 'AZ', '85201', 'USA', 85000.00, 'ACTIVE', 'Net 30'),
    (33, 'CUST033', 'Alpha Trading', 'Emily Davis', 'VP', 'emily@alphatrade.com', '555-0133', '913 Trading Rd', 'Virginia Beach', 'VA', '23450', 'USA', 75000.00, 'ACTIVE', 'Net 45'),
    (34, 'CUST034', 'Beta Manufacturing', 'Frank Wilson', 'Manager', 'frank@betamfg.com', '555-0134', '024 Factory Ln', 'Atlanta', 'GA', '30301', 'USA', 95000.00, 'ACTIVE', 'Net 30'),
    (35, 'CUST035', 'Gamma Logistics', 'Grace Taylor', 'Director', 'grace@gammalog.com', '555-0135', '135 Logistics Way', 'Colorado Springs', 'CO', '80901', 'USA', 70000.00, 'ACTIVE', 'Net 30'),
    (36, 'CUST036', 'Delta Tech', 'Henry Brown', 'CTO', 'henry@deltatech.com', '555-0136', '246 Tech Pkwy', 'Raleigh', 'NC', '27601', 'USA', 100000.00, 'ACTIVE', 'Net 45'),
    (37, 'CUST037', 'Epsilon Industries', 'Iris Green', 'Buyer', 'iris@epsilonindustries.com', '555-0137', '357 Industry Blvd', 'Omaha', 'NE', '68101', 'USA', 60000.00, 'ACTIVE', 'Net 30'),
    (38, 'CUST038', 'Zeta Solutions', 'Jack White', 'VP', 'jack@zetasol.com', '555-0138', '468 Solution Dr', 'Miami', 'FL', '33101', 'USA', 80000.00, 'ACTIVE', 'Net 30'),
    (39, 'CUST039', 'Theta Retail', 'Karen Black', 'Manager', 'karen@thetaretail.com', '555-0139', '579 Retail St', 'Oakland', 'CA', '94601', 'USA', 55000.00, 'ACTIVE', 'Net 30'),
    (40, 'CUST040', 'Lambda Distribution', 'Leo Harris', 'Director', 'leo@lambdadist.com', '555-0140', '680 Distribution Ave', 'Minneapolis', 'MN', '55401', 'USA', 75000.00, 'ACTIVE', 'Net 45'),
    (41, 'CUST041', 'Kappa Systems', 'Maria Garcia', 'CEO', 'maria@kappasys.com', '555-0141', '791 System Ln', 'Tulsa', 'OK', '74101', 'USA', 65000.00, 'ACTIVE', 'Net 30'),
    (42, 'CUST042', 'Mu Electronics', 'Nathan Chen', 'VP', 'nathan@muelec.com', '555-0142', '802 Electronics Way', 'Cleveland', 'OH', '44101', 'USA', 90000.00, 'ACTIVE', 'Net 30'),
    (43, 'CUST043', 'Nu Services', 'Olivia Kim', 'Manager', 'olivia@nuserv.com', '555-0143', '913 Service Rd', 'Wichita', 'KS', '67201', 'USA', 50000.00, 'ACTIVE', 'Net 30'),
    (44, 'CUST044', 'Xi Trading', 'Paul Rodriguez', 'Owner', 'paul@xitrade.com', '555-0144', '024 Trade Pkwy', 'Arlington', 'TX', '76001', 'USA', 70000.00, 'SUSPENDED', 'Net 15'),
    (45, 'CUST045', 'Omicron Corp', 'Quinn Martinez', 'Director', 'quinn@omicroncorp.com', '555-0145', '135 Corporate Way', 'New Orleans', 'LA', '70112', 'USA', 85000.00, 'ACTIVE', 'Net 30'),
    (46, 'CUST046', 'Rho Tech', 'Rita Lee', 'CTO', 'rita@rhotech.com', '555-0146', '246 Tech Ave', 'Bakersfield', 'CA', '93301', 'USA', 95000.00, 'ACTIVE', 'Net 45'),
    (47, 'CUST047', 'Sigma Manufacturing', 'Steve Wang', 'Manager', 'steve@sigmamfg.com', '555-0147', '357 Factory Dr', 'Tampa', 'FL', '33601', 'USA', 80000.00, 'ACTIVE', 'Net 30'),
    (48, 'CUST048', 'Tau Industries', 'Tina Lopez', 'Buyer', 'tina@tauindustries.com', '555-0148', '468 Industry St', 'Aurora', 'CO', '80010', 'USA', 75000.00, 'ACTIVE', 'Net 30'),
    (49, 'CUST049', 'Upsilon Logistics', 'Victor Patel', 'VP', 'victor@upsilonlog.com', '555-0149', '579 Logistics Ln', 'Anaheim', 'CA', '92801', 'USA', 70000.00, 'ACTIVE', 'Net 30'),
    (50, 'CUST050', 'Phi Solutions', 'Wendy Liu', 'CEO', 'wendy@phisol.com', '555-0150', '680 Solution Blvd', 'Honolulu', 'HI', '96801', 'USA', 60000.00, 'ACTIVE', 'Net 45');

-- PostgreSQL uses SERIAL, no need to unset identity

-- 50 customers inserted successfully.
-- PostgreSQL compatible

-- =============================================
-- PRODUCTS DATA (100 products)
-- =============================================
-- Inserting products...

-- PostgreSQL uses SERIAL, no need to set identity

INSERT INTO products (product_id, product_code, product_name, description, category, subcategory, brand, unit_price, cost_price, stock_quantity, reorder_level, is_active)
VALUES 
    -- Electronics
    (1, 'ELEC001', 'Laptop Computer - Business Edition', 'High-performance business laptop with 16GB RAM', 'Electronics', 'Computers', 'TechBrand', 1299.99, 950.00, 50, 10, true),
    (2, 'ELEC002', 'Desktop Computer - Pro', 'Professional desktop workstation', 'Electronics', 'Computers', 'TechBrand', 899.99, 650.00, 35, 10, true),
    (3, 'ELEC003', 'Monitor 27" 4K', '4K Ultra HD Monitor with HDR', 'Electronics', 'Monitors', 'ViewTech', 449.99, 320.00, 75, 15, true),
    (4, 'ELEC004', 'Monitor 24" Full HD', 'Full HD LED Monitor', 'Electronics', 'Monitors', 'ViewTech', 199.99, 140.00, 120, 20, true),
    (5, 'ELEC005', 'Wireless Mouse', 'Ergonomic wireless mouse with 6 buttons', 'Electronics', 'Accessories', 'PeriphCo', 29.99, 18.00, 200, 30, true),
    (6, 'ELEC006', 'Mechanical Keyboard', 'RGB mechanical gaming keyboard', 'Electronics', 'Accessories', 'PeriphCo', 79.99, 52.00, 150, 25, true),
    (7, 'ELEC007', 'USB-C Hub', '7-in-1 USB-C Hub with HDMI', 'Electronics', 'Accessories', 'ConnectTech', 39.99, 22.00, 180, 30, true),
    (8, 'ELEC008', 'Webcam HD', '1080p HD Webcam with microphone', 'Electronics', 'Accessories', 'StreamCam', 69.99, 45.00, 90, 15, true),
    (9, 'ELEC009', 'External SSD 1TB', 'Portable SSD with USB 3.2', 'Electronics', 'Storage', 'DataDrive', 129.99, 85.00, 110, 20, true),
    (10, 'ELEC010', 'External HDD 2TB', 'USB 3.0 External Hard Drive', 'Electronics', 'Storage', 'DataDrive', 79.99, 52.00, 140, 25, true),
    (11, 'ELEC011', 'Wireless Headphones', 'Noise-cancelling Bluetooth headphones', 'Electronics', 'Audio', 'SoundPro', 149.99, 98.00, 85, 15, true),
    (12, 'ELEC012', 'USB Microphone', 'Professional USB condenser microphone', 'Electronics', 'Audio', 'SoundPro', 89.99, 58.00, 65, 12, true),
    (13, 'ELEC013', 'Tablet 10"', '10-inch tablet with 64GB storage', 'Electronics', 'Tablets', 'TabTech', 349.99, 240.00, 60, 10, true),
    (14, 'ELEC014', 'Smartphone Charger - Fast', '30W fast wireless charger', 'Electronics', 'Accessories', 'ChargePlus', 34.99, 22.00, 250, 40, true),
    (15, 'ELEC015', 'Power Bank 20000mAh', 'High-capacity portable charger', 'Electronics', 'Accessories', 'ChargePlus', 49.99, 32.00, 180, 30, true),
    
    -- Furniture
    (16, 'FURN001', 'Office Chair - Ergonomic', 'Premium ergonomic office chair', 'Furniture', 'Seating', 'ComfortCo', 299.99, 195.00, 100, 15, true),
    (17, 'FURN002', 'Executive Desk', 'Large executive desk with drawers', 'Furniture', 'Desks', 'OfficePro', 499.99, 325.00, 45, 8, true),
    (18, 'FURN003', 'Standing Desk Converter', 'Adjustable standing desk riser', 'Furniture', 'Desks', 'OfficePro', 199.99, 130.00, 70, 12, true),
    (19, 'FURN004', 'Filing Cabinet 4-Drawer', 'Lockable 4-drawer filing cabinet', 'Furniture', 'Storage', 'OfficePro', 249.99, 162.00, 55, 10, true),
    (20, 'FURN005', 'Bookshelf 5-Tier', 'Modern 5-tier bookshelf', 'Furniture', 'Storage', 'HomeFurn', 129.99, 84.00, 80, 15, true),
    (21, 'FURN006', 'Conference Table', '8-person conference table', 'Furniture', 'Tables', 'OfficePro', 799.99, 520.00, 25, 5, true),
    (22, 'FURN007', 'Guest Chair Set', 'Set of 2 guest chairs', 'Furniture', 'Seating', 'ComfortCo', 179.99, 117.00, 90, 15, true),
    (23, 'FURN008', 'Monitor Stand', 'Adjustable monitor stand with drawer', 'Furniture', 'Accessories', 'DeskMate', 44.99, 29.00, 150, 25, true),
    (24, 'FURN009', 'Desk Lamp LED', 'LED desk lamp with USB port', 'Furniture', 'Lighting', 'BrightLite', 39.99, 26.00, 120, 20, true),
    (25, 'FURN010', 'Whiteboard 4x6', 'Magnetic whiteboard with frame', 'Furniture', 'Boards', 'WriteTech', 89.99, 58.00, 65, 10, true),
    
    -- Office Supplies
    (26, 'SUPP001', 'Paper A4 500 Sheets', 'Premium white A4 paper', 'Office Supplies', 'Paper', 'PaperPro', 9.99, 6.50, 500, 80, true),
    (27, 'SUPP002', 'Pen Set - Black 12pk', 'Ballpoint pens pack of 12', 'Office Supplies', 'Writing', 'WriteMaster', 4.99, 3.25, 800, 120, true),
    (28, 'SUPP003', 'Notebook A5', 'Ruled notebook 200 pages', 'Office Supplies', 'Notebooks', 'NotePro', 7.99, 5.20, 600, 100, true),
    (29, 'SUPP004', 'Stapler Heavy Duty', 'Industrial stapler 100 sheets', 'Office Supplies', 'Tools', 'OfficeTool', 24.99, 16.25, 200, 35, true),
    (30, 'SUPP005', 'Paper Clips 500pk', 'Standard paper clips box', 'Office Supplies', 'Fasteners', 'ClipCo', 2.99, 1.95, 1000, 150, true),
    (31, 'SUPP006', 'Sticky Notes Set', 'Multi-color sticky notes 12 pads', 'Office Supplies', 'Notes', 'StickyPro', 12.99, 8.45, 450, 70, true),
    (32, 'SUPP007', 'Folder Letter Size 25pk', 'Manila folders pack of 25', 'Office Supplies', 'Filing', 'FileMaster', 14.99, 9.75, 350, 60, true),
    (33, 'SUPP008', 'Binder 3-Ring 2"', 'D-ring binder 2 inch', 'Office Supplies', 'Binders', 'BindPro', 8.99, 5.85, 280, 45, true),
    (34, 'SUPP009', 'Highlighter Set 6pk', 'Assorted color highlighters', 'Office Supplies', 'Writing', 'ColorMark', 6.99, 4.55, 520, 85, true),
    (35, 'SUPP010', 'Desk Organizer', 'Multi-compartment desk organizer', 'Office Supplies', 'Organization', 'DeskMate', 19.99, 13.00, 180, 30, true),
    (36, 'SUPP011', 'Tape Dispenser', 'Weighted tape dispenser', 'Office Supplies', 'Tools', 'OfficeTool', 8.99, 5.85, 220, 35, true),
    (37, 'SUPP012', 'Scissors 8"', 'Premium office scissors', 'Office Supplies', 'Tools', 'CutMaster', 11.99, 7.80, 300, 50, true),
    (38, 'SUPP013', 'Calculator Desktop', '12-digit desktop calculator', 'Office Supplies', 'Electronics', 'CalcPro', 29.99, 19.50, 140, 25, true),
    (39, 'SUPP014', 'Label Maker', 'Portable label maker', 'Office Supplies', 'Electronics', 'LabelIt', 39.99, 26.00, 95, 15, true),
    (40, 'SUPP015', 'Shredder Personal', 'Cross-cut personal shredder', 'Office Supplies', 'Electronics', 'ShredSafe', 79.99, 52.00, 60, 10, true),
    
    -- Networking
    (41, 'NETW001', 'WiFi Router AC1900', 'Dual-band AC1900 router', 'Networking', 'Routers', 'NetGear', 129.99, 84.50, 85, 15, true),
    (42, 'NETW002', 'Network Switch 8-Port', 'Gigabit 8-port switch', 'Networking', 'Switches', 'NetGear', 49.99, 32.50, 120, 20, true),
    (43, 'NETW003', 'Ethernet Cable Cat6 50ft', 'Cat6 network cable 50 feet', 'Networking', 'Cables', 'CableCo', 14.99, 9.75, 300, 50, true),
    (44, 'NETW004', 'WiFi Extender', 'Dual-band WiFi range extender', 'Networking', 'Extenders', 'NetGear', 59.99, 39.00, 95, 15, true),
    (45, 'NETW005', 'Network Cable Tester', 'RJ45 cable tester', 'Networking', 'Tools', 'TestPro', 24.99, 16.25, 75, 12, true),
    
    -- Printing
    (46, 'PRNT001', 'Laser Printer BW', 'Monochrome laser printer', 'Printing', 'Printers', 'PrintTech', 199.99, 130.00, 45, 8, true),
    (47, 'PRNT002', 'Inkjet Printer Color', 'All-in-one color inkjet', 'Printing', 'Printers', 'PrintTech', 149.99, 97.50, 55, 10, true),
    (48, 'PRNT003', 'Printer Paper Legal 500', 'Legal size printer paper', 'Printing', 'Paper', 'PaperPro', 12.99, 8.45, 400, 65, true),
    (49, 'PRNT004', 'Toner Cartridge BW', 'Black toner cartridge', 'Printing', 'Consumables', 'TonerPlus', 69.99, 45.50, 100, 20, true),
    (50, 'PRNT005', 'Ink Cartridge Set Color', 'Color ink cartridge set', 'Printing', 'Consumables', 'InkMaster', 54.99, 35.75, 130, 25, true),
    
    -- Additional products (51-100)
    (51, 'ELEC016', 'Docking Station USB-C', 'Universal USB-C docking station', 'Electronics', 'Accessories', 'ConnectTech', 159.99, 104.00, 70, 12, true),
    (52, 'ELEC017', 'Graphics Tablet', 'Digital drawing tablet', 'Electronics', 'Tablets', 'ArtTech', 89.99, 58.50, 50, 10, true),
    (53, 'ELEC018', 'Printer Scanner Combo', 'Document scanner with ADF', 'Electronics', 'Scanners', 'ScanPro', 299.99, 195.00, 40, 8, true),
    (54, 'FURN011', 'Keyboard Tray', 'Under-desk keyboard tray', 'Furniture', 'Accessories', 'DeskMate', 49.99, 32.50, 110, 18, true),
    (55, 'FURN012', 'Footrest Ergonomic', 'Adjustable ergonomic footrest', 'Furniture', 'Accessories', 'ComfortCo', 34.99, 22.75, 140, 22, true),
    (56, 'SUPP016', 'Correction Tape 12pk', 'Correction tape pack of 12', 'Office Supplies', 'Writing', 'CorrectPro', 9.99, 6.50, 380, 60, true),
    (57, 'SUPP017', 'Rubber Bands Assorted', 'Assorted rubber bands 1lb', 'Office Supplies', 'Fasteners', 'ElasticCo', 7.99, 5.20, 420, 70, true),
    (58, 'SUPP018', 'Push Pins 200pk', 'Colored push pins box', 'Office Supplies', 'Fasteners', 'PinIt', 4.99, 3.25, 550, 90, true),
    (59, 'SUPP019', 'Index Cards 3x5 500pk', 'Ruled index cards', 'Office Supplies', 'Cards', 'CardPro', 11.99, 7.80, 320, 50, true),
    (60, 'SUPP020', 'Presentation Folder', 'Professional presentation folders', 'Office Supplies', 'Presentation', 'PresenterPro', 19.99, 13.00, 200, 32, true),
    (61, 'ELEC019', 'Surge Protector 12 Outlet', '12-outlet surge protector', 'Electronics', 'Power', 'PowerSafe', 39.99, 26.00, 160, 25, true),
    (62, 'ELEC020', 'UPS Battery Backup', '1000VA UPS battery backup', 'Electronics', 'Power', 'PowerSafe', 129.99, 84.50, 55, 10, true),
    (63, 'NETW006', 'Patch Panel 24-Port', '24-port patch panel', 'Networking', 'Infrastructure', 'NetGear', 79.99, 52.00, 40, 8, true),
    (64, 'NETW007', 'Cable Management Kit', 'Professional cable management', 'Networking', 'Accessories', 'CableCo', 29.99, 19.50, 90, 15, true),
    (65, 'FURN013', 'Office Chair Mat', 'Floor protection chair mat', 'Furniture', 'Accessories', 'FloorPro', 69.99, 45.50, 75, 12, true),
    (66, 'FURN014', 'Coat Rack Standing', 'Standing coat rack with umbrella holder', 'Furniture', 'Storage', 'OfficePro', 44.99, 29.25, 95, 15, true),
    (67, 'FURN015', 'Wastebasket 13 Gallon', 'Commercial wastebasket', 'Furniture', 'Accessories', 'CleanCo', 19.99, 13.00, 200, 32, true),
    (68, 'SUPP021', 'Envelopes #10 500pk', 'Business envelopes pack of 500', 'Office Supplies', 'Mailing', 'EnvelopePro', 14.99, 9.75, 450, 75, true),
    (69, 'SUPP022', 'Shipping Labels', 'Self-adhesive shipping labels', 'Office Supplies', 'Mailing', 'LabelIt', 12.99, 8.45, 320, 50, true),
    (70, 'SUPP023', 'Packing Tape 6pk', 'Clear packing tape 6-pack', 'Office Supplies', 'Mailing', 'TapeCo', 16.99, 11.05, 280, 45, true),
    (71, 'ELEC021', 'Projector HD', 'HD business projector 3000 lumens', 'Electronics', 'Presentation', 'ProjectPro', 449.99, 292.50, 30, 5, true),
    (72, 'ELEC022', 'Presentation Clicker', 'Wireless presentation remote', 'Electronics', 'Presentation', 'PresentTech', 24.99, 16.25, 120, 20, true),
    (73, 'ELEC023', 'Conference Phone', 'Speakerphone for conference rooms', 'Electronics', 'Communication', 'VoiceTech', 199.99, 130.00, 45, 8, true),
    (74, 'FURN016', 'Room Divider Panel', 'Acoustic room divider panel', 'Furniture', 'Partitions', 'SpacePro', 249.99, 162.50, 35, 6, true),
    (75, 'FURN017', 'Reception Desk', 'Modern reception desk', 'Furniture', 'Desks', 'OfficePro', 899.99, 585.00, 15, 3, true),
    (76, 'SUPP024', 'Time Clock System', 'Electronic time clock', 'Office Supplies', 'Time Keeping', 'TimePro', 149.99, 97.50, 50, 8, true),
    (77, 'SUPP025', 'Safe Deposit Box', 'Fireproof document safe', 'Office Supplies', 'Security', 'SecureSafe', 99.99, 65.00, 40, 7, true),
    (78, 'SUPP026', 'Name Badge Kit', 'Professional name badge kit', 'Office Supplies', 'Identification', 'BadgeCo', 34.99, 22.75, 85, 14, true),
    (79, 'ELEC024', 'Barcode Scanner', 'Handheld barcode scanner', 'Electronics', 'Scanning', 'ScanTech', 79.99, 52.00, 65, 12, true),
    (80, 'ELEC025', 'Label Printer', 'Thermal label printer', 'Electronics', 'Printing', 'LabelPrint', 169.99, 110.50, 45, 8, true),
    (81, 'NETW008', 'Firewall Appliance', 'Network security firewall', 'Networking', 'Security', 'SecureNet', 499.99, 325.00, 25, 5, true),
    (82, 'NETW009', 'Wireless Access Point', 'Enterprise WiFi access point', 'Networking', 'Wireless', 'NetGear', 149.99, 97.50, 55, 10, true),
    (83, 'FURN018', 'Mobile Pedestal', '3-drawer mobile pedestal', 'Furniture', 'Storage', 'OfficePro', 129.99, 84.50, 70, 12, true),
    (84, 'FURN019', 'Lounge Chair', 'Reception area lounge chair', 'Furniture', 'Seating', 'ComfortCo', 349.99, 227.50, 40, 7, true),
    (85, 'FURN020', 'Coffee Table', 'Office reception coffee table', 'Furniture', 'Tables', 'OfficePro', 199.99, 130.00, 45, 8, true),
    (86, 'SUPP027', 'Business Card Holder', 'Desktop business card holder', 'Office Supplies', 'Desk Accessories', 'DeskMate', 14.99, 9.75, 180, 30, true),
    (87, 'SUPP028', 'Letter Tray Set', '3-tier letter tray set', 'Office Supplies', 'Organization', 'OrganizerPro', 24.99, 16.25, 150, 24, true),
    (88, 'SUPP029', 'Pencil Sharpener Electric', 'Heavy-duty electric sharpener', 'Office Supplies', 'Tools', 'SharpTech', 44.99, 29.25, 90, 15, true),
    (89, 'SUPP030', 'Clipboard Pack 6', 'Standard clipboards pack of 6', 'Office Supplies', 'Boards', 'ClipPro', 19.99, 13.00, 220, 35, true),
    (90, 'ELEC026', 'Digital Clock Display', 'LED digital wall clock', 'Electronics', 'Time', 'TimeTech', 39.99, 26.00, 100, 16, true),
    (91, 'ELEC027', 'Temperature Monitor', 'Digital temperature/humidity monitor', 'Electronics', 'Environmental', 'SensorPro', 29.99, 19.50, 130, 22, true),
    (92, 'FURN021', 'Magazine Rack', 'Wall-mounted magazine rack', 'Furniture', 'Storage', 'OfficePro', 34.99, 22.75, 95, 15, true),
    (93, 'FURN022', 'Plant Stand', 'Indoor plant stand set', 'Furniture', 'Decor', 'GreenSpace', 49.99, 32.50, 75, 12, true),
    (94, 'SUPP031', 'Magnifying Glass', 'Desktop magnifying glass', 'Office Supplies', 'Tools', 'ViewTech', 16.99, 11.05, 140, 22, true),
    (95, 'SUPP032', 'Stamp Pad Set', 'Ink stamp pad set of 3', 'Office Supplies', 'Stamps', 'StampIt', 11.99, 7.80, 200, 32, true),
    (96, 'SUPP033', 'Date Stamp', 'Self-inking date stamp', 'Office Supplies', 'Stamps', 'StampIt', 24.99, 16.25, 110, 18, true),
    (97, 'ELEC028', 'Battery Charger AA/AAA', 'Smart battery charger', 'Electronics', 'Power', 'ChargePlus', 34.99, 22.75, 120, 20, true),
    (98, 'ELEC029', 'Batteries AA 48pk', 'Alkaline AA batteries', 'Electronics', 'Power', 'PowerCell', 29.99, 19.50, 250, 40, true),
    (99, 'ELEC030', 'Batteries AAA 48pk', 'Alkaline AAA batteries', 'Electronics', 'Power', 'PowerCell', 29.99, 19.50, 250, 40, true),
    (100, 'SUPP034', 'First Aid Kit', 'Office first aid kit 100 pieces', 'Office Supplies', 'Safety', 'SafetyCo', 39.99, 26.00, 85, 14, true);

-- PostgreSQL uses SERIAL, no need to unset identity

-- 100 products inserted successfully.
-- PostgreSQL compatible

-- =============================================
-- SUPPLIERS DATA (20 suppliers)
-- =============================================
-- Inserting suppliers...

-- PostgreSQL uses SERIAL, no need to set identity

INSERT INTO suppliers (supplier_id, supplier_code, company_name, contact_name, email, phone, address, city, state, zip_code, country, payment_terms, is_active)
VALUES 
    (1, 'SUPP001', 'TechDistributors Inc', 'Michael Chen', 'michael@techdist.com', '555-8001', '100 Supplier Rd', 'Seattle', 'WA', '98101', 'USA', 'Net 45', true),
    (2, 'SUPP002', 'Furniture Wholesale Co', 'Sarah Johnson', 'sarah@furnwholesale.com', '555-8002', '200 Wholesale Ave', 'Grand Rapids', 'MI', '49501', 'USA', 'Net 30', true),
    (3, 'SUPP003', 'Office Supply Masters', 'David Lee', 'david@officemastersupply.com', '555-8003', '300 Supply St', 'Atlanta', 'GA', '30301', 'USA', 'Net 30', true),
    (4, 'SUPP004', 'Network Equipment Pro', 'Lisa Wang', 'lisa@netequippro.com', '555-8004', '400 Network Ln', 'San Jose', 'CA', '95101', 'USA', 'Net 45', true),
    (5, 'SUPP005', 'Print Solutions LLC', 'Robert Martinez', 'robert@printsol.com', '555-8005', '500 Print Pkwy', 'Rochester', 'NY', '14600', 'USA', 'Net 30', true),
    (6, 'SUPP006', 'Electronics Direct', 'Jennifer Taylor', 'jennifer@electronicsdirect.com', '555-8006', '600 Electronics Blvd', 'Austin', 'TX', '78701', 'USA', 'Net 45', true),
    (7, 'SUPP007', 'Global Office Supply', 'Thomas Brown', 'thomas@globaloffice.com', '555-8007', '700 Global Way', 'Chicago', 'IL', '60601', 'USA', 'Net 30', true),
    (8, 'SUPP008', 'Premium Tech Imports', 'Amanda Garcia', 'amanda@premiumtech.com', '555-8008', '800 Import Dr', 'Los Angeles', 'CA', '90001', 'USA', 'Net 60', true),
    (9, 'SUPP009', 'Furniture Factory Direct', 'Christopher Wilson', 'chris@furnfactory.com', '555-8009', '900 Factory Rd', 'High Point', 'NC', '27260', 'USA', 'Net 45', true),
    (10, 'SUPP010', 'Stationery Warehouse', 'Patricia Moore', 'patricia@stationerywarehouse.com', '555-8010', '1000 Warehouse Ln', 'Memphis', 'TN', '37501', 'USA', 'Net 30', true),
    (11, 'SUPP011', 'Network Gear Distributors', 'James Rodriguez', 'james@netgeardist.com', '555-8011', '1100 Gear Ave', 'Denver', 'CO', '80201', 'USA', 'Net 45', true),
    (12, 'SUPP012', 'Ink & Toner Depot', 'Maria Lopez', 'maria@inktoner.com', '555-8012', '1200 Depot St', 'Phoenix', 'AZ', '85001', 'USA', 'Net 30', true),
    (13, 'SUPP013', 'Business Furniture Group', 'Daniel Kim', 'daniel@bizfurn.com', '555-8013', '1300 Business Blvd', 'Philadelphia', 'PA', '19101', 'USA', 'Net 45', true),
    (14, 'SUPP014', 'Tech Accessories Plus', 'Michelle White', 'michelle@techaccessories.com', '555-8014', '1400 Accessory Pkwy', 'San Diego', 'CA', '92101', 'USA', 'Net 30', true),
    (15, 'SUPP015', 'Storage Solutions Inc', 'Kevin Anderson', 'kevin@storagesol.com', '555-8015', '1500 Storage Way', 'Dallas', 'TX', '75201', 'USA', 'Net 30', true),
    (16, 'SUPP016', 'Wireless Systems Corp', 'Laura Martinez', 'laura@wirelesssys.com', '555-8016', '1600 Wireless Ln', 'Boston', 'MA', '02101', 'USA', 'Net 45', true),
    (17, 'SUPP017', 'Office Essentials Depot', 'Brian Clark', 'brian@officeessentials.com', '555-8017', '1700 Essentials Dr', 'Detroit', 'MI', '48201', 'USA', 'Net 30', true),
    (18, 'SUPP018', 'Computer Components LLC', 'Susan Lee', 'susan@compcomponents.com', '555-8018', '1800 Component Rd', 'Portland', 'OR', '97201', 'USA', 'Net 60', true),
    (19, 'SUPP019', 'Printing Supplies Pro', 'Mark Thompson', 'mark@printsuppliespro.com', '555-8019', '1900 Printing Ave', 'Minneapolis', 'MN', '55401', 'USA', 'Net 30', true),
    (20, 'SUPP020', 'Budget Office Supply', 'Nancy Davis', 'nancy@budgetoffice.com', '555-8020', '2000 Budget Blvd', 'Tampa', 'FL', '33601', 'USA', 'Net 15', true);

-- PostgreSQL uses SERIAL, no need to unset identity

-- 20 suppliers inserted successfully.
-- PostgreSQL compatible

-- =============================================
-- USERS DATA (10 users with plaintext passwords)
-- =============================================
-- Inserting users...

-- SECURITY ISSUE: Passwords stored in plaintext!
INSERT INTO users (username, password, full_name, email, role, department, is_active)
VALUES 
    ('admin', 'admin123', 'System Administrator', 'admin@salesorderdb.com', 'ADMIN', 'IT', true),
    ('manager', 'manager123', 'Sales Manager', 'manager@salesorderdb.com', 'MANAGER', 'Sales', true),
    ('sales1', 'sales123', 'John Sales Rep', 'john.sales@salesorderdb.com', 'SALES', 'Sales', true),
    ('sales2', 'sales456', 'Mary Sales Rep', 'mary.sales@salesorderdb.com', 'SALES', 'Sales', true),
    ('warehouse', 'warehouse123', 'Warehouse Manager', 'warehouse@salesorderdb.com', 'WAREHOUSE', 'Operations', true),
    ('accounting', 'accounting123', 'Accountant', 'accounting@salesorderdb.com', 'ACCOUNTING', 'Finance', true),
    ('support', 'support123', 'Support Staff', 'support@salesorderdb.com', 'SUPPORT', 'Customer Service', true),
    ('purchasing', 'purchasing123', 'Purchasing Agent', 'purchasing@salesorderdb.com', 'PURCHASING', 'Procurement', true),
    ('inventory', 'inventory123', 'Inventory Clerk', 'inventory@salesorderdb.com', 'INVENTORY', 'Operations', true),
    ('guest', 'guest', 'Guest User', 'guest@salesorderdb.com', 'GUEST', 'General', true);

-- 10 users inserted successfully (WARNING: plaintext passwords!).
-- PostgreSQL compatible

-- ==============================================
-- Sample data insertion completed successfully!
-- ==============================================
-- Summary:
-- - 50 Customers
-- - 100 Products
-- - 20 Suppliers
-- - 10 Users (plaintext passwords)
-- ==============================================
-- Ready to insert sales orders data...
-- Run 03_sample_orders.sql next
-- PostgreSQL compatible
