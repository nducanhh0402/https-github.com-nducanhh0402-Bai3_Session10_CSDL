-- Dọn dẹp môi trường trước khi chạy
DROP VIEW IF EXISTS Department_Revenue_View;
DROP TABLE IF EXISTS Invoices;
DROP TABLE IF EXISTS Departments;

-- Tạo bảng Khoa (Departments)
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL
);

-- Tạo bảng Hóa đơn (Invoices)
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Dept_ID INT,
    Amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

-- Chèn dữ liệu mẫu (Dựa trên yêu cầu bài toán)
INSERT INTO Departments (Dept_ID, Dept_Name) VALUES 
(1, 'Nội'), 
(2, 'Ngoại');

INSERT INTO Invoices (Invoice_ID, Patient_ID, Dept_ID, Amount) VALUES 
(101, 1, 1, 500.00), -- Bệnh nhân 1 khám tại khoa Nội
(102, 2, 1, 300.00), -- Bệnh nhân 2 khám tại khoa Nội
(103, 3, 2, 1000.00);-- Bệnh nhân 3 khám tại khoa Ngoại