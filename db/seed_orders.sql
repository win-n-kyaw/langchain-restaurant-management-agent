INSERT INTO orders (
    customer_id, 
    order_number, 
    order_status, 
    order_type, 
    table_number, 
    subtotal, 
    tax_amount, 
    discount_amount, 
    total_amount, 
    special_instructions, 
    ordered_at
) VALUES 
-- Customer 1
(1, 'ORD-1001', 'delivered', 'delivery', NULL, 45.00, 4.50, 5.00, 44.50, 'Leave at the front door', '2025-12-20 18:30:00'),
(1, 'ORD-1002', 'pending', 'dine-in', 'T-12', 25.50, 2.55, 0.00, 28.05, NULL, CURRENT_TIMESTAMP),

-- Customer 2
(2, 'ORD-1003', 'confirmed', 'takeout', NULL, 15.00, 1.50, 0.00, 16.50, 'Extra napkins please', '2025-12-21 12:15:00'),
(2, 'ORD-1004', 'ready', 'takeout', NULL, 32.00, 3.20, 2.00, 33.20, NULL, '2025-12-22 09:00:00'),

-- Customer 3
(3, 'ORD-1005', 'cancelled', 'dine-in', 'T-5', 60.00, 6.00, 0.00, 66.00, 'Allergy: Peanuts', '2025-12-21 19:45:00'),

-- Customer 4
(4, 'ORD-1006', 'preparing', 'delivery', NULL, 22.50, 2.25, 0.00, 24.75, 'Gate code 1234', CURRENT_TIMESTAMP),
(4, 'ORD-1007', 'delivered', 'dine-in', 'T-1', 110.00, 11.00, 10.00, 111.00, 'Birthday celebration', '2025-12-19 20:00:00'),

-- Customer 5
(5, 'ORD-1008', 'pending', 'dine-in', 'T-8', 18.75, 1.88, 0.00, 20.63, NULL, CURRENT_TIMESTAMP),
(5, 'ORD-1009', 'delivered', 'delivery', NULL, 55.20, 5.52, 5.00, 55.72, 'Ring doorbell twice', '2025-12-21 21:10:00'),
(5, 'ORD-1010', 'ready', 'takeout', NULL, 9.99, 1.00, 0.00, 10.99, 'No onions', CURRENT_TIMESTAMP);