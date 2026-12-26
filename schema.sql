CREATE TABLE sales (
    invoice_id TEXT PRIMARY KEY,
    branch TEXT,
    city TEXT,
    customer_type TEXT,
    gender TEXT,
    product_line TEXT,
    unit_price NUMERIC,
    quantity INT,
    tax NUMERIC,
    total NUMERIC,
    sale_date DATE,
    sale_time TIME,
    payment TEXT,
    cogs NUMERIC,
    gross_margin_pct NUMERIC,
    gross_income NUMERIC,
    rating NUMERIC
);