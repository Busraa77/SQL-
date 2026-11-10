use Testdb;

SELECT name +  '  ' + dept_name AS Column1
FROM INSTRUCTOR
ORDER BY name;

SELECT name 'Column1'
FROM INSTRUCTOR i
ORDER BY name;

CREATE TABLE candidates(id INT PRIMARY KEY IDENTITY, fullname VARCHAR(20) NOT NULL);
CREATE TABLE employees(id INT PRIMARY KEY IDENTITY,fullname VARCHAR(20) NOT NULL);

INSERT INTO candidates(fullname) VALUES('John Doe'),('Lily Bush'),('Peter'),('Jane Doe');
INSERT INTO employees(fullname) VALUES ('John Doe'),('Michael S'),('X'),('Jane Doe');
--JOýN Tablolarý birleþtirme ve veri analizi gerçekleþtirimi amacýyla kullanýlýr.
--INNER JOIN: Eþleþen kayýtlarý getirir.
--LEFT JOIN: Sol tablodaki tüm kayýtlarý ve eþleþen sað tablo kayýtlarýný getirir.
--RIGHT JOIN: Sað tablodaki tüm kayýtlarý ve eþleþen sol tablo kayýtlarýný getirir.
--FULL OUTER JOIN: Her iki tablodaki eþleþen ve eþleþmeyen kayýtlarý getirir.


SELECT c.id candidate_id,
		c.fullname candidate_name,
		e.id employee_id,
		e.fullname employee_name
FROM 
	candidates c
		INNER JOIN employees e
			ON e.fullname=c.fullname;