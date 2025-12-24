CREATE TYPE order_size_option AS ENUM (
    'small',
    'medium',
    'large'
);

CREATE TABLE IF NOT EXISTS order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    menu_item_id INT NOT NULL,
    customer_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL,
    size_option order_size_option,
    customizations TEXT,
    special_instructions TEXT,
    item_status VARCHAR(20) DEFAULT 'pending'
        CHECK (item_status IN ('pending', 'preparing', 'ready', 'served', 'cancelled')),
    line_total DECIMAL(10,2) NOT NULL GENERATED ALWAYS AS (quantity * unit_price) STORED,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (menu_item_id) REFERENCES menu_items(item_id) ON DELETE RESTRICT,
    FOREIGN KEY (customer_id) REFERENCES Customers(Id) ON DELETE RESTRICT
);