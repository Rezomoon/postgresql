
\c postgres postgres

SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE datname = 'shopdb'
  AND pid <> pg_backend_pid();


DROP DATABASE  shopdb;
DROP USER admin;

