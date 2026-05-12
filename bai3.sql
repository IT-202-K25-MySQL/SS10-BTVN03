-- Bảng Khoa
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

-- Bảng Hóa đơn (Kết nối bệnh nhân và khoa)
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2)
);

-- Chèn dữ liệu mẫu
INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2, 1000.00);

CREATE OR REPLACE VIEW Department_Revenue_View AS
SELECT d.Dept_Name, COUNT(i.Patient_ID) Number_of_patients, SUM(i.Amount) Revenue
FROM Departments d
JOIN Invoices i
ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_ID
CHECK WITH OPTION; 

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Revenue = Revenue + 10;

