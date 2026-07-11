# About project : 

Codes : 

اول باید وارد ترمینال خود شوید و این کد ها رو بزنید :

- sudo su - postgresql

- psql


SQL Codes : 

- CREATE DATABASE shopdb ; 
or : CREATE DATABASE shopdb OWNER YourUser ; 

To connect to the database ; 
- \c shopdb ;
or if you want to connect with the user :
-\c shopdb username 

# Then We Should Create The Tables : 
### users  : 
- CREATE TABLE users (
    id SERIAL PRIMARY KEY ,
    email TEXT NOT NULL , # ? can be unique
    is_active BOOLEAN DEFAULT  true , 
    createed_at TIMESTAMP DEFAULT NOW () 

) ; 

### products : 

- CREATE TABLE products (
    id SERIAL PRIMARY KEY , 
    name VARCHAR(100) NOT NULL , 
    price INTEGER NOT NULL ,
    is_active BOOLEAM DEFAULT true , 
    created_at TIMESTAMP DEFAULT NOW() 
) ; 

### orders : 

- CREATE TABLE orders (
    id SERIAL PRMIARY KEY , 
    user_id INTEGER NOT NULL REFERENCES users(id) , 
    status VARCHAR(100) NOT NULL  , 
    total_price INTEGER NOT NULL , 
    created_at TIMESTAMPT DEFAULT NOW()

) ;

### order items : 
- CREATE TABLE order_itmes (
    id SERIAL PRIMARY KEY , 
    order_id INT NOT NULL REFERENCES orders(id) ,
    product_id INT NOT NULL REFERENCES orders(id) ,
    quantity INT NOT NULL , 
    price INT NOT NULL 
) ;



### payment : 
- CREATE TABLE payments (
    id SERIAL PRIMAY KEY , 
    order_id INT NOT NULL REFERENCES order_items(id) , 
    status VARCHAR(100) , 
    paid_at TIMESTAMP
)



# Add items :

# USERS DATA : 
- INSERT INTO users (email)
    SELECT 
    'user||i||@mail.com'
    FROM generate_series(1,100) s(i);


# PRODUCTS DATA :
- INSERT INTO products (name , price )
    SELECT
        'product'||i,
        (random()*1000)::int
    FROM generate_series(1,100) s(i);

# ORDERS DATA : 

- INSERT INTO orders (user_id,status,total_price,created_at)
    SELECT
        (random()*100)::int + 1,
        (ARRAY['pending','paid','shipped','canceled'])[ceil(random()*4)],
        (random()*500)::int,
        now() - (random()*365 || ' days')::interval
    FROM generate_series(1,100);




# ORDER_ITEMS DATA : 

INSERT INTO order_items (order_id, product_id, quantity, price)
SELECT
    (SELECT id FROM orders ORDER BY random() LIMIT 1),
    (SELECT id FROM products ORDER BY random() LIMIT 1),
    (random()*5 + 1)::int,
    (random()*1000 + 1)::int
FROM generate_series(1,3000);

# PAYMENT DATA : 
- INSERT INTO payments (order_id, status, paid_at)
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



# CUSTOME DATA FOR EXAMPLES AND QUERIES : 

## users : 

- INSERT INTO users(email , is_active )
    VALUES ('reza@gmail.com' , True ) , 
            ('ahmad@gmail.com' , False) ,
            ('mohammad@gmail.com' , False) ,
            ('javad@yahoo.com' , True) ,
            ('mirza@info.com' , True)  
            RETURNING id ;

# UPDATE DATA : 
- UPDATE users
  SET is_active = True 
  WHERE email LIKE '%gmail.com'
;

# DELETE : 

- DELETE FROM users  WHERE email = 'admin@admin.com' ; 


# EXPRESSIONS : ??


# QUERIES : 
# basic qeuries : 
just select : 

- SELECT * FROM orders ; 
- SELECT * FROM order_items ;
- SELECT * FROM payments ; 
- SELECT * FROM products ; 
- SELECT * FROM users ; 



user OFFSET and LIMIT  : 
- SELECT * FROM orders LIMIT 100 OFFSET 50 ;
- SELECT * FROM order_items LIMIT 100 OFFSET 50 ;
- SELECT * FROM payments LIMIT 100 OFFSET 50 ;
- SELECT * FROM products LIMIT 100 OFFSET 50 ;
- SELECT * FROM users LIMIT 100 OFFSET 50  ;

user WHERE : 
- SELECT * FROM users 
- WHERE is_active = True LIMIT 25 ;



distinct : 
- SELECT DISTCINCT * FROM  ??

like : 
-SELECT * FROM users
    WHERE email LIKE '%yahoo%'


between and not between : 
- SELECT  * FROM products
    WHERE  price 
    BETWEEN 400 AND 500 LIMIT 20 ;

in and not in : 

- SELECT * FROM products
    WHERE price in (100, 200);


order by : 

- SELECT * FROM products ORDER BY price DESC LIMIT 50 ; 

GROUP BY - HAVING : 

-   SELECT user_id , COUNT(*) AS kharid
    FROM orders 
    GROUP BY user_id
    HAVING COUNT(*) > 3 ;

-   SELECT user_id , SUM(total_price) AS kharid
    FROM orders
    GROUP BY user_id
    ORDER BY kharid DESC ;

-   SELECT user_id , SUM(total_price) AS kharid
    FROM orders WHERE status = 'paid'
    GROUP BY user_id ORDER BY kharid DESC ;

# SUB query  : 
- SELECT * FROM order_items 
    WHERE product_id 
    IN (SELECT id FROM products WHERE price IN (250 , 500) ) ;


مشکل این بود که دیتا هایی که کلید خارجی میخوردند همه به یک دیتا خوردند


# JOIN :
- inner join : 

- SELECT pr.id , pr.name , pr.price ,  oi.quantity AS tedad , oi.price 
  FROM products pr 
  INNER JOIN order_items oi ON pr.id = oi.product_id 
  ORDER BY pr.price DESC LIMIT 50 ;

- left join :
-   SELECT u.id , u.email , o.status , o.total_price 
    FROM users u LEFT JOIN orders o  
    ON u.id = o.user_id 
    ORDER BY u.id  DESC  ;

- RIGHT join : 

- SELECT u.id , u.email , o.status , o.total_price 
    FROM users u RIGHT JOIN orders o  
    ON u.id = o.user_id 
    ORDER BY u.id  DESC  ;



# INDEXs : 

-   CREATE INDEX users_email_index
    ON users (email) ; 
query : 
- SELECT * FROM users WHERE email = 'admin@admin.com' ;

- CREATE INDEX order_items_order_id_indx
    ON order_items (order_id ) ;
query : 
-   SELECT * FROM order_items WHERE orderd_id = 2 ;


- CREATE INDEX orders_userid_status_indx 
    ON orders (user_id  , status ) ;
query : 
- SELECT * FROM orders WHERE user_id = 2 AND status = 'paid' ;

- CREATE INDEX payments_orderid_paidat_indx ON payments (order_id , paid_at) ;
query : 
- SELECT * FROM payments WHERE order_id = 20 AND paid_at >= '2025-08-03' AND paid_at < '2026-04-11' ; 

- CREATE INDEX order_items_product_id_index ON order_items (product_id ) ;
query : 
-   SELECT SUM(quantity)
    FROM order_items
    WHERE product_id = 10;




# EXPLAIN : 


