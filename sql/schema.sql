CREATE DATABASE supply_chain_analytics;
USE supply_chain_analytics;
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    country VARCHAR(50),
    reliability_score INT
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
);
CREATE TABLE supply_chain_events (
    event_id INT PRIMARY KEY,
    supplier_id INT,
    product_id INT,
    delay_days INT,
    transportation_mode VARCHAR(30),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE sales_demand (
    demand_id INT PRIMARY KEY,
    product_id INT,
    month VARCHAR(20),
    demand_units INT,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE risk_scores (
    risk_id INT PRIMARY KEY,
    supplier_id INT,
    risk_level VARCHAR(20),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);
