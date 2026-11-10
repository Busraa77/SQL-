
--AGGREGATE FUNCTIONS

--AVG : bir grubun ortalama deðerini döndürür. all tüm deðerlerle distinct benzersizlerle çalýþýr.

drop table t;
CREATE TABLE t(val DEC(10,2));
INSERT INTO t(val) VALUES(1),(2),(3),(4),(5),(5);

SELECT val FROM t;

SELECT AVG(DISTINCT val) avg FROM t;


--Bu fonksiyon, deðeri yuvarlayarak sonucu iki ondalýk basamaklý bir sayýya dönüþtürebilmektedir
SELECT CAST(ROUND(AVG(val),2) AS DEC(10,2)) avg FROM t;
--ROUND yuvarlama yapar, CAST veri tipini dönüþtürür.

/*
SELECT
    c.category_name,
	COUNT(*) product_count, 
    CAST(ROUND(AVG(p.list_price), 2) AS DEC(10,2)) AS avg_product_price
FROM production.products p
INNER JOIN production.categories c
    ON c.category_id = p.category_id
GROUP BY
    c.category_name
HAVING 
	AVG(list_price)>500 -- oluþturulan gruplarý filtreleme , CHECK tabloya veri giriþini denetliyodu o farklý
ORDER BY
    c.category_name;
*/

--SUM DA AYNI MANTIK 
SELECT COUNT(*) column_name FROM t; --satýr sayýsý
SELECT COUNT(DISTINCT val) column_name FROM t; --farklý deðerli
SELECT COUNT(val) FROM t; -- null olmayanlarýn sayýsý
--WHERE ÝLE KULLANIRSAN O ÖZELLÝKTEKÝLERÝN SAYISI

--MAX kümedeki en büyük deðeri döndürür.