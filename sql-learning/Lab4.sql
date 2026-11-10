
use Testdb;

SELECT * FROM INSTRUCTOR ORDER BY name ASC, salary DESC;
--SQL Server, bir tabloda sütun seçilmemiþ olsa bile belirtilen sütunlara göre
--bir sonuç kümesini sýralamanýza olanak tanýr.


SELECT name FROM INSTRUCTOR ORDER BY LEN(dept_name) DESC; --adýn uzunluðuna göre sýrala


--Belirli miktar veri seçme

--SELECT TOP 10  
--SELECT TOP 1 PERCENT --Kaç kayýt varsa yüzde 1i
--SELECT TOP 3 WITH TIES -- en yüksek 3 ürün , üçüncü ürünle ayný namede 3 ürün daha
--SELECT DISTINCT -- farklý deðerleri ver. order by ile kullanýyosan select olmalý sýralama koþulu
SELECT 
	salary
FROM 
	INSTRUCTOR
WHERE 
	salary BETWEEN 50000 AND 100000 --AND,OR,IN(X,Y): x ve y ye sahip olanlar,NOT IN,not between
	--LIKE '%Cruiser%' veya _h% ___ 
	-- [YZ] ilk karakteri y veya z [A-C]ilk karakter a ile c arasýnda  [^A-C]olmayan
	--salary IS NULL, IS NOT NULL
GROUP BY --çýktýda da ayný gruptaki kayýtlar tek satýr olarak görünür
	salary
ORDER BY 
	salary DESC;




--subquery
SELECT 
	salary
FROM 
	INSTRUCTOR
WHERE 
	salary IN (
	SELECT 
		salary
	FROM
		INSTRUCTOR
	WHERE ID =1 
	)
	