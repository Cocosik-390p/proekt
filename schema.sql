
DROP TABLE IF EXISTS supplies CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS games CASCADE;
DROP TABLE IF EXISTS clients CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

-- 1. Сотрудники
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL
);

-- 2. Покупатели
CREATE TABLE clients (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    card_number VARCHAR(20) UNIQUE NOT NULL
);

-- 3. Настольные игры
CREATE TABLE games (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price > 0),
    stock_qty INT NOT NULL CHECK (stock_qty >= 0)
);

-- 4. Поставщики
CREATE TABLE suppliers (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_info VARCHAR(150)
);

-- 5. Заказы
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    client_id INT REFERENCES clients(id),
    employee_id INT NOT NULL REFERENCES employees(id),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    status VARCHAR(30) NOT NULL
);

-- 6. Позиции заказа (связующая таблица M:N)
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(id),
    game_id INT NOT NULL REFERENCES games(id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0)
);

-- 7. Поставки
CREATE TABLE supplies (
    id SERIAL PRIMARY KEY,
    supplier_id INT NOT NULL REFERENCES suppliers(id),
    game_id INT NOT NULL REFERENCES games(id),
    quantity INT NOT NULL CHECK (quantity > 0),
    supply_date DATE NOT NULL
);

SELECT 'employees', COUNT(*) FROM employees UNION ALL
SELECT 'clients', COUNT(*) FROM clients UNION ALL
SELECT 'games', COUNT(*) FROM games UNION ALL
SELECT 'suppliers', COUNT(*) FROM suppliers UNION ALL
SELECT 'orders', COUNT(*) FROM orders UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items UNION ALL
SELECT 'supplies', COUNT(*) FROM supplies;