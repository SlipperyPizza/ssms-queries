USE ITDivisionTest;

----- SOAL 2 -----
SELECT
	*
FROM
	MsCar
WHERE
	rent_status = 0;
------------------

----- SOAL 3 -----
SELECT
	AVG(price_per_day)
FROM
	MsCar;
------------------

----- SOAL 4 -----
SELECT
	COUNT(Customer_id)
FROM
	MsCustomer;
------------------

----- SOAL 5 -----
SELECT
	*
FROM
	MsCar
WHERE
	price_per_day = (SELECT MAX(price_per_day) FROM MsCar);
------------------

----- SOAL 6 -----
SELECT
	SUM(cost) AS Biaya_Total_Maintenance
FROM
	TrMaintenance;
------------------

----- SOAL 7 -----
SELECT
	table1.Customer_id,
	table1.customer_name,
	COUNT(table2.rental_id) AS rental_count
FROM
	MsCustomer table1
INNER JOIN
	TrRental table2 ON table1.customer_id = table2.customer_id
GROUP BY
	table1.Customer_id,
	table1.customer_name;
------------------

----- SOAL 8 -----
SELECT
	table1.car_id,
	AVG(table2.amount)
FROM
	TrRental table1
INNER JOIN
	TrPayment table2 ON table1.rental_id = table2.rental_id
GROUP BY
	table1.car_id;
------------------

----- SOAL 9 -----
SELECT
	table1.Car_id,
	table1.car_name,
	COUNT(table2.Maintenance_id) AS maintenance_count
FROM
	MsCar table1
INNER JOIN
	TrMaintenance table2 ON table1.Car_id = table2.car_id
GROUP BY
	table1.Car_id,
	table1.car_name;
------------------

----- SOAL 10 -----
SELECT
	table1.Car_id,
	COUNT(table2.rental_id) AS Rental_count
FROM
	MsCar table1
INNER JOIN
	TrRental table2 ON table1.Car_id = table2.car_id
GROUP BY
	table1.Car_id
HAVING
	COUNT(table2.rental_id) >= 5;
-------------------

----- SOAL 11 -----
SELECT
	car_year,
	COUNT(Car_id) AS car_count
FROM
	MsCar
GROUP BY
	car_year;
-------------------

----- SOAL 12 -----
SELECT
	table1.Employee_id,
	SUM(table2.cost) AS total_cost
FROM
	MsEmployee table1
INNER JOIN
	TrMaintenance table2 ON table1.Employee_id = table2.employee_id
GROUP BY
	table1.Employee_id;
-------------------

----- SOAL 13 -----
SELECT
	table1.Customer_id,
	COUNT(table2.rental_id) AS rental_count
FROM
	MsCustomer table1
INNER JOIN
	TrRental table2 ON table1.Customer_id = table2.customer_id
GROUP BY
	table1.Customer_id
HAVING
	COUNT(table2.rental_id) > 3;
-------------------

----- SOAL 14 -----
SELECT
	payment_method,
	COUNT(payment_id)
FROM
	TrPayment
GROUP BY
	payment_method;
-------------------

----- SOAL 15 -----
SELECT TOP 3
	table1.Customer_id,
	table1.customer_name,
	SUM(table3.amount) AS total_payment
FROM
	MsCustomer table1
INNER JOIN
	TrRental table2 ON table1.Customer_id = table2.customer_id
INNER JOIN
	TrPayment table3 ON table2.rental_id = table3.rental_id
GROUP BY
	table1.Customer_id,
	table1.customer_name
ORDER BY
	total_payment DESC;
-------------------