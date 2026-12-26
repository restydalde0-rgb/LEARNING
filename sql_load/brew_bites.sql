CREATE TABLE shop_sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    product_name VARCHAR(50),
    sale_date DATE,
    units_sold INT,
    unit_price DECIMAL(10, 2),
    order_status VARCHAR(20)
);

SELECT
    product_id,
    product_name,
    SUM(units_sold) AS total_units,
    SUM(units_sold * unit_price) AS current_revenue,
    SUM(units_sold * (unit_price * 1.15)) AS revenue_plus_15_pct,
    SUM(units_sold * (unit_price * 1.15)) - SUM(units_sold * unit_price) AS diff_15_pct,
    SUM(units_sold * (unit_price + 50)) AS revenue_plus_50,
    SUM(units_sold * (unit_price + 50)) - SUM(units_sold * unit_price) AS diff_flat_50
FROM shop_sales
WHERE order_status = 'Completed'
    AND unit_price IS NOT NULL
GROUP BY product_id, product_name
HAVING SUM(units_sold) >= 10
ORDER BY diff_15_pct DESC;





INSERT INTO shop_sales (sale_id, product_id, product_name, sale_date, units_sold, unit_price, order_status) VALUES
(1,  201, 'Phone Stand',    '2026-12-01', 4, 200.00, 'Completed'),
(2,  201, 'Phone Stand',    '2026-12-04', 6, 200.00, 'Completed'),
(3,  201, 'Phone Stand',    '2026-12-07', 2, 200.00, 'Cancelled'),
(4,  202, 'Desk Lamp',      '2026-12-02', 3, 400.00, 'Completed'),
(5,  202, 'Desk Lamp',      '2026-12-06', 5, 400.00, 'Completed'),
(6,  202, 'Desk Lamp',      '2026-12-09', 2, NULL,   'Completed'),
(7,  203, 'Mechanical Pad', '2026-12-03', 2, 500.00, 'Completed'),
(8,  203, 'Mechanical Pad', '2026-12-08', 4, 500.00, 'Completed'),
(9,  203, 'Mechanical Pad', '2026-12-10', 1, 500.00, 'Returned'),
(10, 204, 'USB-C Cable',    '2026-12-05', 5, 100.00, 'Completed'),
(11, 204, 'USB-C Cable',    '2026-12-11', 7, 100.00, 'Completed'),
(12, 204, 'USB-C Cable',    '2026-12-12', 3, 100.00, 'Cancelled');


