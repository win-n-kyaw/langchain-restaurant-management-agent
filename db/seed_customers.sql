INSERT INTO Customers (Id, FirstName, LastName, Email, PhoneNumber, CreatedAt)
VALUES
    (1, 'Sarah', 'Johnson', 'sarah.johnson@email.com', '555-0101', '2024-01-15 10:30:00'),
    (2, 'Michael', 'Chen', 'michael.chen@email.com', '555-0102', '2024-02-20 14:45:00'),
    (3, 'Emma', 'Rodriguez', 'emma.rodriguez@email.com', '555-0103', '2024-03-10 09:15:00'),
    (4, 'James', 'Williams', 'james.williams@email.com', '555-0104', '2024-04-05 16:20:00'),
    (5, 'Olivia', 'Martinez', 'olivia.martinez@email.com', '555-0105', '2024-05-12 11:00:00');

-- Reset the sequence to continue from 6
SELECT setval('customers_id_seq', 5);