-- index all foreign key in each SCHEMA to increase speed 

-- OPERATION SCHEMA 
-- INDEXING FOR ORDER TABLE
CREATE INDEX idx_order_customer ON operations.orders (customer_id);
CREATE INDEX idx_order_attendant ON operations.orders (attendant_id);
CREATE INDEX idx_order_drug ON operations.orders (drug_id);
CREATE INDEX idx_order_prescriber ON operations.orders (prescribed_by);
CREATE INDEX idx_order_paid_to ON operations.orders (paid_to);
CREATE INDEX idx_order_dispatched_by ON operations.orders (dispatched_by);
CREATE INDEX idx_order_datetime ON operations.orders (order_datetime);
CREATE INDEX idx_order_totalamount ON operations.orders (total_amount); 

DROP INDEX IF EXISTS operations.idx_order_datetime;
DROP INDEX IF EXISTS operations.idx_order_totalamount;
--- NIL INDEXING FOR CUSTOMERS TABLE (NIL FOREIGN KEY)
-- NIL INDEXING FOR EMPLOYEES TABLE (NIL FOREIGN KEY)

--INVENTORY SCHEMA 
-- NIL INDEXING FOR DRUGS TABLE (NIL FOREIGN KEY)
--- INDEXING FOR STOCK TABLE
CREATE INDEX idx_stock_drugid ON inventory.stock (drug_id);

--- INDEXING FOR suppliers TABLE
CREATE INDEX idx_suppliers_drugid ON inventory.suppliers (drug_id);


--research SCHEMA 
--- INDEXING FOR TRIAL_PARTICIPANT TABLE
CREATE INDEX idx_trialparticipant_trialid ON research.trial_participants (trial_id);
--- INDEXING FOR APPROVALS TABLE
CREATE INDEX idx_approval_drugid ON research.approvals (drug_id);
--- INDEXING FOR CLINICAL_TRIALS TABLE
CREATE INDEX idx_clinicaltrials_drugid ON research.clinical_trials (drug_id);

