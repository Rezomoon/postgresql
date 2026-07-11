

SELECT * FROM orders WHERE status IN ('paid' , 'pendings') LIMIT 20 ;

SELECT * FROM orders WHERE status NOT IN ('paid' , 'pending') LIMIT 20 ;