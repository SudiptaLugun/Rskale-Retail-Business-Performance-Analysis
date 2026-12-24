
CREATE TABLE retail_transactions (
    transaction_id VARCHAR(50),
    order_date DATE,
    customer_id VARCHAR(50),
    customer_name VARCHAR(150),
    product_id VARCHAR(50),
    product_name VARCHAR(200),
    category VARCHAR(100),
    store_id VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    region VARCHAR(100),
    sales_channel VARCHAR(100),
    payment_method VARCHAR(100),
    quantity INTEGER,
    unit_price NUMERIC(12,2),
    discount_percent NUMERIC(5,2),
    order_status VARCHAR(100),
    shipping_cost NUMERIC(12,2),
    sales_representative VARCHAR(150),
    customer_rating NUMERIC(3,1)
);

ALTER DATABASE "Rskale_Retail_Analysis" SET datestyle TO 'DMY';

CREATE TABLE retail_customers (
    customer_id VARCHAR(50),
    customer_name VARCHAR(150),
    email VARCHAR(200),
    phone VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    customer_segment VARCHAR(100),
    signup_date DATE
);


CREATE TABLE retail_products (
    product_id VARCHAR(50),
    product_name VARCHAR(200),
    category VARCHAR(100),
    subcategory VARCHAR(100),
    unit_cost NUMERIC(12,2),
    list_price NUMERIC(12,2)
);

ALTER TABLE public.retail_products
ALTER COLUMN list_price TYPE TEXT,
ALTER COLUMN unit_cost TYPE TEXT;


CREATE TABLE retail_stores (
    store_id VARCHAR(50),
    store_name VARCHAR(150),
    city VARCHAR(100),
    state VARCHAR(100),
    region VARCHAR(100),
    store_type VARCHAR(100)
);

ALTER TABLE retail_transactions RENAME TO fact_transactions;
ALTER TABLE retail_customers RENAME TO dim_customers;
ALTER TABLE retail_products RENAME TO dim_products;
ALTER TABLE retail_stores RENAME TO dim_stores;

