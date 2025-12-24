CREATE TABLE IF NOT EXISTS Reservations (
    reservation_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    reservation_number VARCHAR(50) UNIQUE NOT NULL,
    party_size INT NOT NULL CHECK (party_size > 0),
    reservation_date DATE NOT NULL,
    reservation_time TIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'confirmed', 'seated', 'completed', 'cancelled', 'no-show')),
    table_number VARCHAR(10),
    special_requests TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (customer_id) REFERENCES Customers(Id) ON DELETE RESTRICT
);

-- Create indexes for performance
CREATE INDEX idx_reservations_customer_id ON Reservations(customer_id);
CREATE INDEX idx_reservations_date ON Reservations(reservation_date);
CREATE INDEX idx_reservations_status ON Reservations(status);