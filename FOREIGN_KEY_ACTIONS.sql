---- Maintaining Data Integrity 
--- RUN A FOREIGN KEY ACTION 
ALTER TABLE operations.orders
ADD CONSTRAINT fk_customerid_del_const
FOREIGN KEY (customer_id) REFERENCES operations.customers(customer_id)
ON DELETE SET NULL;

ALTER TABLE operations.orders
ADD CONSTRAINT fk_drugid_del_const
FOREIGN KEY (drug_id) REFERENCES inventory.drugs(drug_id)
ON DELETE SET NULL;


ALTER TABLE operations.orders
ADD CONSTRAINT fk_participantid_del_const
FOREIGN KEY (participant_id) REFERENCES research.trial_participants(participant_id)
ON DELETE SET NULL;

ALTER TABLE operations.orders
ADD CONSTRAINT fk_employeeid_del_const
FOREIGN KEY (prescribed_by) REFERENCES operations.employees(employee_id)
ON DELETE SET NULL;

ALTER TABLE operations.orders
ADD CONSTRAINT fk_paidto_del_const
FOREIGN KEY (paid_to) REFERENCES operations.employees(employee_id)
ON DELETE SET NULL;

ALTER TABLE operations.orders
ADD CONSTRAINT fk_dispatchedby_del_const
FOREIGN KEY (dispatched_by) REFERENCES inventory.suppliers(supplier_id)
ON DELETE SET NULL;

--- CASCADE ALLOWS DELETION OF THE CHILD ENTITY TO RESULT IN REMOVAL OF THE PARENT 
ALTER TABLE inventory.stock
ADD CONSTRAINT fk_drugid_casc_const
FOREIGN KEY (drug_id) REFERENCES inventory.drugs(drug_id)
ON DELETE CASCADE;

ALTER TABLE inventory.suppliers
ADD CONSTRAINT fk_drugid_supp_casc
FOREIGN KEY (drug_id) REFERENCES inventory.drugs(drug_id)
ON DELETE CASCADE;

