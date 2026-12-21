
--EXISTS: Bir tabloda aradýðýmýz koþula uygun kayýt var mý, yok mu diye kontrol eder.
/*EXISTS operatörünü, bir alt sorgunun herhangi bir satýr döndürüp 
döndürmediðini test etmek ve döndürdüðü anda kýsa devre yapmak için 
kullanýrsýnýz*/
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
WHERE EXISTS (SELECT NULL) -- satýr dönüyosa truedur. deðer kontrol etmez satýr null mu var mý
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

	--EXISTS, sipariþi veren müþterinin customers tablosunda bulunup bulunmadýðýný ve þehrinin San Jose olup olmadýðýný kontrol etti; koþulu saðlayan sipariþleri listeledi.





--ANY:Alt sorgudan gelen ID'lerden herhangi biriyle eþleþen ürünleri seçer. TRU,FALSE. SOME ile ayný.

SELECT 
	product_name,
	list_price
FROM 
	products
WHERE
	product_id = ANY (
		SELECT
			product_id  --Alt sorgudan gelen ID'lerden herhangi biriyle eþleþen ürünleri seçer.
		FROM
			sales.order_items
		WHERE
			quantity >=2
	)
ORDER BY
	product_name;
	--En az bir sipariþte 2 veya daha fazla satýlmýþ ürünlerin adýný ve fiyatýný listeler.





	--ALL

	SELECT
		product_name,
		list_price
	FROM
		products
	WHERE
		list_price > ALL( --Ürünün fiyatýnýn, alt sorgudan gelen bütün ortalama fiyatlardan büyük olmasýný ister.
			SELECT 
				AVG (list_price) avg_list_price
			FROM
				products
			GROUP BY 
				brand_id
		)
	ORDER BY
		list_price;



--UNION:ayný kayýtlarý tekrar etmeden listeler. Ýki sorgunun sonuçlarýný birleþtirir.
/*UNION ile birleþtirilen sorgularýn sütun sayýlarý ayný olmalýdýr. Ayrýca karþýlýklý sütunlarýn veri tipleri uyumlu olmalýdýr.*/
SELECT
	first_name,
	last_name
FROM
	staffs

UNION

SELECT
	first_name,
	last_name
FROM
	customers;



/*INTERSECT:  iki veya daha fazla sorgunun sonuç kümelerini birleþtirir ve her iki sorgu
tarafýndan da üretilen benzersiz satýrlarý döndürür
UNION gibi kullanýlýr*/


/*EXCEPT, iki sorgunun sonuç kümelerini karþýlaþtýrýr ve ikinci sorgu tarafýndan döndürülmeyen,
sorguya ait benzersiz satýrlarý geri
Baþka bir deyiþle, EXCEPT bir sorgunun sonuç kümesini diðerinden çýkarýr.
UNION gibi kullanýlýr*/