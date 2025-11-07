# CSE340-Project
---

## Files Description

### 1. `database/assignment2.sql`
Contains **six SQL statements** for Task 1:

1. Insert a new record for Tony Stark into the `account` table  
2. Update Tony Stark’s `account_type` to "Admin"  
3. Delete the Tony Stark record  
4. Update the description of "GM Hummer" using `REPLACE`  
5. Select `make` and `model` from `inventory` joined with `classification` for items in the "Sport" category  
6. Update `inv_image` and `inv_thumbnail` paths to include `/vehicles`

---

### 2. `database/database_rebuild.sql`
Contains all SQL necessary to:

- Create the PostgreSQL type (`account_type`)  
- Create three tables: `account`, `classification`, `inventory`  
- Insert starter data into `classification` and `inventory`  
- Include **queries 4 & 6** from Task 1 at the bottom

**Usage:** Run this script first to build the database before executing `assignment2.sql`.

---

## How to Use

1. Open **pgAdmin** or another PostgreSQL client.  
2. Connect to your PostgreSQL database (Render.com or local).  
3. Open `database_rebuild.sql` and execute it to create the database structure and insert starter data.  
4. Open `assignment2.sql` and execute it to perform the six Task 1 queries.  
5. Use `SELECT * FROM account;`, `SELECT * FROM inventory;`, and `SELECT * FROM classification;` to verify the results.

---

## Notes

- This project was completed as part of **CSE 340, Term 6**.  
- The `/database` folder contains all SQL scripts required for grading.  
- Optional: a video demonstration was not included in this submission.

---

