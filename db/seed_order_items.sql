INSERT INTO order_items (
    order_id, 
    menu_item_id, 
    customer_id, 
    quantity, 
    unit_price, 
    size_option, 
    customizations, 
    special_instructions, 
    item_status
) VALUES 
-- Items for Order 1 (Customer 1)
(1, 5, 1, 2, 12.50, 'medium', 'Extra cheese', NULL, 'served'),
(1, 12, 1, 1, 4.00, 'large', 'No ice', 'Hurry please', 'served'),

-- Items for Order 2 (Customer 1)
(2, 22, 1, 1, 15.00, 'large', 'Medium rare', NULL, 'pending'),

-- Items for Order 3 (Customer 2)
(3, 8, 2, 3, 5.00, 'small', NULL, 'Separate bags', 'preparing'),

-- Items for Order 4 (Customer 2)
(4, 41, 2, 1, 22.00, 'medium', 'Gluten free crust', NULL, 'ready'),
(4, 15, 2, 2, 3.50, 'small', NULL, NULL, 'ready'),

-- Items for Order 5 (Customer 3)
(5, 10, 3, 1, 18.00, 'large', 'No peanuts', 'Severe allergy!', 'cancelled'),

-- Items for Order 6 (Customer 4)
(6, 3, 4, 2, 8.50, 'medium', 'Add bacon', NULL, 'preparing'),

-- Items for Order 7 (Customer 4)
(7, 30, 4, 4, 25.00, 'large', 'Chef special sauce', 'Birthday message on plate', 'served'),
(7, 18, 4, 1, 10.00, 'medium', NULL, NULL, 'served'),

-- Items for Order 8 (Customer 5)
(8, 7, 5, 1, 12.00, 'medium', NULL, NULL, 'pending'),

-- Items for Order 9 (Customer 5)
(9, 35, 5, 2, 14.50, 'large', 'Extra spicy', NULL, 'served'),

-- Items for Order 10 (Customer 5)
(10, 2, 5, 1, 9.99, 'small', NULL, 'No onions', 'ready');