-- Day 2: MySQL ALTER TABLE Practice

-- Altering a table -> you can use alter table to modify an existing table

USE my_database;

-- 1. Add a new boolean column with default true

ALTER TABLE users 
ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

-- 2. Drop a column

ALTER TABLE users DROP COLUMN is_active;

-- 3. Modify column data type

ALTER TABLE users MODIFY COLUMN email VARCHAR(50);

-- 4. Move email column to the first position

ALTER TABLE users MODIFY COLUMN email VARCHAR(20) FIRST;

-- 5.  to move gender column after name

ALTER TABLE users MODIFY COLUMN gender ENUM('male', 'female', 'other') AFTER name;


-- Inserting data into mysql tables -> to add data into a table we use the insert into statement 
-- Insert without specifying column name (full row insert)

-- this method requires you to provide value for all column in order except column with default values or auto_increment

insert into users values(1,'suraj','suraj@gmail.com',default);

-- insert by specifying column names -> this method is safer and more readable you only insert into specific column 

Insert into users (name,email,gender)values('ravi','ravi@gmail.com','male');

                                -- or
                                
-- for multiple rows

insert into users (name,email,gender)values ('suraj','suraj@gmail.com','male'),('saarthak','saarthak@gmail.com','male');

-- * this is more efficent than inserting rows one by one
                             