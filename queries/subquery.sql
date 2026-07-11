

SELECT * FROM products WHERE id IN (SELECT id FROM orders WHERE total_orice BETWEEN 100 AND 200  ) ;