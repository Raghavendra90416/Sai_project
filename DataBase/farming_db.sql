CREATE TABLE breeds (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    description TEXT,
    image_url VARCHAR(255)
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    breed_id INT,
    product_type ENUM('live', 'meat', 'egg'),
    price DECIMAL(10, 2),
    FOREIGN KEY (breed_id) REFERENCES breeds(id)
);
