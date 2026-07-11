

SELECT *
FROM orders 
WHERE   
    user_id = 12 
AND status = 'paid'  
AND created_at >= now() - interval  '30 days' 

ORDER BY  created_at DESC
LIMIT 20 ;

# # #

SELECT * FROM orders WHERE
    status = 'paid'

AND user_id  IN (
    SELECT user_id
    FROM orders 
    WHERE status = 'paid'
    GROUP BY user_id
    HAVING COUNT(*) > 2 
    ) ;

# # #
























