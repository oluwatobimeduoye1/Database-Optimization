--- DATA GOVERNANCE & RBAC 


--- data quantity to ensure quantity and price of drugs are enter correctly
ALTER TABLE inventory.drugs
ADD CONSTRAINT check_price CHECK (price > 0)

ALTER TABLE inventory.stock
ADD CONSTRAINT check_quantity CHECK (quantity >= 0)


-- RBACS (CREATING ROLES THAT GRANTS PERMISSION TO DIFFERENT USERS)
CREATE ROLE data_engineer NOLOGIN;
CREATE ROLE data_analyst NOLOGIN;
CREATE ROLE reasearher NOLOGIN;

SELECT * FROM pg_catalog.pg_roles;

ALTER ROLE reasearher RENAME TO researcher;

--- ASIGNING PERMISSIONS TO EACH ROLE 
GRANT USAGE ON SCHEMA operations, inventory TO data_engineer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA operations, inventory TO data_engineer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA operations, inventory TO data_engineer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA research TO data_engineer;

-- permission for researchers
GRANT USAGE ON SCHEMA research TO researcher;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA research TO researcher;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA research TO researcher;

GRANT USAGE ON SCHEMA operations, inventory TO data_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA operations, inventory TO data_analyst;
REVOKE SELECT ON operations.customers FROM data_analyst;  --- revoke access to PII


--- CREATE & ASSIGN USER TO ROLE 
CREATE USER DAVID WITH PASSWORD 'KCINHEINEIFJ11!';
CREATE USER ALISSON WITH PASSWORD 'CJDNCVRRIRFICD-!';
CREATE USER GEORGE WITH PASSWORD 'KCINHEINEIRFRR1!';

GRANT data_engineer TO DAVID;
GRANT data_analyst TO ALISSON;
GRANT researcher TO GEORGE;



