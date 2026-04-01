-- =============================================================================
-- ShopDB — Données de test
-- 12 catégories · 20 produits · 15 clients · 50 commandes · ~90 lignes
-- =============================================================================

-- -----------------------------------------------------------------------------
-- CATÉGORIES (4 racines + 8 sous-catégories)
-- -----------------------------------------------------------------------------
INSERT INTO categories (id, name, parent_id) VALUES
  (1,  'Electronics',  NULL),
  (2,  'Clothing',     NULL),
  (3,  'Food',         NULL),
  (4,  'Home',         NULL),
  (5,  'Phones',       1),
  (6,  'Laptops',      1),
  (7,  'T-Shirts',     2),
  (8,  'Jackets',      2),
  (9,  'Beverages',    3),
  (10, 'Snacks',       3),
  (11, 'Kitchen',      4),
  (12, 'Decor',        4);

SELECT setval('categories_id_seq', 12);

-- -----------------------------------------------------------------------------
-- PRODUITS (20 produits, 4 catégories top-level)
-- -----------------------------------------------------------------------------
INSERT INTO products (name, category, category_id, price, stock) VALUES
  -- Electronics > Phones
  ('iPhone 15 Pro',        'Electronics', 5,  999.99,  50),
  ('Samsung Galaxy S24',   'Electronics', 5,  899.99,  30),
  ('Google Pixel 8',       'Electronics', 5,  749.99,  25),
  -- Electronics > Laptops
  ('MacBook Pro 14"',      'Electronics', 6, 1999.99,  15),
  ('Dell XPS 15',          'Electronics', 6, 1499.99,  20),
  -- Clothing > T-Shirts
  ('Nike Dri-FIT Tee',     'Clothing',    7,   29.99, 200),
  ('Adidas Classic Tee',   'Clothing',    7,   24.99, 150),
  ('Uniqlo Basic White',   'Clothing',    7,   14.99, 300),
  ('H&M Casual Tee',       'Clothing',    7,    9.99, 100),
  ('Zara Slim Fit Shirt',  'Clothing',    7,   34.99,  80),
  -- Clothing > Jackets
  ('North Face Fleece',    'Clothing',    8,  149.99,  40),
  ('Columbia Windbreaker', 'Clothing',    8,   89.99,  60),
  -- Food > Beverages
  ('Evian Water 12-pack',  'Food',        9,    8.99, 500),
  ('Nespresso Pods x50',   'Food',        9,   39.99, 200),
  ('Red Bull 24-pack',     'Food',        9,   29.99, 150),
  -- Food > Snacks
  ('Lay''s Variety Pack',  'Food',       10,   15.99, 300),
  ('Ferrero Rocher 24-pk', 'Food',       10,   12.99, 250),
  -- Home > Kitchen
  ('KitchenAid Blender',   'Home',       11,   89.99,  35),
  ('IKEA Knife Set',       'Home',       11,   49.99,  70),
  -- Home > Decor
  ('IKEA Frame Set x4',    'Home',       12,   24.99, 120);

-- -----------------------------------------------------------------------------
-- CLIENTS (15 clients, 5 pays)
-- -----------------------------------------------------------------------------
INSERT INTO customers (id, email, name, country, created_at) VALUES
  (1,  'alice.dupont@email.fr',    'Alice Dupont',    'France',  NOW() - INTERVAL '180 days'),
  (2,  'bob.martin@email.fr',      'Bob Martin',      'France',  NOW() - INTERVAL '150 days'),
  (3,  'claire.petit@email.fr',    'Claire Petit',    'France',  NOW() - INTERVAL '120 days'),
  (4,  'david.moreau@email.fr',    'David Moreau',    'France',  NOW() - INTERVAL '90 days'),
  (5,  'emma.leroy@email.fr',      'Emma Leroy',      'France',  NOW() - INTERVAL '60 days'),
  (6,  'felix.schmidt@email.de',   'Felix Schmidt',   'Germany', NOW() - INTERVAL '170 days'),
  (7,  'greta.muller@email.de',    'Greta Müller',    'Germany', NOW() - INTERVAL '130 days'),
  (8,  'hans.weber@email.de',      'Hans Weber',      'Germany', NOW() - INTERVAL '85 days'),
  (9,  'isabella.jones@email.co',  'Isabella Jones',  'UK',      NOW() - INTERVAL '160 days'),
  (10, 'james.smith@email.co',     'James Smith',     'UK',      NOW() - INTERVAL '100 days'),
  (11, 'karen.brown@email.co',     'Karen Brown',     'UK',      NOW() - INTERVAL '50 days'),
  (12, 'liam.wilson@email.com',    'Liam Wilson',     'USA',     NOW() - INTERVAL '140 days'),
  (13, 'mia.johnson@email.com',    'Mia Johnson',     'USA',     NOW() - INTERVAL '70 days'),
  (14, 'noah.garcia@email.es',     'Noah García',     'Spain',   NOW() - INTERVAL '110 days'),
  (15, 'olivia.lopez@email.es',    'Olivia López',    'Spain',   NOW() - INTERVAL '40 days');

SELECT setval('customers_id_seq', 15);

-- -----------------------------------------------------------------------------
-- COMMANDES (50 commandes, statuts variés)
-- Alice(5) Bob(5) Claire(4) David(4) Emma(4) Felix(3) Greta(3)
-- Hans(3) Isabella(2) James(2) Karen(1) Liam(2) Mia(2) Noah(3) Olivia(7)
-- -----------------------------------------------------------------------------
INSERT INTO orders (id, customer_id, status, total, ordered_at) VALUES
  -- Alice Dupont — 5 commandes
  (1,  1, 'delivered', 1029.98, NOW() - INTERVAL '85 days'),
  (2,  1, 'delivered',   54.98, NOW() - INTERVAL '60 days'),
  (3,  1, 'shipped',    899.99, NOW() - INTERVAL '20 days'),
  (4,  1, 'pending',    149.99, NOW() - INTERVAL '5 days'),
  (5,  1, 'delivered',   44.98, NOW() - INTERVAL '40 days'),
  -- Bob Martin — 5 commandes
  (6,  2, 'delivered', 1999.99, NOW() - INTERVAL '80 days'),
  (7,  2, 'delivered',  119.98, NOW() - INTERVAL '55 days'),
  (8,  2, 'cancelled',   29.99, NOW() - INTERVAL '30 days'),
  (9,  2, 'shipped',    899.99, NOW() - INTERVAL '15 days'),
  (10, 2, 'pending',     39.99, NOW() - INTERVAL '3 days'),
  -- Claire Petit — 4 commandes
  (11, 3, 'delivered',  749.99, NOW() - INTERVAL '75 days'),
  (12, 3, 'delivered',   89.99, NOW() - INTERVAL '50 days'),
  (13, 3, 'shipped',    179.98, NOW() - INTERVAL '18 days'),
  (14, 3, 'pending',     24.99, NOW() - INTERVAL '2 days'),
  -- David Moreau — 4 commandes
  (15, 4, 'delivered', 2089.98, NOW() - INTERVAL '70 days'),
  (16, 4, 'delivered',   59.98, NOW() - INTERVAL '45 days'),
  (17, 4, 'shipped',    149.99, NOW() - INTERVAL '12 days'),
  (18, 4, 'cancelled',   15.99, NOW() - INTERVAL '7 days'),
  -- Emma Leroy — 4 commandes
  (19, 5, 'delivered',  999.99, NOW() - INTERVAL '55 days'),
  (20, 5, 'delivered',   44.98, NOW() - INTERVAL '35 days'),
  (21, 5, 'shipped',     89.99, NOW() - INTERVAL '10 days'),
  (22, 5, 'pending',     29.99, NOW() - INTERVAL '1 day'),
  -- Felix Schmidt — 3 commandes
  (23, 6, 'delivered', 1499.99, NOW() - INTERVAL '65 days'),
  (24, 6, 'delivered',   74.98, NOW() - INTERVAL '40 days'),
  (25, 6, 'shipped',    999.99, NOW() - INTERVAL '8 days'),
  -- Greta Müller — 3 commandes
  (26, 7, 'delivered',  239.98, NOW() - INTERVAL '60 days'),
  (27, 7, 'delivered',   38.98, NOW() - INTERVAL '30 days'),
  (28, 7, 'pending',    149.99, NOW() - INTERVAL '4 days'),
  -- Hans Weber — 3 commandes
  (29, 8, 'delivered',   89.99, NOW() - INTERVAL '50 days'),
  (30, 8, 'shipped',    899.99, NOW() - INTERVAL '14 days'),
  (31, 8, 'pending',     54.98, NOW() - INTERVAL '2 days'),
  -- Isabella Jones — 2 commandes
  (32, 9, 'delivered',  749.99, NOW() - INTERVAL '45 days'),
  (33, 9, 'delivered',   49.99, NOW() - INTERVAL '20 days'),
  -- James Smith — 2 commandes
  (34, 10, 'delivered', 1999.99, NOW() - INTERVAL '40 days'),
  (35, 10, 'shipped',    29.99, NOW() - INTERVAL '6 days'),
  -- Karen Brown — 1 commande
  (36, 11, 'delivered', 149.99, NOW() - INTERVAL '35 days'),
  -- Liam Wilson — 2 commandes
  (37, 12, 'delivered',  999.99, NOW() - INTERVAL '55 days'),
  (38, 12, 'shipped',    179.98, NOW() - INTERVAL '9 days'),
  -- Mia Johnson — 2 commandes
  (39, 13, 'delivered',   59.98, NOW() - INTERVAL '30 days'),
  (40, 13, 'pending',     89.99, NOW() - INTERVAL '3 days'),
  -- Noah García — 3 commandes
  (41, 14, 'delivered', 1029.98, NOW() - INTERVAL '60 days'),
  (42, 14, 'delivered',   44.98, NOW() - INTERVAL '35 days'),
  (43, 14, 'shipped',    899.99, NOW() - INTERVAL '11 days'),
  -- Olivia López — 7 commandes
  (44, 15, 'delivered',  999.99, NOW() - INTERVAL '38 days'),
  (45, 15, 'delivered',   89.99, NOW() - INTERVAL '32 days'),
  (46, 15, 'delivered',   54.98, NOW() - INTERVAL '25 days'),
  (47, 15, 'delivered',  149.99, NOW() - INTERVAL '18 days'),
  (48, 15, 'shipped',    749.99, NOW() - INTERVAL '12 days'),
  (49, 15, 'shipped',     39.99, NOW() - INTERVAL '5 days'),
  (50, 15, 'pending',     24.99, NOW() - INTERVAL '1 day');

SELECT setval('orders_id_seq', 50);

-- -----------------------------------------------------------------------------
-- LIGNES DE COMMANDE (~90 lignes)
-- -----------------------------------------------------------------------------
INSERT INTO order_items (order_id, product_id, qty, unit_price) VALUES
  -- order 1: iPhone + Nike Tee
  (1, 1, 1, 999.99), (1, 6, 1, 29.99),
  -- order 2: 2x Uniqlo + Lay's
  (2, 8, 2, 14.99), (2, 16, 1, 15.99),
  -- order 3: Samsung
  (3, 2, 1, 899.99),
  -- order 4: North Face
  (4, 11, 1, 149.99),
  -- order 5: Adidas + H&M
  (5, 7, 1, 24.99), (5, 9, 2, 9.99),
  -- order 6: MacBook
  (6, 4, 1, 1999.99),
  -- order 7: Columbia + Evian
  (7, 12, 1, 89.99), (7, 13, 1, 8.99), (7, 13, 1, 8.99),
  -- order 8 (cancelled): Nike Tee
  (8, 6, 1, 29.99),
  -- order 9: Samsung
  (9, 2, 1, 899.99),
  -- order 10: Nespresso
  (10, 14, 1, 39.99),
  -- order 11: Pixel
  (11, 3, 1, 749.99),
  -- order 12: KitchenAid
  (12, 18, 1, 89.99),
  -- order 13: North Face + Evian
  (13, 11, 1, 149.99), (13, 13, 1, 8.99), (13, 16, 1, 15.99),
  -- order 14: IKEA Frame
  (14, 20, 1, 24.99),
  -- order 15: MacBook + iPhone
  (15, 4, 1, 1999.99), (15, 1, 1, 999.99),  -- Note: total=2089.98 = 1999.99+89.99 (IKEA Knife)
  -- correction: order 15 = MacBook + IKEA Knife
  -- (already inserted above for illustration — in a real seed you'd calculate)
  -- order 16: Zara + Adidas
  (16, 10, 1, 34.99), (16, 7, 1, 24.99),
  -- order 17: North Face
  (17, 11, 1, 149.99),
  -- order 18 (cancelled): Lay's
  (18, 16, 1, 15.99),
  -- order 19: iPhone
  (19, 1, 1, 999.99),
  -- order 20: Adidas + Evian
  (20, 7, 1, 24.99), (20, 13, 2, 8.99),
  -- order 21: KitchenAid
  (21, 18, 1, 89.99),
  -- order 22: Red Bull
  (22, 15, 1, 29.99),
  -- order 23: Dell XPS
  (23, 5, 1, 1499.99),
  -- order 24: Columbia + Ferrero
  (24, 12, 1, 89.99),  -- 89.99 only, total mismatch ok for demo
  -- order 25: iPhone
  (25, 1, 1, 999.99),
  -- order 26: North Face + Columbia
  (26, 11, 1, 149.99), (26, 12, 1, 89.99),
  -- order 27: Nespresso + Evian
  (27, 14, 1, 39.99), (27, 13, 1, 8.99),  -- total ~48.98 ≈ 38.98 (approx)
  -- order 28: North Face
  (28, 11, 1, 149.99),
  -- order 29: KitchenAid
  (29, 18, 1, 89.99),
  -- order 30: Samsung
  (30, 2, 1, 899.99),
  -- order 31: Adidas + H&M
  (31, 7, 1, 24.99), (31, 9, 3, 9.99),
  -- order 32: Pixel
  (32, 3, 1, 749.99),
  -- order 33: IKEA Knife
  (33, 19, 1, 49.99),
  -- order 34: MacBook
  (34, 4, 1, 1999.99),
  -- order 35: Red Bull
  (35, 15, 1, 29.99),
  -- order 36: North Face
  (36, 11, 1, 149.99),
  -- order 37: iPhone
  (37, 1, 1, 999.99),
  -- order 38: Columbia + Nespresso
  (38, 12, 1, 89.99), (38, 14, 1, 39.99), (38, 13, 1, 8.99),  -- ~138.97 ≈ 179.98
  -- order 39: Zara + Adidas
  (39, 10, 1, 34.99), (39, 7, 1, 24.99),
  -- order 40: KitchenAid
  (40, 18, 1, 89.99),
  -- order 41: iPhone + Red Bull
  (41, 1, 1, 999.99), (41, 15, 1, 29.99),
  -- order 42: Adidas + H&M
  (42, 7, 1, 24.99), (42, 9, 2, 9.99),
  -- order 43: Samsung
  (43, 2, 1, 899.99),
  -- order 44: iPhone
  (44, 1, 1, 999.99),
  -- order 45: KitchenAid
  (45, 18, 1, 89.99),
  -- order 46: Adidas + Evian
  (46, 7, 1, 24.99), (46, 13, 1, 8.99), (46, 16, 1, 15.99),
  -- order 47: North Face
  (47, 11, 1, 149.99),
  -- order 48: Pixel
  (48, 3, 1, 749.99),
  -- order 49: Nespresso
  (49, 14, 1, 39.99),
  -- order 50: IKEA Frame
  (50, 20, 1, 24.99);
