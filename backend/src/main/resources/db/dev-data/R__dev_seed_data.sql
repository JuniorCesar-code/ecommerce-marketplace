-- Testdaten NUR für lokale Entwicklung (Profil "dev").
-- Wird bei Änderungen automatisch neu ausgeführt.
-- Beispieldaten (Produkte, Kategorien, ...) hier ergänzen,
-- sobald die Tabellen existieren (ab Sprint 3).
-- Sample categories for local testing
INSERT INTO categories (name, description) VALUES
                                               ('Electronics', 'Phones, laptops and accessories'),
                                               ('Clothing', 'Shirts, trousers and shoes'),
                                               ('Books', 'Novels, textbooks and comics'),
                                               ('Home & Kitchen', 'Furniture, cookware and decoration')
    ON CONFLICT (name) DO NOTHING;

-- Sample products for local testing (category is found by its name)
INSERT INTO products (name, description, price, stock_quantity, category_id)
SELECT v.name, v.description, v.price, v.stock, c.id
FROM (VALUES
          ('Laptop Pro 14', 'Lightweight laptop with 16 GB RAM', 1299.00, 10, 'Electronics'),
          ('Gaming Laptop', 'Powerful laptop for games', 1599.00, 5, 'Electronics'),
          ('Smartphone X', 'Phone with a great camera', 799.00, 20, 'Electronics'),
          ('Wireless Headphones', 'Noise cancelling headphones', 149.99, 30, 'Electronics'),
          ('Cotton T-Shirt', 'Soft basic t-shirt', 19.99, 50, 'Clothing'),
          ('Running Shoes', 'Light shoes for running', 89.90, 25, 'Clothing'),
          ('Java for Beginners', 'Learn Java step by step', 34.90, 15, 'Books'),
          ('Laptop Stand', 'Wooden stand for your laptop', 39.90, 40, 'Home & Kitchen')
     ) AS v(name, description, price, stock, category_name)
         JOIN categories c ON c.name = v.category_name
WHERE NOT EXISTS (SELECT 1 FROM products p WHERE p.name = v.name);