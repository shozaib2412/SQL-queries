#Stored Procedure

/*A stored procedure is a set of Structured Query Language (SQL) statements with an 
assigned name, which are stored in a relational database management system (RDBMS) 
as a group, so it can be reused and shared by multiple programs.

Stored procedures can access or modify data in a database, but it is not tied to a 
specific database or object, which offers a number of advantages.
*/

-- Normally Queries are not saved
-- If you want to save any query on the database server for execution later, one way 
-- to do it is to use a stored procedure.

USE classicmodels;

SELECT 
    customerName, 
    city, 
    state, 
    postalCode, 
    country
FROM
    customers
ORDER BY customerName;

/*The following CREATE PROCEDURE statement creates a new stored procedure that 
 wraps the query above: */

-- Create Stored Procedure

DELIMITER $$
CREATE PROCEDURE getMyCustomers()

BEGIN 

SELECT 
customerName,
city,
state,
postalCode,
country
FROM customers 
ORDER BY customerName ;

END $$

DELIMITER ;

-- invoke stored procedure

CALL getMyCustomers();


SELECT *  FROM employees;
SELECT * FROM offices;




delimiter $$ 
CREATE PROCEDURE getMyEmployees()
BEGIN 

SELECT e.employeeNumber,CONCAT(lastName,' ',firstName),
		email, jobTitle, ofc.city,ofc.country
		 FROM employees e 
			INNER JOIN offices ofc
			ON e.officeCode=ofc.officeCode;

END$$

delimiter ;

call getMyEmployees();

delimiter // 
CREATE PROCEDURE getOfficeByCountry(IN countryName VARCHAR(255))
BEGIN 
SELECT * FROM 
offices WHERE country = countryName;
END//

delimiter ;

CALL getOfficeByCountry('France');
CALL getOfficeByCountry();  -- throws error 
CALL getOfficeByCountry('USA');


/*OUT parameters
The value of an OUT parameter can be changed inside the stored procedure 
and its new value is passed back to the calling program.

Notice that the stored procedure cannot access the initial value of the 
OUT parameter when it starts.*/

-- stored procedure returns the number of orders by order status.

delimiter $$ 
CREATE PROCEDURE GetOrderCountByStatus1(
IN orderStatus VARCHAR(25),
OUT total INT
)

BEGIN 
SELECT COUNT(orderNumber)
INTO total 
FROM orders 
WHERE STATUS = orderStatus;
END $$

delimiter ;

-- call SP with IN & OUT Params

CALL GetOrderCountByStatus1('Shipped', @total);
SELECT @total AS TotalShipped

CALL GetOrderCountByStatus1('In Process', @total1);
SELECT @total1 AS TotalInProcess

CALL GetOrderCountByStatus1('Cancelled', @total);
SELECT @total AS TotalCancelled

/*
 The stored procedure SetCounter() accepts one INOUT parameter ( counter ) 
 and one IN parameter ( inc ). 
 It increases the counter ( counter ) by the value specified by the inc parameter.*/
 
 -- THE IN OUT PARAM
 
 delimiter $$
 
 CREATE PROCEDURE setCounter(
 INOUT counter INT ,
 IN inc INT 
 )
 
 BEGIN 
 SET counter = counter + inc ;
 END$$
 
 delimiter ;
 
 -- call the SetCounter stored procedure:
 SET @counter = 1;
 CALL setCounter(@counter,1) -- 2
 CALL setCounter(@counter,1) -- 3
 CALL setCounter(@counter,5) -- 8
 SELECT @counter;
 
 SHOW PROCEDURE STATUS ;
 
 SHOW PROCEDURE STATUS WHERE db = 'classicmodels';