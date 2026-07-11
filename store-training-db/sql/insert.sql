


INSERT INTO users (email)
    SELECT 
    'user||i||@mail.com'
    FROM generate_series(1,100) s(i);


INSERT INTO users(email , is_active )
    VALUES ('reza@gmail.com' , True ) , 
            ('ahmad@gmail.com' , False) ,
            ('mohammad@gmail.com' , False) ,
            ('javad@yahoo.com' , True) ,
            ('mirza@info.com' , True)  
            RETURNING id ;





INSERT INTO products (name , price )
    SELECT
        'product'||i,
        (random()*1000)::int
    FROM generate_series(1,100) s(i);







INSERT INTO orders (user_id,status,total_price,created_at)
    SELECT
        (random()*100)::int + 1,
        (ARRAY['pending','paid','shipped','canceled'])[ceil(random()*4)],
        (random()*500)::int,
        now() - (random()*365 || ' days')::interval
    FROM generate_series(1,100);





INSERT INTO order_items (order_id, product_id, quantity, price)
SELECT
    (SELECT id FROM orders ORDER BY random() LIMIT 1),
    (SELECT id FROM products ORDER BY random() LIMIT 1),
    (random()*5 + 1)::int,
    (random()*1000 + 1)::int
FROM generate_series(1,3000);




INSERT INTO payments (order_id, status, paid_at)
SELECT
    o.id,
    CASE
        WHEN r < 0.7 THEN 'paid'
        WHEN r < 0.85 THEN 'pending'
        WHEN r < 0.95 THEN 'failed'
        ELSE 'refunded'
    END,
    CASE
        WHEN r < 0.7
        THEN o.created_at + (random()*3 || ' days')::interval
        ELSE NULL
    END
FROM (
    SELECT id, created_at, random() AS r
    FROM orders
) o;


