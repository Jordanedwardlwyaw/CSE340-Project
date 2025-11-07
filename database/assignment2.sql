-- assignment2.sql
-- Task 1 - six queries (one query per task)

-- 1) Insert Tony Stark (account_id and account_type use defaults)
INSERT INTO account (account_firstname, account_lastname, account_email, account_password)
VALUES ('Tony', 'Stark', 'tony@starkent.com', 'Iam1ronM@n');

-- 2) Modify Tony Stark's account_type to "Admin"
-- Using account_email to find the inserted record (replace with PK if you have it)
UPDATE account
SET account_type = 'Admin'
WHERE account_email = 'tony@starkent.com';

-- 3) Delete the Tony Stark record
DELETE FROM account
WHERE account_email = 'tony@starkent.com';

-- 4) Replace "small interiors" with "a huge interior" in the GM Hummer description
-- Uses PostgreSQL REPLACE() inside an UPDATE as required
UPDATE inventory
SET inv_description = REPLACE(inv_description, 'small interiors', 'a huge interior')
WHERE inv_make = 'GM' AND inv_model = 'Hummer';

-- 5) Inner join to select make, model, and classification_name for items in "Sport"
SELECT i.inv_make, i.inv_model, c.classification_name
FROM inventory i
INNER JOIN classification c ON i.classification_id = c.classification_id
WHERE c.classification_name = 'Sport';

-- 6) Update all inventory records to add '/vehicles' to the middle of the file paths
-- Replaces '/images/' with '/images/vehicles/' in both image fields
UPDATE inventory
SET inv_image = REPLACE(inv_image, '/images/', '/images/vehicles/'),
    inv_thumbnail = REPLACE(inv_thumbnail, '/images/', '/images/vehicles/');
