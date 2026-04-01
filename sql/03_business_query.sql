-- R01 : CA total par catégorie racine

SELECT
    c_root.name                      AS categorie,
    COUNT(oi.id)                     AS nb_lignes_commande,
    SUM(oi.subtotal)                 AS ca_total,
    ROUND(AVG(oi.unit_price), 2)     AS prix_moyen_unitaire
FROM order_items oi
JOIN products   p      ON p.id      = oi.product_id
JOIN categories c_leaf ON c_leaf.id = p.category_id
JOIN categories c_root ON c_root.id = COALESCE(c_leaf.parent_id, c_leaf.id)
GROUP BY c_root.id, c_root.name
ORDER BY ca_total DESC;

-- 
-- R02 : Top 5 clients par CA (commandes livrées uniquement)
SELECT
    cu.name                          AS client,
    cu.country,
    COUNT(DISTINCT o.id)             AS nb_commandes,
    SUM(oi.subtotal)                 AS ca_total
FROM customers   cu
JOIN orders      o  ON o.customer_id = cu.id
JOIN order_items oi ON oi.order_id   = o.id
WHERE o.status = 'delivered'
GROUP BY cu.id, cu.name, cu.country
HAVING SUM(oi.subtotal) > 100
ORDER BY ca_total DESC
LIMIT 5;

-- R03 : Panier moyen par pays (hors commandes annulées)
SELECT
    cu.country,
    COUNT(DISTINCT o.id)             AS nb_commandes,
    ROUND(AVG(o.total), 2)           AS panier_moyen,
    ROUND(SUM(o.total), 2)           AS ca_total_pays
FROM customers cu
JOIN orders    o ON o.customer_id = cu.id
WHERE o.status != 'cancelled'
GROUP BY cu.country
ORDER BY panier_moyen DESC;

-- R04 : Produits les plus vendus (quantité totale, toutes commandes)

SELECT
    p.name                           AS produit,
    c.name                           AS sous_categorie,
    SUM(oi.qty)                      AS unites_vendues,
    SUM(oi.subtotal)                 AS ca_produit
FROM order_items oi
JOIN products   p ON p.id = oi.product_id
JOIN categories c ON c.id = p.category_id
GROUP BY p.id, p.name, c.name
ORDER BY unites_vendues DESC
LIMIT 10;

\echo '✓ 03_business_queries.sql — exécuté'