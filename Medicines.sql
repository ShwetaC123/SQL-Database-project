Create Database pharmacy;
USE pharmacy;

Create Table Medicines ( Med_ID INT PRIMARY KEY , Name varchar(250),
Category varchar(250),
Batch varchar(200),
Expiry_Date DATE,
Quantity INT, 
Cost_Price decimal(10,2),
Selling_Price decimal(10,2),
Supplier varchar(250),
Status varchar(200));

Insert into Medicines Values (1,'Paracetamol', 'Tablet', 'B101', '2025-12-01', 50, 1.00, 2.00, 'MedHealth Ltd.', 'Available'),
(2,'Ibuprofen', 'Tablet', 'B102', '2025-10-15', 30, 1.50, 3.00, 'PharmaCare', 'Available'),
(3,'Honitus Cough Syrup', 'Syrup', 'S201', '2024-09-30', 20, 3.00, 5.00, 'HealWell', 'Available'),
(4,'Amoxicillin', 'Capsule', 'C301', '2025-07-01', 15, 2.50, 4.50, 'MedZone', 'Available'),
(5,'Vitamin C', 'Tablet', 'B103', '2026-01-01', 100, 0.75, 1.50, 'Wellness Inc.', 'UnAvailable'),
(6,'Antacid', 'Tablet', 'B104', '2025-08-20', 25, 1.25, 2.50, 'DigestCo', 'Available'),
(7,'Skin Cream', 'Ointment', 'O401', '2025-11-05', 10, 4.00, 6.00, 'DermaLife', 'Available'),
(8,'Ciplox Eye Drops', 'Drops', 'D501', '2024-12-31', 18, 2.00, 3.50, 'VisionCare', 'Available'),
(9,'Insulin', 'Injection', 'I601', '2025-03-15', 12, 10.00, 12.00, 'LifeLine Pharma', 'UnAvailable'),
(10,'Pain Relief Oil', 'Oil', 'O402', '2026-02-28', 8, 5.00, 7.00, 'AyurHerbs', 'Available');

Select * from Medicines;
Select Name, Quantity, Selling_Price From Medicines Where Category="Tablet";
Select * from Medicines where Supplier = 'MedHealth Ltd.';
Select * from Medicines where Quantity < 15;
Select * From Medicines where Selling_Price > 5;
Select * from Medicines Order by Name ;
Select * from Medicines Order by Batch desc;
Select  Distinct Supplier from Medicines;
Select Distinct Category from Medicines;
Select Distinct Status From Medicines;
Select * from Medicines where Name Like 'V%';
Select * from Medicines where Name LIKE '%drop%';
Select * from Medicines where Category = 'Tablet' And Supplier = 'MedHealth Ltd.';
Select * from Medicines where Quantity < 20 And Expiry_Date < '2025-12-31';
Select * from Medicines where Expiry_Date Between '2024-01-01' And '2025-12-31';
Select * from Medicines where Selling_Price Between 2 And 5;
Select * from Medicines where Quantity Between 10 And 50;
Select * from Medicines where Supplier IN ('MedHealth Ltd.', 'PharmaCare', 'AyurHerbs' , 'DermaLife');
Select * from Medicines where Batch IS NULL;
Select * from Medicines where (Category = 'Tablet' Or Category = 'Capsule') And Quantity < 20;
Select * from Medicines where NOT Category = 'Syrup';
Select * from Medicines where NOT Supplier = 'VisionCare';
Select Name, Selling_Price, Selling_Price + 5 AS Increased_Price from Medicines;
Select Name, Cost_Price, Cost_Price / 10 AS Cost_Per_Unit from Medicines;
Select *, (Selling_Price - Cost_Price) AS Profit from Medicines Order by Profit desc;
Select Name AS Medicine_Name, Selling_Price AS Price, Quantity AS Stock from Medicines;
Select Name, Cost_Price, Cost_Price * 0.90 AS Discounted_Cost from Medicines;
Select Name, 50 - Quantity AS Units_Sold from Medicines;
Select Category, SUM(Quantity) AS Total_Stock from Medicines Group by Category;
Select COUNT(Supplier) AS Supplier_Count from Medicines;
Select MIN(Quantity) AS Min_Stock from Medicines;
Select MAX(Selling_Price) AS Max_Price from Medicines;
Select AVG(Selling_Price) AS Average_Price from Medicines;
Select Supplier, AVG(Cost_Price) AS Avg_Cost from Medicines Group by Supplier;
Select Category, COUNT(*) AS Count from Medicines Group by Category;

/*JOINS table*/

Create table Suppliers (Supplier_ID INT PRIMARY KEY , Supplier_Name varchar (200), Contact varchar(15), City varchar(50));

Insert into Suppliers values (1 ,'MedHealth Ltd.', '9876543210', 'Mumbai'),
(2,'PharmaCare', '9123456780', 'Delhi'),
(3,'HealWell', '9988776655', 'Pune'),
(4,'MedZone', '9093209190', 'Chennai'),
(5,'Wellness Inc.', '8626888890', 'Bangalore'),
(6,'DigestCo', '7927187577', 'Kolkata'),
(7,'DermaLife', '8600666862', 'Mumbai'),
(8,'VisionCare', '8651543525', 'Hyderabad'),
(9,'LifeLine Pharma', '9454174440','Ahmedabad'),
(10,'AyurHerbs', '3353673303', 'Jaipur');

Select M.Name AS Medicine, S.Supplier_Name, S.City from Medicines M
JOIN Suppliers S ON M.Supplier =S.Supplier_Name;
Select Supplier AS Info from Medicines union Select Category AS Info from Medicines;
Select M.Name, M.Supplier, S.City from Medicines M LEFT JOIN Suppliers S ON M.Supplier =S.Supplier_Name;
Select S.Supplier_Name, S.City from Medicines M RIGHT JOIN Suppliers S ON M.Supplier = S.Supplier_Name;
Select Name, Cost_Price from Medicines where Cost_Price > (Select AVG(Cost_Price) from Medicines);
Select Name, Supplier from Medicines where Supplier IN (Select Supplier_Name from Suppliers where City IN ('Mumbai', 'Pune'));
Select Name, Expiry_Date from Medicines where Expiry_Date = (Select MIN(Expiry_Date) from Medicines);
Select Name, Supplier from Medicines where Supplier IN (select Supplier_Name from Suppliers where City IN ('Mumbai', 'Delhi'));
Insert Into Suppliers values ('11', 'HealthPlus', '9876543210','Mumbai');
Update Medicines SET Cost_Price = 3.00, Selling_Price = 5.00 where Name = 'Paracetamol';
Delete from Suppliers where City = 'Delhi';