-- Top-level categories (parent_category_id IS NULL)
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Italian', 'Authentic Italian cuisine including pasta, pizza, and regional dishes.', 1, NULL),
('Asian', 'Diverse Asian flavors from China, Japan, Thailand, and more.', 2, NULL),
('American', 'Classic American comfort food, burgers, BBQ, and diner staples.', 3, NULL),
('Mexican', 'Bold Mexican flavors with tacos, enchiladas, and fresh salsas.', 4, NULL),
('Fine Dining', 'Upscale dining experiences with gourmet menus and wine pairings.', 5, NULL),
('Fast Food', 'Quick-service meals for on-the-go customers.', 6, NULL),
('Beverages', 'Specialty drinks, coffee, and bars.', 7, NULL),
('Desserts', 'Sweet treats and pastries.', 8, NULL);

-- Subcategories under Italian (parent_category_id = 1)
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Pasta', 'Handmade pasta dishes like carbonara and bolognese.', 1, 1),
('Pizza', 'Wood-fired pizzas with classic and gourmet toppings.', 2, 1),
('Seafood', 'Italian-style seafood risottos and grilled fish.', 3, 1),
('Regional', 'Specialties from Tuscany, Sicily, and Rome.', 4, 1);

-- Subcategories under Asian (parent_category_id = 2)
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Chinese', 'Stir-fries, dim sum, and regional Chinese favorites.', 1, 2),
('Japanese', 'Sushi, ramen, and tempura.', 2, 2),
('Thai', 'Spicy curries, pad Thai, and fresh salads.', 3, 2),
('Indian', 'Curries, tandoori, and naan breads.', 4, 2);

-- Subcategories under American (parent_category_id = 3)
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Burgers', 'Juicy burgers with gourmet and classic options.', 1, 3),
('BBQ', 'Slow-smoked ribs, brisket, and southern sides.', 2, 3),
('Diner', 'All-day breakfast, milkshakes, and comfort classics.', 3, 3);

-- Subcategories under Mexican (parent_category_id = 4)
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Tacos', 'Street-style tacos with varied fillings.', 1, 4),
('Burritos', 'Hearty burritos and burrito bowls.', 2, 4),
('Seafood', 'Ceviche and shrimp tacos.', 3, 4);

-- Subcategories under Fine Dining (parent_category_id = 5)
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Steakhouse', 'Prime cuts aged and grilled to perfection.', 1, 5),
('French', 'Refined French techniques and sauces.', 2, 5),
('Fusion', 'Creative blends of global cuisines.', 3, 5);

-- Subcategories under Fast Food (parent_category_id = 6)
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Burgers', 'Quick burgers and fries.', 1, 6),
('Chicken', 'Fried chicken sandwiches and tenders.', 2, 6),
('Pizza', 'Fast pizza slices and personal pies.', 3, 6);

-- Subcategories under Beverages (parent_category_id = 7)
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Coffee', 'Espresso, lattes, and pour-overs.', 1, 7),
('Bar', 'Cocktails, craft beers, and spirits.', 2, 7),
('Juice', 'Fresh smoothies and pressed juices.', 3, 7);

-- Subcategories under Desserts (parent_category_id = 8)
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Cakes', 'Layer cakes, cheesecakes, and tortes.', 1, 8),
('Ice Cream', 'Scooped ice creams and gelato.', 2, 8),
('Pastries', 'Croissants, eclairs, and macarons.', 3, 8);

-- Additional top-level for depth testing
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Vegetarian', 'Plant-based dishes and vegan options.', 9, NULL),
('Gluten-Free', 'Allergy-friendly menus without gluten.', 10, NULL);

-- Deeper nesting: Vegetarian subcats, and a chain under Gluten-Free
INSERT INTO categories (name, description, display_order, parent_category_id) VALUES
('Vegan', '100% plant-based no animal products.', 1, (SELECT category_id FROM categories WHERE name = 'Vegetarian')),
('Salads', 'Fresh green salads and bowls.', 2, (SELECT category_id FROM categories WHERE name = 'Vegetarian')),
('GF Pizza', 'Gluten-free crust pizzas.', 1, (SELECT category_id FROM categories WHERE name = 'Gluten-Free')),
('GF Pasta', 'Gluten-free pasta alternatives.', 2, (SELECT category_id FROM categories WHERE name = 'Gluten-Free'));
