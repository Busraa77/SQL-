USE universite;
GO

--sorguyu kaydeterek tutan bir saklý yordam (stored procedure) 
CREATE PROCEDURE uspProductList
AS
BEGIN
	SELECT 
		product_name,
		list_price
	FROM 
		production.products
	ORDER BY 
		product_name;
END;


--prosedüre ulaþma
EXECUTE uspProductList;

--saklý yordamý deðiþtirme
ALTER PROCEDURE uspProductList
	AS
	BEGIN
		SELECT
			product_name,
			list_price
		FROM
			production.products
		ORDER BY 
			list_price
	END;


--silmek için
DROP PROCEDURE uspProductList;

--tek parametreli  @ prosedürü çalýþtýrýrken dýþarýdan vereceðimiz bir deðer
ALTER PROCEDURE uspProductList(@min_list_price AS DECIMAL)
AS
BEGIN
	SELECT
		product_name,
		list_price
	FROM 
		production.products
	WHERE
		list_price >= @min_list_price
	ORDER BY
		list_price;
END;

EXEC uspProductList 100; -- liste fiyatlarý 100'den büyük veya eþit olan tüm ürünler



ALTER PROCEDURE uspProductList(
	@min_list_price AS DECIMAL,
	@max_list_price AS DECIMAL,
	@name AS VARCHAR(max)
)
AS 
BEGIN
	SELECT
		product_name,
		list_price
	FROM
		production.products
	WHERE
		list_price >= @min_list_price AND
		(@max_list_price IS NULL OR list_price <= @max_list_price) AND
		product_name LIKE '%' +@name + '%'
	ORDER BY 
		list_price;
END;

EXECUTE uspProductList
@min_list_price=9000.00,
@max_list_price=40000.00,
@name='Bike';





--DEÐÝÞKEN TANIMLAMA
DECLARE @model_year SMALLINT,
		@product_count INT;

--DEÐÝÞKENE DEÐER ATAMA
SET @model_year = 2025;
SET @product_count = (
	SELECT
		COUNT(*)
	FROM
		production.products
);

SELECT @product_count AS product_count; --veya PRINT

SELECT 
	product_name,
	model_year,
	list_price
FROM 
	production.products
WHERE
	model_year=@model_year
ORDER BY
	product_name;




--OUTPUT: Dýþarýya deðer döndürme

CREATE PROCEDURE uspFindProductbyModel
	@model_year SMALLINT,
	@product_count INT OUTPUT --Saklý yordamýn dýþarýya döndüreceði ürün sayýsý.
AS
BEGIN
	SELECT
		product_name,
		list_price
	FROM 
		production.products
	WHERE
		model_year=@model_year;
	SELECT @product_count=@@ROWCOUNT;
END;



DECLARE @total INT;

EXEC uspFindProductByModel
    2025,
    @total OUTPUT;

SELECT @total;






--if else begin {} end

BEGIN 
	DECLARE @sales INT;

	SELECT 
		@sales = SUM(list_price*quantity)
	FROM
		sales.order_items i
		INNER JOIN sales.orders o ON o.order_id = i.order_id
	WHERE
		YEAR(order_date) = 2018;

	SELECT @sales;

	IF @sales > 1000000
	BEGIN
		PRINT 'Great!'
	END
	ELSE
	BEGIN
		PRINT 'Ew'
	END
END


