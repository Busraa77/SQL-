USE Testdb
GO

INSERT INTO promotions(
	promotion_name,
	discount,
	start_date,
	expired_date
)OUTPUT inserted.promotion_id, inserted.expired_date
VALUES(
	'2018 Fall Promotion',
	0.15,
	'20251225',
	'20251225'
),
(
	'2020 Winter ',
	0.10,
	'20251225',
	'20251225'
);

/*- INSERT → Yeni kayıt inserted içinde.
- DELETE → Silinen kayıt deleted içinde.
- UPDATE → Eski değer deleted, yeni değer inserted içinde.
Önemli: inserted ve deleted normal tablolar değildir. 
SQL Server tarafından ilgili işlem sırasında kullanılmak üzere sağlanan özel sanal tablolardır.*/




-- customers tablosundaki city'i addresses tablosuna 
INSERT INTO addresses(city)
SELECT city
FROM customers;

SELECT * FROM addresses;



--SÜTUN GÜNCELLEME
UPDATE customers SET c_date=GETDATE();
SELECT * FROM customers;

UPDATE taxes SET max_local_tax_rate += 0.02,
			     avg_local_tax_rate += 0.02
WHERE
		max_local_tax_rate = 0.01;

SELECT * FROM taxes;



DELETE TOP (10) FROM customers;

DELETE FROM dbo.customers
WHERE customer_id IN (
    SELECT TOP (10) customer_id
    FROM dbo.customers
    ORDER BY first_name
);





--EXISTS: Bir tabloda aradığımız koşula uygun kayıt var mı, yok mu diye kontrol eder.
/*EXISTS operatörünü, bir alt sorgunun herhangi bir satır döndürüp 
döndürmediğini test etmek ve döndürdüğü anda kısa devre yapmak için 
kullanırsınız*/
SELECT *
FROM products
WHERE EXISTS ( -- varsa true olur
    SELECT *
    FROM products
    WHERE model_year = 2025
);


SELECT
    customer_id,
    first_name,
    last_name
FROM sales.customers
WHERE EXISTS (SELECT NULL) -- satır dönüyosa truedur. değer kontrol etmez satır null mu var mı
ORDER BY first_name, last_name;




SELECT * FROM orders o
WHERE
	EXISTS(
		SELECT customer_id
		
		FROM customers c

		WHERE o.customer_id = c.customer_id
		AND city = 'San Jose'
	)
ORDER BY
	customer_id,
	order_date;

	--EXISTS, siparişi veren müşterinin customers tablosunda bulunup bulunmadığını ve şehrinin San Jose olup olmadığını kontrol etti; koşulu sağlayan siparişleri listeledi.

