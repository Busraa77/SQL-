

use Testdb; 
GO --batch ayýrýcýsýdýr
/*
CREATE SCHEMA batch'in ilk komutu olmalýdýr.
CREATE PROCEDURE batch'in ilk komutu olmalýdýr.
Bazý deðiþkenlerin kapsamý (scope) batch ile sýnýrlýdýr.
*/
CREATE SCHEMA hr; 
GO

CREATE TABLE hr.person(
	person_id INT IDENTITY(1,1) PRIMARY KEY,
	first_name varchar(50) NOT NULL,
	job_price DEC(10,2) NOT NULL CONSTRAINT ck_positive_price CHECK(job_price>=0),
	last_name VARCHAR(50) NOT NULL,
	gender CHAR(1) NOT NULL
);

INSERT INTO hr.person(first_name, last_name,job_price, gender)
OUTPUT inserted.person_id --OUTPUT, gerçekleþtirilen INSERT iþleminin sonucunda oluþan verileri bize döndürür.
VALUES('John','Doe',100,'M');

INSERT INTO hr.person(first_name, last_name,job_price, gender)
VALUES('Alice','Zoe',100,'F');

INSERT INTO hr.person(first_name, last_name,job_price, gender)
VALUES('Alice','Doe',100,'F');

SELECT * FROM hr.person;

DELETE FROM hr.person; --verileri siler
DROP TABLE hr.person; --tabloyu siler  -- CHECK KISIRTLAMASI OLAN TABLOYU SÝLEMEZSÝN önce DROP CONSTRAINT ck_positice_price;


DBCC CHECKIDENT ('hr.person', RESEED, 0); --kimlik sayacý sýfýrlama
GO

ALTER TABLE hr.person
	ADD 
	age INT NOT NULL DEFAULT 18,
	phone INT;

SELECT 
	person_id, 
	first_name + ' ' + last_name AS full_name
FROM hr.person ORDER BY full_name;


--HESAPLANAN SÜTUN
ALTER TABLE hr.person
ADD full_name AS (first_name + ' ' + last_name);

--TEMPORARY TABLE -> System databases - tempdb - temporary tables 
SELECT first_name , gender
INTO #gecici_tablo_adi
FROM hr.person
WHERE gender = 'F';


--veya

CREATE TABLE #gecici
(
producd_name VARCHAR(MAX),
list_price DEC(10,2)
);

--geçici tablolara yalnýzca onlarý oluþturan oturum içerisinden eriþilebilir.
--global geçici tablo gerekirse ##
--SQL Server, baðlantýyý kapattýðýnýzda geçici bir tabloyu otomatik olarak siler.



---

CREATE TABLE t1 (c INT);
INSERT INTO t1 VALUES(1),(2),(3);
SELECT * FROM T1;

ALTER TABLE t1 ALTER COLUMN C VARCHAR(2);

ALTER TABLE t1 DROP COLUMN C;
/*
Silmek istediðiniz sütunda bir CHECK kýsýtlama varsa, sütunu kaldýrmadan
önce kýsýtlamayý silmeniz gerekir. Ayrýca, SQL Server, PRIMARY KEY veya
FOREIGN KEY kýsýtlamasý olan bir sütunu silmenize izin vermez.
*/




---SYNONYM eþanlamlý oluþturur.
CREATE SYNONYM p FOR hr.person;
SELECT * FROM p;

DROP SYNONYM IF EXISTS p;



