CREATE TABLE users (
    id SERIAL PRIMARY KEY ,
    email VARCHAR(100) NOT NULL ,
    is_active BOOLEAN DEFAULT  true , 
    created_at TIMESTAMP DEFAULT NOW () 

) ;

CREATE TABLE products (
    id SERIAL PRIMARY KEY ,
    name VARCHAR(100) NOT NULL ,
    price INTEGER NOT NULL ,
    is_active BOOLEAN DEFAULT true ,
    created_at TIMESTAMP DEFAULT NOW()
) ;

CREATE TABLE orders (
    id SERIAL PRIMARY KEY , 
    user_id INTEGER NOT NULL REFERENCES users(id) , 
    status VARCHAR(100) NOT NULL  , 
    total_price INTEGER NOT NULL , 
    created_at TIMESTAMP DEFAULT NOW()

) ;

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY ,
    order_id INT NOT NULL REFERENCES orders(id) ,
    product_id INT NOT NULL REFERENCES products(id) ,
    quantity INT NOT NULL ,
    price INT NOT NULL
) ;

CREATE TABLE payments (
    id SERIAL PRIMARY KEY , 
    order_id INT NOT NULL REFERENCES orders(id) , 
    status VARCHAR(100) , 
    paid_at TIMESTAMP
) ; 
\dt
