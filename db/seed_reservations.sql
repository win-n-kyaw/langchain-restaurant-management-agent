INSERT INTO Reservations (
    customer_id, 
    reservation_number, 
    party_size, 
    reservation_date, 
    reservation_time, 
    status, 
    table_number, 
    special_requests
) VALUES 
-- Past/Completed Reservations
(1, generate_reservation_number(), 2, '2025-12-15', '18:30:00', 'completed', 'T-1', 'Window seat preferred'),
(2, generate_reservation_number(), 4, '2025-12-16', '19:00:00', 'no-show', 'T-5', NULL),

-- Today's Reservations (Assuming today is Dec 22, 2025)
(3, generate_reservation_number(), 6, '2025-12-22', '13:00:00', 'seated', 'T-10', 'Birthday celebration - bringing a cake'),
(4, generate_reservation_number(), 2, '2025-12-22', '20:15:00', 'confirmed', 'T-2', 'Anniversary'),

-- Future Reservations
(5, generate_reservation_number(), 3, '2025-12-23', '12:00:00', 'pending', NULL, 'High chair needed'),
(6, generate_reservation_number(), 8, '2025-12-24', '18:00:00', 'confirmed', 'T-VIP', 'Christmas Eve dinner'),
(7, generate_reservation_number(), 4, '2025-12-25', '19:30:00', 'cancelled', NULL, 'Changed plans');