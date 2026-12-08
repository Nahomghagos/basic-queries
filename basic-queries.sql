-- 1) What is the name of the table that holds the items Northwind sells?
 -- products 
 -- 2) Write a query to list the product id, product name, and unit price of every
-- product.
SELECT ProductID , UnitPrice 
FROM northwind.`order details`;
SELECT ProductName 
  FROM northwind.`products`;
 -- 3)Write a query to list the product id, product name, and unit price of every

SELECT ProductID , UnitPrice , ProductName 
FROM northwind.`products` 
ORDER BY UnitPrice ASC;
-- 4) What are the products that we carry where the unit price is $7.50 or less
SELECT UnitPrice
 FROM northwind.`products` 
 WHERE UnitPrice BETWEEN 0 AND 7.50;
-- 5) What are the products that we carry where we have at least 100 units on hand?
-- Order them in descending order by price.
SELECT UnitsInStock 
FROM northwind.`products` 
WHERE UnitsInStock BETWEEN 0 AND 100 ORDER BY UnitsInStock DESC;
-- 6) What are the products that we carry where we have at least 100 units on hand?
-- Order them in descending order by price. If two or more have the same price, list
-- those in ascending order by product name.
SELECT distinct  UnitsInStock, UnitPrice, ProductName, ProductID 
FROM northwind.`products`
 WHERE UnitsInStock >= 100
 ORDER BY UnitPrice DESC,ProductName ASC ;
-- 7) 7. What are the products that we carry where we have no units on hand, but 1 or
-- more units of them on backorder? Order them by product name.
SELECT UnitsInStock, UnitPrice, ProductName,ProductID
 FROM northwind.`products`
 WHERE UnitsInStock = 0 AND UnitsOnOrder >0
 ORDER BY ProductName ASC;
-- 8) What is the name of the table that holds the types (categories) of the items
-- Northwind sells?
-- categories 
-- 9) Write a query that lists all of the columns and all the rows of the categories table.
-- What is the category id of seafood?
SELECT * FROM Categories;
SELECT * FROM Categories 
WHERE Categories = Seafood;
-- 10) Examine the Products table. How does it identify the type (category) of each item
-- sold? Write a query to list all of the seafood items we carry.
-- products table uses a foregin key called CategoryID from Categories 

-- 11) What are the first and last names of all of the Northwind employees?
SELECT EmployeeID, FirstName, LastName,Title
 FROM northwind.`employees` 
 ORDER BY LastName ASC , FisrstName ASC;
-- 12) What employees have "manager" in their titles?
SELECT EmployeeID, FirstName, LastName,Title 
FROM northwind.`employees`
 WHERE Title LIKE '%manager%';
-- 13) List the distinct job titles in employees
SELECT DISTINCT Title
 FROM EMployees
 ORDER BY Title ASC;
-- 14) What employees have a salary that is between $2000 and $2500?
SELECT EmployeeID, FirstName, LastName, Title, Salary 
FROM northwind.`employees` 
WHERE Salary BETWEEN 2000 AND 2500 
ORDER BY Salary ASC, LastName ASC;
-- 15) List all the information about all of Northwind's suppliers
SELECT * FROM northwind.`Suppliers`
-- 16) Examine the Products table. How do you know what supplier supplies each
-- product? Write a query to list all the items that "Tokyo Traders" supplies to
-- Northwind

