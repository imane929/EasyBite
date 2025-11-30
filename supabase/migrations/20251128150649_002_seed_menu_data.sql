/*
  # Seed EasyBite Menu Data

  This migration populates the restaurant database with sample menu categories and items.

  1. Menu Categories
    - Appetizers
    - Main Courses
    - Desserts
    - Beverages

  2. Menu Items
    - Various dishes with descriptions, prices, and dietary information
    - All items are marked as available
    - Images use Pexels stock photo URLs

  3. Restaurant Settings
    - Basic configuration data for the restaurant
*/

-- Insert menu categories
INSERT INTO menu_categories (name, description, display_order)
VALUES 
  ('Appetizers', 'Start your meal with our delicious starters', 1),
  ('Main Courses', 'Our signature dishes and specialties', 2),
  ('Desserts', 'Sweet treats to finish your meal', 3),
  ('Beverages', 'Drinks and refreshments', 4)
ON CONFLICT (name) DO NOTHING;

-- Insert menu items
INSERT INTO menu_items (category_id, name, description, price, image_url, available, vegetarian, spicy_level)
SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Appetizers' LIMIT 1),
  'Bruschetta',
  'Toasted bread with tomatoes, garlic, and basil',
  8.99,
  'https://images.pexels.com/photos/3915857/pexels-photo-3915857.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Bruschetta')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Appetizers' LIMIT 1),
  'Mozzarella Sticks',
  'Crispy fried mozzarella served with marinara sauce',
  7.99,
  'https://images.pexels.com/photos/821365/pexels-photo-821365.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Mozzarella Sticks')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Appetizers' LIMIT 1),
  'Calamari Rings',
  'Tender squid rings lightly fried and seasoned',
  9.99,
  'https://images.pexels.com/photos/1092730/pexels-photo-1092730.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  false,
  1
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Calamari Rings')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Appetizers' LIMIT 1),
  'Spring Rolls',
  'Fresh vegetables wrapped in crispy rice paper',
  6.99,
  'https://images.pexels.com/photos/3026808/pexels-photo-3026808.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  1
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Spring Rolls')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Main Courses' LIMIT 1),
  'Grilled Salmon',
  'Atlantic salmon fillet with lemon butter sauce and seasonal vegetables',
  24.99,
  'https://images.pexels.com/photos/1092730/pexels-photo-1092730.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  false,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Grilled Salmon')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Main Courses' LIMIT 1),
  'Margherita Pizza',
  'Fresh mozzarella, tomatoes, basil, and olive oil on thin crust',
  14.99,
  'https://www.pexels.com/photo/freshly-baked-margherita-pizza-on-table-28945103/',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Margherita Pizza')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Main Courses' LIMIT 1),
  'Beef Tenderloin',
  'Premium cut with mushroom sauce and garlic mashed potatoes',
  32.99,
  'https://images.pexels.com/photos/1092730/pexels-photo-1092730.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  false,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Beef Tenderloin')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Main Courses' LIMIT 1),
  'Spicy Thai Curry',
  'Chicken with red curry, coconut milk, and fresh herbs',
  16.99,
  'https://images.pexels.com/photos/3915857/pexels-photo-3915857.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  false,
  3
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Spicy Thai Curry')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Main Courses' LIMIT 1),
  'Vegetarian Lasagna',
  'Layers of pasta, ricotta, spinach, and tomato sauce',
  15.99,
  'https://images.pexels.com/photos/821365/pexels-photo-821365.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Vegetarian Lasagna')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Main Courses' LIMIT 1),
  'Kung Pao Shrimp',
  'Shrimp with peanuts, vegetables, and spicy sauce over rice',
  18.99,
  'https://images.pexels.com/photos/3026808/pexels-photo-3026808.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  false,
  2
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Kung Pao Shrimp')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Desserts' LIMIT 1),
  'Chocolate Lava Cake',
  'Warm chocolate cake with a melting center, served with vanilla ice cream',
  8.99,
  'https://images.pexels.com/photos/2097090/pexels-photo-2097090.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Chocolate Lava Cake')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Desserts' LIMIT 1),
  'Tiramisu',
  'Classic Italian dessert with layers of espresso and mascarpone',
  7.99,
  'https://images.pexels.com/photos/1092730/pexels-photo-1092730.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Tiramisu')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Desserts' LIMIT 1),
  'Cheesecake',
  'New York style cheesecake with strawberry topping',
  8.99,
  'https://images.pexels.com/photos/821365/pexels-photo-821365.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Cheesecake')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Desserts' LIMIT 1),
  'Panna Cotta',
  'Silky Italian custard with berry compote',
  7.99,
  'https://images.pexels.com/photos/3915857/pexels-photo-3915857.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Panna Cotta')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Beverages' LIMIT 1),
  'Fresh Orange Juice',
  'Freshly squeezed orange juice',
  4.99,
  'https://images.pexels.com/photos/3873617/pexels-photo-3873617.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Fresh Orange Juice')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Beverages' LIMIT 1),
  'Iced Tea',
  'Refreshing iced tea with lemon',
  3.99,
  'https://images.pexels.com/photos/2954661/pexels-photo-2954661.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Iced Tea')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Beverages' LIMIT 1),
  'Coffee',
  'Freshly brewed espresso or americano',
  3.49,
  'https://images.pexels.com/photos/312418/pexels-photo-312418.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'Coffee')

UNION ALL

SELECT 
  (SELECT id FROM menu_categories WHERE name = 'Beverages' LIMIT 1),
  'House Wine',
  'Selection of red or white wine',
  6.99,
  'https://images.pexels.com/photos/4551832/pexels-photo-4551832.jpeg?auto=compress&cs=tinysrgb&w=600',
  true,
  true,
  0
WHERE NOT EXISTS (SELECT 1 FROM menu_items WHERE name = 'House Wine');

-- Insert restaurant settings
INSERT INTO restaurant_settings (key, value)
VALUES
  ('restaurant_name', 'EasyBite'),
  ('phone', '(555) 123-4567'),
  ('email', 'hello@easybite.com'),
  ('address', '123 Food Street, Restaurant District, City 12345'),
  ('opening_hours', 'Mon-Thu: 11am - 10pm, Fri-Sun: 11am - 11pm'),
  ('cuisine_type', 'International')
ON CONFLICT (key) DO NOTHING;
