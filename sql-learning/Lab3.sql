
CREATE SCHEMA marketing;
GO

CREATE TABLE customers(
	first_name VARCHAR(20),
	last_name varchar(20),
	city varchar(20),
	c_date DATE 
);

INSERT INTO customers (first_name,city) VALUES ('xxx', 'c1');
INSERT INTO customers (last_name,city) VALUES ('yyy', 'c2');

DROP TABLE marketing.customers;
GO

SELECT * INTO marketing.customers FROM customers;
SELECT * FROM marketing.customers;
SELECT * FROM customers;
------------------------------------------------------------------------------

--ÝKÝ SÜTUNDAN OLUÞAN PRIMARY KEY
DROP TABLE t2;
CREATE TABLE t2(
ACTIVITY_ID INT IDENTITY(1,1),
CUSTOMER_ID INT,
PRIMARY KEY(ACTIVITY_ID, CUSTOMER_ID),
xx DEC(5,2)
);
--5: Virgülün iki tarafýndaki toplam basamak sayýsý.     --2: Virgülden sonraki basamak sayýsý.

INSERT INTO t2(CUSTOMER_ID,xx) VALUES (5,8.45);
INSERT INTO t2(CUSTOMER_ID) VALUES(7);
INSERT INTO t2(CUSTOMER_ID) VALUES(2);

SELECT * FROM t2;

----------------------------------------------------------------------------------
--ALTER TABLE ÝLE PRIMARY KEY
DROP TABLE t3;
CREATE TABLE t3(
ACTIVITY_ID INT IDENTITY(1,1),
CUSTOMER_ID INT NOT NULL,
xx DEC(5,2)
);

ALTER TABLE t3 
ADD PRIMARY KEY(CUSTOMER_ID);

--------------------------------------------------------------------------------------
--Yabancý anahtar, bir tabloda baþka bir tablonun bir satýrýný benzersiz þekilde tanýmlayan bir sütun veya sütun grubudur.
DROP TABLE vendor_groups;

CREATE TABLE vendor_groups(group_id INT IDENTITY PRIMARY KEY NOT NULL);
INSERT INTO vendor_groups DEFAULT VALUES;
INSERT INTO vendor_groups DEFAULT VALUES;

SELECT * FROM vendor_groups;
DROP TABLE vendors;
CREATE TABLE vendors(
	vendor_id INT IDENTITY PRIMARY KEY,
	name VARCHAR(100) not null,
	group_id INT  NOT NULL DEFAULT 1,
	CONSTRAINT fk_group FOREIGN KEY(group_id) REFERENCES vendor_groups(group_id)
	ON UPDATE NO ACTION
);

INSERT INTO vendors(name,group_id) VALUES('xx',2);
INSERT INTO vendors(name,group_id) VALUES('yy',1);
--vendors tablosundaki group_id deðeri, procurement.vendor_groups tablosundaki group_id deðerlerinden biri olmak zorunda.




----REFERENTÝAL ACTÝONS---------
--birbirine baðlý gruplardan biri silindiðinde davranýþ nasýl olmalý


--ON DELETE SEÇENEKLERÝ: ana tablodan bir kayýt silindiðinde alt tabloda ne olacak

--ON DELETE NO ACTION : Ana tabloda silmek istediðin kayda baðlý alt tablo kayýtlarý varsa silme iþlemine izin vermez.
--ON DELETE CASCADE : Ana tablodan bir kayýt silindiðinde ona baðlý alt tablo kayýtlarý da otomatik silinir.
--ON DELETE SET NULL : Ana tablodaki kayýt silindiðinde alt tablodaki ilgili Foreign Key deðerleri NULL yapýlýr.
--ON DELETE SET DEFAULT : Ana tablodaki kayýt silindiðinde alt tablodaki Foreign Key deðerleri varsayýlan deðere dönüþtürülür.





--ON UPDATE SEÇENEKLERÝ

-- NO ACTION	Güncellemeyi reddeder
-- CASCADE	Alt tablodaki Foreign Key deðerlerini de günceller.
-- SET NULL	Alt tablodaki Foreign Key deðerlerini NULL yapar.
-- SET DEFAULT	Alt tablodaki Foreign Key deðerlerini varsayýlan yapar.





-- CHECK, bir sütuna girilecek verinin belirli bir koþulu saðlamasýný zorunlu kýlar.
CREATE TABLE students(
	student_id INT PRIMARY KEY IDENTITY,
	s_name VARCHAR(20),
	age INT CHECK (age>=18),
	--CHECK(x1>0 AND x1>x2)
	email VARCHAR(255) UNIQUE,
	--veya CONSTRAINT unique_email UNIQUE(email)
	tt DEC(4,2),
	rr DATE, -- yýl-ay-gün
	ww TIME(0),--saati depolar kesir 0 
	yy DATETIME2(2), --Hem tarihi hem de saati veritabanýnda saklamak sn hassasiyeti 0-7

	);

	DROP TABLE students;

ALTER TABLE students 
ADD CONSTRAINT positive_age CHECK(age>0)


--Ekleme veya güncelleme için bir CHECK kýsýtlamasýný devre dýþý býrakmak
ALTER TABLE students 
NOCHECK CONSTRAINT positive_age;



ALTER TABLE students 
ADD CONSTRAINT u_email UNIQUE(email,age);


INSERT INTO students(age,email) VALUES(25,'x@gmail.com');
UPDATE students SET s_name = ' ' WHERE s_name IS NULL;

SELECT * FROM students where age=0 GROUP BY s_name ORDER BY s_name;


--KISITLAMA EKLEME
ALTER TABLE table_name
ALTER COLUMN s_name VARCHAR(20) NOT NULL;




SELECT DB_NAME() AS CurrentDatabase;
