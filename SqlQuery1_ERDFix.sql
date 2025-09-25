CREATE TABLE MsCar (
	car_id NVARCHAR(36) PRIMARY KEY,
	car_name NVARCHAR(200),
	car_year INT,
	license_plate NVARCHAR(50),
	number_of_car_seats INT,
	transmission NVARCHAR(100),
	price_per_day DECIMAL,
	rent_status BIT
);

CREATE TABLE MsCarImages (
	Image_car_id NVARCHAR(36) PRIMARY KEY,
	Car_id NVARCHAR(36),
	image_link NVARCHAR(2000),

	FOREIGN KEY
		(Car_id)
	REFERENCES
		MsCar(Car_id)
);

CREATE TABLE MsCustomer (
	Customer_id NVARCHAR(36) PRIMARY KEY,
	email NVARCHAR(100),
	pass_word NVARCHAR(100),
	customer_name NVARCHAR(200),
	phone_number NVARCHAR(50),
	customer_address NVARCHAR(500),
	driver_license_number NVARCHAR(100)
);

CREATE TABLE TrRental (
	rental_id NVARCHAR(36) PRIMARY KEY,
	rental_date DATETIME2,
	return_date DATETIME2,
	total_price DECIMAL,
	payment_status BIT,
	customer_id NVARCHAR(36),
	car_id NVARCHAR(36),

	FOREIGN KEY
		(customer_id)
	REFERENCES
		MsCustomer(Customer_id),

	FOREIGN KEY
		(car_id)
	REFERENCES
		MsCar(Car_id)
);

CREATE TABLE TrPayment (
	Payment_id NVARCHAR(36) PRIMARY KEY,
	payment_date DATETIME2,
	amount DECIMAL, 
	payment_method NVARCHAR(100),
	rental_id NVARCHAR(36),

	FOREIGN KEY
		(rental_id)
	REFERENCES
		TrRental(rental_id)
);

CREATE TABLE MsEmployee (
	Employee_id NVARCHAR(36) PRIMARY KEY,
	employee_name NVARCHAR(36),
	position NVARCHAR(4000),
	employee_email NVARCHAR(36),
	employee_phone NVARCHAR(36),
);

CREATE TABLE TrMaintenance (
	Maintenance_id NVARCHAR(36) PRIMARY KEY,
	maintenance_date DATETIME2,
	decription NVARCHAR(4000),
	cost DECIMAL,
	car_id NVARCHAR(36),	
	employee_id NVARCHAR(36)

	FOREIGN KEY
		(employee_id)
	REFERENCES
		MsEmployee(Employee_id),

	FOREIGN KEY
		(car_id)
	REFERENCES
		MsCar(Car_id)
);