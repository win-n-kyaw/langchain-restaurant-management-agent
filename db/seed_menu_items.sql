-- Italian menu items (category_id = 1)
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_featured, cost_of_goods, image_url, display_order) VALUES
('Margherita Pizza', 'Classic Neapolitan pizza with San Marzano tomatoes, fresh mozzarella, and basil.', 1, 12.99, 15, 850, 'none', TRUE, 4.50, '/images/margherita.jpg', 1),
('Spaghetti Carbonara', 'Creamy pasta with guanciale, pecorino romano, eggs, and black pepper.', 1, 14.99, 20, 750, 'none', FALSE, 5.20, '/images/carbonara.jpg', 2),
('Fettuccine Alfredo', 'Rich fettuccine in parmesan cream sauce with grilled chicken.', 2, 16.50, 18, 950, 'none', TRUE, 6.00, '/images/alfredo.jpg', 1),
('Penne Arrabbiata', 'Spicy penne pasta with garlic, chili flakes, and San Marzano tomatoes.', 2, 13.99, 12, 650, 'hot', FALSE, 4.00, '/images/arrabbiata.jpg', 3);

-- Asian menu items (category_id = 2)
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_featured, cost_of_goods, image_url, display_order) VALUES
('Pad Thai', 'Stir-fried rice noodles with shrimp, tofu, peanuts, and tamarind sauce.', 6, 15.99, 12, 800, 'mild', TRUE, 5.80, '/images/padthai.jpg', 1), -- Thai subcategory
('California Roll', 'Crab, avocado, and cucumber sushi roll with sesame seeds.', 5, 9.99, 8, 350, 'none', FALSE, 3.20, '/images/california-roll.jpg', 1), -- Japanese
('General Tso Chicken', 'Crispy chicken in sweet-spicy sauce with broccoli.', 5, 14.50, 15, 900, 'medium', TRUE, 5.50, '/images/generaltso.jpg', 1), -- Chinese
('Chicken Tikka Masala', 'Tender chicken in creamy tomato curry with basmati rice.', 6, 17.99, 20, 850, 'medium', FALSE, 6.75, '/images/tikkamasala.jpg', 2);

-- American menu items (category_id = 3)
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_featured, cost_of_goods, image_url, display_order) VALUES
('Classic Cheeseburger', '1/2 lb beef patty, cheddar, lettuce, tomato, special sauce.', 7, 11.99, 10, 750, 'none', TRUE, 4.25, '/images/cheeseburger.jpg', 1), -- Burgers
('Baby Back Ribs', 'Slow-smoked ribs with house BBQ sauce and coleslaw.', 8, 24.99, 25, 1200, 'mild', TRUE, 9.50, '/images/ribs.jpg', 1), -- BBQ
('All-American Breakfast', 'Two eggs, bacon, sausage, pancakes, and hashbrowns.', 9, 13.99, 15, 1100, 'none', FALSE, 5.00, '/images/breakfast.jpg', 1);

-- Mexican menu items (category_id = 4)
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_featured, cost_of_goods, image_url, display_order) VALUES
('Carne Asada Tacos', 'Grilled steak tacos with cilantro, onion, and lime.', 10, 14.99, 10, 650, 'medium', TRUE, 5.25, '/images/carne-asada.jpg', 1),
('Chicken Burrito Bowl', 'Rice, black beans, grilled chicken, salsa, guacamole.', 11, 12.99, 8, 700, 'mild', FALSE, 4.75, '/images/burrito-bowl.jpg', 1),
('Shrimp Ceviche', 'Fresh shrimp cured in lime juice with cucumber and chilies.', 12, 16.99, 5, 300, 'hot', TRUE, 7.00, '/images/ceviche.jpg', 1);

-- Fine Dining items (category_id = 5)
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_featured, cost_of_goods, image_url, display_order) VALUES
('Filet Mignon', '8oz tenderloin with red wine reduction and truffle mash.', 13, 48.00, 30, 650, 'none', TRUE, 18.50, '/images/filet.jpg', 1),
('Lobster Bisque', 'Velvety lobster soup with cognac and crème fraîche.', 13, 16.00, 12, 400, 'none', FALSE, 8.00, '/images/lobsterbisque.jpg', 2);

-- Fast Food items (category_id = 6)
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_featured, cost_of_goods, image_url, display_order) VALUES
('Big Mac Combo', 'Double beef patties, special sauce, fries, and drink.', 14, 8.99, 5, 1100, 'none', TRUE, 3.25, '/images/bigmac.jpg', 1),
('Chicken Nuggets', '10 crispy nuggets with honey mustard dipping sauce.', 15, 3, 10, 450, 'none', FALSE, 1.80, '/images/nuggets.jpg', 1);

-- Beverages (category_id = 7)
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_featured, cost_of_goods, image_url, display_order) VALUES
('Espresso Martini', 'Vodka, espresso, coffee liqueur, and simple syrup.', 17, 14.00, 3, 250, 'none', TRUE, 5.50, '/images/espresso-martini.jpg', 1),
('Matcha Latte', 'Ceremonial grade matcha whisked with steamed oat milk.', 16, 6.50, 2, 180, 'none', FALSE, 2.20, '/images/matcha.jpg', 1);

-- Desserts (category_id = 8)
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_featured, cost_of_goods, image_url, display_order) VALUES
('Tiramisu', 'Ladyfingers soaked in espresso and marsala, layered with mascarpone.', 20, 9.99, 5, 450, 'none', TRUE, 3.75, '/images/tiramisu.jpg', 1),
('Chocolate Lava Cake', 'Warm chocolate cake with molten center and vanilla ice cream.', 20, 8.99, 4, 550, 'none', TRUE, 3.50, '/images/lavacake.jpg', 2);

-- Vegetarian items (category_id ~19 from previous seed)
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_featured, cost_of_goods, image_url, display_order) VALUES
('Vegan Buddha Bowl', 'Quinoa, roasted veggies, avocado, tahini dressing.', 19, 14.50, 10, 600, 'none', TRUE, 5.00, '/images/buddha-bowl.jpg', 1),
('Falafel Plate', 'Crispy chickpea patties with hummus and tabbouleh.', 19, 13.99, 8, 550, 'mild', FALSE, 4.50, '/images/falafel.jpg', 1);

-- Gluten-Free items (category_id ~20)
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_featured, cost_of_goods, image_url, display_order) VALUES
('GF Margherita Pizza', 'Cauliflower crust pizza with fresh mozzarella.', 21, 15.99, 18, 700, 'none', TRUE, 6.25, '/images/gf-pizza.jpg', 1);

-- Inactive/featured test items
INSERT INTO menu_items (name, description, category_id, base_price, prep_time_minutes, calories, spice_level, is_active, is_featured, cost_of_goods, display_order) VALUES
('Seasonal Special', 'Limited time lobster roll (currently unavailable).', 1, 22.99, 12, 650, 'none', FALSE, TRUE, 9.00, 99),
('House Salad', 'Mixed greens, cherry tomatoes, balsamic vinaigrette.', NULL, 7.99, 5, 150, 'none', TRUE, FALSE, 2.50, 1);
