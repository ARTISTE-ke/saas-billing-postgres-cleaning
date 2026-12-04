
-- Table: public.raw_customers

-- DROP TABLE IF EXISTS public.raw_customers;

CREATE TABLE IF NOT EXISTS public.raw_customers
(
    customer_id character varying(50) COLLATE pg_catalog."default",
    full_name character varying(100) COLLATE pg_catalog."default",
    email character varying(150) COLLATE pg_catalog."default",
    country character varying(50) COLLATE pg_catalog."default",
    signup_date character varying(50) COLLATE pg_catalog."default"
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.raw_customers
    OWNER to postgres;

ALTER TABLE IF EXISTS public.raw_customers
    ALTER COLUMN customer_id
    SET (pg_attver=64848480);

ALTER TABLE IF EXISTS public.raw_customers
    ALTER COLUMN full_name
    SET (pg_attver=64848480);

ALTER TABLE IF EXISTS public.raw_customers
    ALTER COLUMN email
    SET (pg_attver=64848480);

ALTER TABLE IF EXISTS public.raw_customers
    ALTER COLUMN country
    SET (pg_attver=64848480);

ALTER TABLE IF EXISTS public.raw_customers
    ALTER COLUMN signup_date
    SET (pg_attver=64848480);

    -- Table: public.raw_payments

-- DROP TABLE IF EXISTS public.raw_payments;

CREATE TABLE IF NOT EXISTS public.raw_payments
(
    payment_id character varying(50) COLLATE pg_catalog."default",
    sub_id character varying(50) COLLATE pg_catalog."default",
    amount_paid character varying(50) COLLATE pg_catalog."default",
    payment_date character varying(50) COLLATE pg_catalog."default",
    payment_status character varying(50) COLLATE pg_catalog."default"
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.raw_payments
    OWNER to postgres;

ALTER TABLE IF EXISTS public.raw_payments
    ALTER COLUMN payment_id
    SET (pg_attver=64859304);

ALTER TABLE IF EXISTS public.raw_payments
    ALTER COLUMN sub_id
    SET (pg_attver=64859304);

ALTER TABLE IF EXISTS public.raw_payments
    ALTER COLUMN amount_paid
    SET (pg_attver=64859304);

ALTER TABLE IF EXISTS public.raw_payments
    ALTER COLUMN payment_date
    SET (pg_attver=64859304);

ALTER TABLE IF EXISTS public.raw_payments
    ALTER COLUMN payment_status
    SET (pg_attver=64859304);

    -- Table: public.raw_subscriptions

-- DROP TABLE IF EXISTS public.raw_subscriptions;

CREATE TABLE IF NOT EXISTS public.raw_subscriptions
(
    sub_id character varying(50) COLLATE pg_catalog."default",
    customer_id character varying(50) COLLATE pg_catalog."default",
    plan_tier character varying(50) COLLATE pg_catalog."default",
    monthly_rate character varying(50) COLLATE pg_catalog."default",
    status character varying(50) COLLATE pg_catalog."default",
    start_date character varying(50) COLLATE pg_catalog."default",
    end_date character varying(50) COLLATE pg_catalog."default"
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.raw_subscriptions
    OWNER to postgres;

ALTER TABLE IF EXISTS public.raw_subscriptions
    ALTER COLUMN sub_id
    SET (pg_attver=64853552);

ALTER TABLE IF EXISTS public.raw_subscriptions
    ALTER COLUMN customer_id
    SET (pg_attver=64853552);

ALTER TABLE IF EXISTS public.raw_subscriptions
    ALTER COLUMN plan_tier
    SET (pg_attver=64853552);

ALTER TABLE IF EXISTS public.raw_subscriptions
    ALTER COLUMN monthly_rate
    SET (pg_attver=64853552);

ALTER TABLE IF EXISTS public.raw_subscriptions
    ALTER COLUMN status
    SET (pg_attver=64853552);

ALTER TABLE IF EXISTS public.raw_subscriptions
    ALTER COLUMN start_date
    SET (pg_attver=64853552);

ALTER TABLE IF EXISTS public.raw_subscriptions
    ALTER COLUMN end_date
    SET (pg_attver=64853552);

INSERT INTO raw_customers VALUES ('CUST-101', '  alice johnson ', 'ALICE.J@GMAIL.COM ', 'usa', '2026-01-05');
INSERT INTO raw_customers VALUES ('cust-101', 'Alice Johnson', 'alice.j@gmail.com', 'United States', '01/05/2026');
INSERT INTO raw_customers VALUES ('CUST-102', 'Bob   Smith', 'bob.smith@yahoo.com', 'U.S.A.', 'Jan 12, 2026');
INSERT INTO raw_customers VALUES ('CUST-103', 'charlie brown', 'charlie.b@outlook.com', 'Kenya', '2026/02/01');
INSERT INTO raw_customers VALUES ('CUST-104', 'Diana Prince ', 'diana@amazons.org', 'kenya ', '15-02-2026');
INSERT INTO raw_customers VALUES ('CUST-105', 'Evan Wright', NULL, 'UK', '2026-03-01');
INSERT INTO raw_customers VALUES ('CUST-106', '  Fiona Gallagher', 'fiona.g@gmail.com', 'United Kingdom', '2026-03-10');
INSERT INTO raw_customers VALUES ('CUST-106', 'Fiona Gallagher', 'fiona.g@gmail.com', 'uk', '2026-03-10');
INSERT INTO raw_customers VALUES ('CUST-107', 'George Miller', 'george.m@company.co.ke', 'KE', '2026-03-15');
INSERT INTO raw_customers VALUES (NULL, 'Ghost User', 'ghost@nowhere.com', 'USA', '2026-03-20');

INSERT INTO raw_subscriptions VALUES ('SUB-5001', 'CUST-101', 'pro ', '$99.00', 'ACTIVE', '2026-01-05', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5001', 'cust-101', 'Pro', '99', 'active', '2026-01-05', 'NULL');
INSERT INTO raw_subscriptions VALUES ('SUB-5002', 'CUST-102', 'ENTERPRISE', '$499.50', 'Active ', '2026-01-12', '2026-12-31');
INSERT INTO raw_subscriptions VALUES ('SUB-5003', 'CUST-103', 'basic', '29.00 USD', 'cancelled', '2026-02-01', '2026-04-01');
INSERT INTO raw_subscriptions VALUES ('SUB-5004', 'CUST-104', 'Pro', '99.00', 'ACTIVE', '2026-02-15', '');
INSERT INTO raw_subscriptions VALUES ('SUB-5005', 'CUST-105', 'Basic', '-29.00', 'active', '2026-03-01', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5006', 'CUST-106', 'enterprise', '499.5', 'PAST_DUE', '2026-03-10', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5007', 'CUST-107', 'Pro', 'N/A', 'active', '2026-03-15', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5008', 'CUST-999', 'Basic', '29.00', 'active', '2026-03-18', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5009', 'CUST-102', ' PRO', '99.00', 'CANCELLED', '2026-04-02', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5010', 'CUST-103', 'Enterprise', '499.50 USD', ' Active ', '2026-04-03', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5011', 'CUST-104', 'basic ', '0.00', 'active', '2026-04-04', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5012', 'CUST-105', ' PRO', '$29.00', 'CANCELLED', '2026-04-05', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5013', 'CUST-106', 'Enterprise', '99.00', ' Active ', '2026-04-06', '2026-09-01');
INSERT INTO raw_subscriptions VALUES ('SUB-5014', 'CUST-107', 'basic ', '499.50 USD', 'active', '2026-04-07', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5015', 'CUST-101', ' PRO', '0.00', 'CANCELLED', '2026-04-08', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5016', 'CUST-102', 'Enterprise', '$29.00', ' Active ', '2026-04-09', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5017', 'CUST-103', 'basic ', '99.00', 'active', '2026-04-10', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5018', 'CUST-104', ' PRO', '499.50 USD', 'CANCELLED', '2026-04-11', '2026-09-01');
INSERT INTO raw_subscriptions VALUES ('SUB-5019', 'CUST-105', 'Enterprise', '0.00', ' Active ', '2026-04-12', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5020', 'CUST-106', 'basic ', '$29.00', 'active', '2026-04-13', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5021', 'CUST-107', ' PRO', '99.00', 'CANCELLED', '2026-04-14', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5022', 'CUST-101', 'Enterprise', '499.50 USD', ' Active ', '2026-04-15', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5023', 'CUST-102', 'basic ', '0.00', 'active', '2026-04-16', '2026-09-01');
INSERT INTO raw_subscriptions VALUES ('SUB-5024', 'CUST-103', ' PRO', '$29.00', 'CANCELLED', '2026-04-17', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5025', 'CUST-104', 'Enterprise', '99.00', ' Active ', '2026-04-18', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5026', 'CUST-105', 'basic ', '499.50 USD', 'active', '2026-04-19', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5027', 'CUST-106', ' PRO', '0.00', 'CANCELLED', '2026-04-20', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5028', 'CUST-107', 'Enterprise', '$29.00', ' Active ', '2026-04-21', '2026-09-01');
INSERT INTO raw_subscriptions VALUES ('SUB-5029', 'CUST-101', 'basic ', '99.00', 'active', '2026-04-22', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5030', 'CUST-102', ' PRO', '499.50 USD', 'CANCELLED', '2026-04-23', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5031', 'CUST-103', 'Enterprise', '0.00', ' Active ', '2026-04-24', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5032', 'CUST-104', 'basic ', '$29.00', 'active', '2026-04-25', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5033', 'CUST-105', ' PRO', '99.00', 'CANCELLED', '2026-04-26', '2026-09-01');
INSERT INTO raw_subscriptions VALUES ('SUB-5034', 'CUST-106', 'Enterprise', '499.50 USD', ' Active ', '2026-04-27', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5035', 'CUST-107', 'basic ', '0.00', 'active', '2026-04-28', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5036', 'CUST-101', ' PRO', '$29.00', 'CANCELLED', '2026-04-01', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5037', 'CUST-102', 'Enterprise', '99.00', ' Active ', '2026-04-02', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5038', 'CUST-103', 'basic ', '499.50 USD', 'active', '2026-04-03', '2026-09-01');
INSERT INTO raw_subscriptions VALUES ('SUB-5039', 'CUST-104', ' PRO', '0.00', 'CANCELLED', '2026-04-04', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5040', 'CUST-105', 'Enterprise', '$29.00', ' Active ', '2026-04-05', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5041', 'CUST-106', 'basic ', '99.00', 'active', '2026-04-06', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5042', 'CUST-107', ' PRO', '499.50 USD', 'CANCELLED', '2026-04-07', NULL);
INSERT INTO raw_subscriptions VALUES ('SUB-5043', 'CUST-101', 'Enterprise', '0.00', ' Active ', '2026-04-08', '2026-09-01');

INSERT INTO raw_payments VALUES ('PAY-9001', 'SUB-5001', '$99.00', '2026-01-05 10:15:00', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9001', 'SUB-5001', '99.00', '2026-01-05 10:15:00', 'SUCCEEDED');
INSERT INTO raw_payments VALUES ('PAY-9002', 'SUB-5002', '$499.50', '01/12/2026', 'Succeeded ');
INSERT INTO raw_payments VALUES ('PAY-9003', 'SUB-5003', '29.00', '2026-02-01', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9004', 'SUB-5003', '-29.00', '2026-02-05', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9005', 'SUB-5004', '99.00 USD', '2026/02/15', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9006', 'SUB-5005', '29.00', '2026-03-01', 'failed');
INSERT INTO raw_payments VALUES ('PAY-9007', 'SUB-5006', '499.50', '2026-03-10', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9008', 'SUB-5008', '29.00', '2026-03-18', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9009', 'SUB-5001', '99.00', '2026-02-05', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9010', 'SUB-5002', '29.00', '2026-05-02', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9011', 'SUB-5003', '499.50', '2026-05-03', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9012', 'SUB-5004', '$99.00', '2026-05-04', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9013', 'SUB-5005', '29.00', '2026-05-05', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9014', 'SUB-5006', '499.50', '2026-05-06', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9015', 'SUB-5007', '$99.00', '2026-05-07', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9016', 'SUB-5008', '29.00', '2026-05-08', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9017', 'SUB-5009', '499.50', '2026-05-09', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9018', 'SUB-5010', '$99.00', '2026-05-10', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9019', 'SUB-5011', '29.00', '2026-05-11', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9020', 'SUB-5012', '499.50', '2026-05-12', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9021', 'SUB-5013', '$99.00', '2026-05-13', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9022', 'SUB-5014', '29.00', '2026-05-14', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9023', 'SUB-5015', '499.50', '2026-05-15', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9024', 'SUB-5016', '$99.00', '2026-05-16', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9025', 'SUB-5017', '29.00', '2026-05-17', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9026', 'SUB-5018', '499.50', '2026-05-18', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9027', 'SUB-5019', '$99.00', '2026-05-19', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9028', 'SUB-5020', '29.00', '2026-05-20', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9029', 'SUB-5021', '499.50', '2026-05-21', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9030', 'SUB-5022', '$99.00', '2026-05-22', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9031', 'SUB-5023', '29.00', '2026-05-23', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9032', 'SUB-5024', '499.50', '2026-05-24', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9033', 'SUB-5025', '$99.00', '2026-05-25', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9034', 'SUB-5026', '29.00', '2026-05-26', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9035', 'SUB-5027', '499.50', '2026-05-27', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9036', 'SUB-5028', '$99.00', '2026-05-28', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9037', 'SUB-5029', '29.00', '2026-05-01', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9038', 'SUB-5030', '499.50', '2026-05-02', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9039', 'SUB-5031', '$99.00', '2026-05-03', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9040', 'SUB-5032', '29.00', '2026-05-04', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9041', 'SUB-5033', '499.50', '2026-05-05', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9042', 'SUB-5034', '$99.00', '2026-05-06', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9043', 'SUB-5035', '29.00', '2026-05-07', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9044', 'SUB-5036', '499.50', '2026-05-08', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9045', 'SUB-5037', '$99.00', '2026-05-09', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9046', 'SUB-5038', '29.00', '2026-05-10', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9047', 'SUB-5039', '499.50', '2026-05-11', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9048', 'SUB-5040', '$99.00', '2026-05-12', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9049', 'SUB-5001', '29.00', '2026-05-13', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9050', 'SUB-5002', '499.50', '2026-05-14', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9051', 'SUB-5003', '$99.00', '2026-05-15', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9052', 'SUB-5004', '29.00', '2026-05-16', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9053', 'SUB-5005', '499.50', '2026-05-17', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9054', 'SUB-5006', '$99.00', '2026-05-18', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9055', 'SUB-5007', '29.00', '2026-05-19', 'Succeeded');
INSERT INTO raw_payments VALUES ('PAY-9056', 'SUB-5008', '499.50', '2026-05-20', 'refunded');
INSERT INTO raw_payments VALUES ('PAY-9057', 'SUB-5009', '$99.00', '2026-05-21', 'FAILED');
INSERT INTO raw_payments VALUES ('PAY-9058', 'SUB-5010', '29.00', '2026-05-22', 'succeeded');
INSERT INTO raw_payments VALUES ('PAY-9059', 'SUB-5011', '499.50', '2026-05-23', 'Succeeded');