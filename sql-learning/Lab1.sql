
CREATE DATABASE Testdb;
--DROP DATABASE IF EXISTS Testdb;
USE Testdb;
CREATE TABLE INSTRUCTOR(
--ID INT PRIMARY KEY IDENTITY(1,1), IDENTITY, ID deðerini SQL Server'ýn otomatik üretmesini saðlar.
ID INT PRIMARY KEY,
name VARCHAR(20) NOT NULL,
dept_name VARCHAR(20),
salary INT
);

INSERT INTO INSTRUCTOR(ID,name,dept_name,salary) VALUES(10101,'Srinivisian','Com. Sci.', 65000);
INSERT INTO INSTRUCTOR (ID,name,dept_name,salary) VALUES(12121,'Wu', 'Finance', 90000);
INSERT INTO INSTRUCTOR (ID,NAME,dept_name,salary) VALUES (15151,'Mozart','Music',40000);

SELECT * FROM INSTRUCTOR;


CREATE SCHEMA students;

Create TABLE students.my_students(
ID INT PRIMARY KEY IDENTITY,
description VARCHAR(200)
);

CREATE SCHEMA TEACHER;

ALTER SCHEMA TEACHER TRANSFER students.my_students;


--- STORED PROCEDURE - SAKLI YORDAM : veritabanýnda önceden yazýlýp kaydedilen ve ihtiyaç duyulduðunda tekrar çalýþtýrýlabilen SQL komutlarý bütünüdür. ---

CREATE PROC usp_get_by_id(
@id INT
)AS
BEGIN
	SELECT * FROM INSTRUCTOR where ID = @id;
END;

exec usp_get_by_id @id=10101;

