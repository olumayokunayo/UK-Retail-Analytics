-- ==========================
-- CUSTOMERS TABLE
-- ==========================

CREATE TABLE customers (

    customer_id VARCHAR(10) PRIMARY KEY,

    first_name VARCHAR(50),

    last_name VARCHAR(50),

    gender VARCHAR(20),

    date_of_birth DATE,

    email VARCHAR(100),

    phone VARCHAR(30),

    city VARCHAR(50),

    region VARCHAR(50),

    postcode VARCHAR(15),

    join_date DATE,

    loyalty_tier VARCHAR(20)

);



-- ==========================
-- PRODUCTS TABLE
-- ==========================

CREATE TABLE products (

    product_id VARCHAR(10) PRIMARY KEY,

    product_name VARCHAR(100),

    category VARCHAR(50),

    subcategory VARCHAR(50),

    brand VARCHAR(50),

    supplier VARCHAR(100),

    cost_price DECIMAL(10,2),

    selling_price DECIMAL(10,2)

);



-- ==========================
-- STORES TABLE
-- ==========================

CREATE TABLE stores (

    store_id VARCHAR(10) PRIMARY KEY,

    store_name VARCHAR(100),

    city VARCHAR(50),

    region VARCHAR(50),

    store_type VARCHAR(50),

    opening_date DATE

);



-- ==========================
-- SALES REPS TABLE
-- ==========================

CREATE TABLE sales_reps (

    sales_rep_id VARCHAR(10) PRIMARY KEY,

    full_name VARCHAR(100),

    region VARCHAR(50),

    hire_date DATE

);



-- ==========================
-- ORDERS TABLE
-- ==========================

CREATE TABLE orders (

    order_id VARCHAR(10) PRIMARY KEY,

    customer_id VARCHAR(10),

    store_id VARCHAR(10),

    sales_rep_id VARCHAR(10),

    order_date DATE,

    payment_method VARCHAR(50),

    delivery_method VARCHAR(50),

    order_status VARCHAR(30),


    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id),


    FOREIGN KEY(store_id)
    REFERENCES stores(store_id),


    FOREIGN KEY(sales_rep_id)
    REFERENCES sales_reps(sales_rep_id)

);



-- ==========================
-- ORDER ITEMS TABLE
-- ==========================

CREATE TABLE order_items (

    order_item_id INT PRIMARY KEY,

    order_id VARCHAR(10),

    product_id VARCHAR(10),

    quantity INT,

    discount DECIMAL(5,2),

    sales_amount DECIMAL(10,2),

    profit DECIMAL(10,2),


    FOREIGN KEY(order_id)
    REFERENCES orders(order_id),


    FOREIGN KEY(product_id)
    REFERENCES products(product_id)

);



-- ==========================
-- RETURNS TABLE
-- ==========================

CREATE TABLE returns (

    return_id VARCHAR(10) PRIMARY KEY,

    order_id VARCHAR(10),

    return_date DATE,

    reason VARCHAR(100),


    FOREIGN KEY(order_id)
    REFERENCES orders(order_id)

);