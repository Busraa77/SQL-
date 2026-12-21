
--CURSOR: Bir sorgunun döndürdüğü sonuç kümesindeki satırlar üzerinde dolaşmayı sağlayan bir nesnedir.
/*- Normal SELECT → 100 müşteriyi birlikte getirir.
- Cursor → İlk müşteriyi alır, işlem yapar; sonra ikinciye geçer, böyle devam eder.*/

/*
1. DECLARE CURSOR: Cursor tanımlanır.
2. OPEN: Cursor açılır.
3. FETCH NEXT: Sıradaki kayıt alınır.
4. WHILE: Kayıtlar bitene kadar döngü devam eder.
5. CLOSE: Cursor kapatılır.
6. DEALLOCATE: Cursor bellekten kaldırılır.
*/



--değişken tanımlama :cursor'dan okuyacağımız bilgileri saklayacak.
DECLARE
	@product_name VARCHAR(MAX),
	@list_price DECIMAL;

DECLARE cursor_product CURSOR
	FOR SELECT
			product_name, --cursorun dolaşacağı sorgular
			list_price
		FROM
			products;

OPEN cursor_product; --Sadece cursor'ı açtık. Henüz kayıt okumadık.

FETCH NEXT FROM cursor_product INTO 
	@product_name,
	@list_price;
	--Cursor'dan sıradaki ürünü alır ve bilgilerini değişkenlere aktarır.
WHILE @@FETCH_STATUS = 0 --son FETCH işlemi başarılı oldu, yani bir kayıt bulundu demektir.
	BEGIN
		PRINT @product_name + CAST(@list_price AS varchar)
		FETCH NEXT FROM cursor_product INTO --Cursor'dan sonraki ürünü al ve bilgilerini değişkenlere aktar.
		@product_name,
		@list_price;
	END;


CLOSE cursor_product; -- imleci kapat

DEALLOCATE cursor_product; --serbest bırak









/*TRIGGER: CREATE TRIGGER ifadesi, bir tablo üzerinde INSERT, DELETE veya 
UPDATE gibi bir olay gerçekleştiğinde otomatik olarak tetiklenen yeni 
bir tetikleyici (trigger) oluşturmanıza olanak tanır
*/


CREATE TABLE product_audits ( --Ürünlerde yapılan işlemlerin geçmişini tutan tablo.
    change_id INT IDENTITY PRIMARY KEY,
    product_id INT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    brand_id INT NOT NULL,
    category_id INT NOT NULL,
    model_year SMALLINT NOT NULL,
    list_price DEC(10,2) NOT NULL,
    updated_at DATETIME NOT NULL,
    operation CHAR(3) NOT NULL,
    CHECK (operation = 'INS' OR operation = 'DEL')
);

/*
- INS → Insert (ekleme)
- DEL → Delete (silme)
*/


CREATE TRIGGER trg_product_audit
ON production.products --Hangi tabloyu takip edeceğini belirtir.
AFTER INSERT, DELETE --Ürün eklendikten veya silindikten sonra çalışır.
AS
BEGIN
	SET NOCOUNT ON; --SET NOCOUNT ON, SQL Server'ın etkilenen satır sayısına ilişkin mesajları göstermesini engeller.
	INSERT INTO product_audits
	(
		product_id,
		product_name,
		brand_id,
		category_id,
		model_year,
		list_price,
		updated_at,
		operation
	)
	SELECT
		i.product_id,
		product_name,
		brand_id,
		category_id,
		model_year,
		i.list_price,
		GETDATE(),
		'INS'
	FROM
		inserted AS i
	UNION ALL --İki sorgunun sonuçlarını birleştirir. Tekrarlanan kayıtları silmez.
		SELECT
			d.product_id,
			product_name,
			brand_id,
			category_id,
			model_year,
			d.list_price,
			getdate(),
			'DEL'
		FROM
			deleted AS d;







