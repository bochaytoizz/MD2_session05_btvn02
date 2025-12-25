USE Sisson_5;
CREATE TABLE Employees(
`emp_id` INT AUTO_INCREMENT PRIMARY KEY,
`full_name` VARCHAR(50) ,
`department` VARCHAR(20),
`salary` INT
);

INSERT INTO Employees (`full_name`,`department`,`salary`)
VALUES
('Hoàng Thị Trang','IT',20000000),
('Phạm Đức Hiếu','HM',25000000),
('Nguyễn Thị Trà Giang','IT',30000000);

-- mỗi phòng ban có bao nhiêu nhân viên
SELECT COUNT(emp_id) AS 'total',department
FROM Employees
GROUP BY department;

-- mức lương trung bình của từng phòng ban
SELECT AVG(salary) AS `lương trung bình`,department
FROM Employees
GROUP BY department;

-- các phòng ban có trên 3 nhân viên
SELECT COUNT(emp_id) AS 'total',department
FROM Employees
GROUP BY department
HAVING  total > 3; 

-- Chỉ hiển thị: các phòng ban có lương trung bình lớn hơn 12.000.000
SELECT AVG(salary) AS `lương trung bình`,department
FROM Employees
GROUP BY department
HAVING AVG(salary)  > 12000000;


