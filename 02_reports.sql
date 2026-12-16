-- orders
-- Queries
SELECT so.order_id,
       so.order_date, so.status,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       CONCAT(s.first_name, ' ', s.last_name) AS staff_name,
       SUM(sol.quantity * sol.sell_price_each) AS total_value
FROM SalesOrder so
JOIN Customer c ON so.customer_id = c.customer_id
JOIN Staff s ON so.staff_id = s.staff_id
JOIN SalesOrderLine sol ON so.order_id = sol.order_id
GROUP BY so.order_id, so.order_date, so.status, c.first_name, c.last_name, s.first_name, s.last_name
ORDER BY so.order_id;

-- customer spending
SELECT CONCAT (c.first_name, ' ', c.last_name) AS customer_name,
       SUM(sol.quantity * sol.sell_price_each) AS total_spent
FROM Customer c
JOIN SalesOrder so ON c.customer_id = so.customer_id
JOIN SalesOrderLine sol ON so.order_id = sol.order_id
WHERE so.status = 'Completed'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;

-- parts sold over three
-- Q3: Best-Selling Parts
SELECT p.part_name,
       SUM(sol.quantity) AS total_sold
FROM Part p
JOIN SalesOrderLine sol ON p.part_id = sol.part_id
JOIN SalesOrder so ON so.order_id = sol.order_id
WHERE so.status = 'Completed'
GROUP BY p.part_id, p.part_name
HAVING SUM(sol.quantity) > 3 ORDER BY total_sold DESC;

-- reorder
SELECT p.part_name, i.qty_on_hand, i.reorder_level
FROM Inventory i
JOIN Part p ON i.part_id = p.part_id
WHERE i.qty_on_hand < i.reorder_level;

-- corolla engine parts
SELECT p.part_name, p.unit_price
FROM Part p
JOIN PartCompatibility pc ON p.part_id = pc.part_id
JOIN VehicleModel vm ON pc.model_id = vm.model_id
WHERE vm.make = 'Toyota'
  AND vm.model = 'Corolla'
  AND p.category = 'Engine'
ORDER BY p.unit_price;

