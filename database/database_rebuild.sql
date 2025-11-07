-- database_rebuild.sql
-- Task 2 - create type, tables, populate classification & inventory
-- Run this as a single script to build the schema and seed data.
-- NOTE: Adjust schema/owner as necessary for your environment.

-- 1) Create an account_type enum (example of a PostgreSQL type)
DROP TYPE IF EXISTS account_type CASCADE;
CREATE TYPE account_type AS ENUM ('Customer', 'Admin', 'Employee');

-- 2) Create classification table
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS classification CASCADE;
CREATE TABLE classification (
    classification_id SERIAL PRIMARY KEY,
    classification_name VARCHAR(50) NOT NULL UNIQUE
);

-- 3) Create inventory table
CREATE TABLE inventory (
    inv_id SERIAL PRIMARY KEY,
    inv_make VARCHAR(60),
    inv_model VARCHAR(60),
    inv_description TEXT,
    inv_image TEXT,
    inv_thumbnail TEXT,
    classification_id INTEGER REFERENCES classification(classification_id)
);

-- 4) Create account table
DROP TABLE IF EXISTS account CASCADE;
CREATE TABLE account (
    account_id SERIAL PRIMARY KEY,
    account_firstname VARCHAR(50),
    account_lastname VARCHAR(50),
    account_email VARCHAR(100) UNIQUE,
    account_password VARCHAR(255),
    account_type account_type DEFAULT 'Customer'
);

-- 5) Populate classification table (example categories)
INSERT INTO classification (classification_name) VALUES
('Sport'),
('Truck'),
('SUV'),
('Sedan'),
('Coupe');

-- 6) Populate inventory table with example rows
-- Ensure at least two rows belong to 'Sport' classification (for the join query)
-- We assume classification_id mapping as inserted above; if not sure, we can use SELECT
-- to find the ids or use INSERT ... SELECT to lookup ids by name.

-- Insert "Sport" items
INSERT INTO inventory (inv_make, inv_model, inv_description, inv_image, inv_thumbnail, classification_id)
VALUES
('Ford', 'Mustang', 'Classic sport coupe with powerful engine', '/images/mustang.jpg', '/images/mustang-thumb.jpg',
    (SELECT classification_id FROM classification WHERE classification_name = 'Sport' LIMIT 1)),
('Chevrolet', 'Camaro', 'Modern sport coupe, great handling', '/images/camaro.jpg', '/images/camaro-thumb.jpg',
    (SELECT classification_id FROM classification WHERE classification_name = 'Sport' LIMIT 1));

-- Insert GM Hummer (contains the phrase "small interiors" which will be updated)
INSERT INTO inventory (inv_make, inv_model, inv_description, inv_image, inv_thumbnail, classification_id)
VALUES
('GM', 'Hummer', 'Rugged offroad vehicle with small interiors and large exterior frame', '/images/hummer.jpg', '/images/hummer-thumb.jpg',
    (SELECT classification_id FROM classification WHERE classification_name = 'Truck' LIMIT 1));

-- Insert one more sample item (SUV)
INSERT INTO inventory (inv_make, inv_model, inv_description, inv_image, inv_thumbnail, classification_id)
VALUES
('Toyota', 'RAV4', 'Compact SUV with good economy', '/images/rav4.jpg', '/images/rav4-thumb.jpg',
    (SELECT classification_id FROM classification WHERE classification_name = 'SUV' LIMIT 1));

-- 7) (As required) Append the two Task 1 queries (4 and 6) as the LAST statements
-- Query 4: Replace "small interiors" with "a huge interior" in the GM Hummer description
UPDATE inventory
SET inv_description = REPLACE(inv_description, 'small interiors', 'a huge interior')
WHERE inv_make = 'GM' AND inv_model = 'Hummer';

-- Query 6: Update all inv_image and inv_thumbnail paths to include '/vehicles'
UPDATE inventory
SET inv_image = REPLACE(inv_image, '/images/', '/images/vehicles/'),
    inv_thumbnail = REPLACE(inv_thumbnail, '/images/', '/images/vehicles/');
