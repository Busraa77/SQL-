BEGIN TRANSACTION;

DECLARE @invoice TABLE ( --Geçici bir tablo deðiþkeni oluþturuyoruz.sadece id sütunu var
	id int);

DECLARE @invoice_id int;

INSERT INTO invoices (customer_id, total)
OUTPUT INSERTED.id INTO @invoice
VALUES (100,0);
/*Yeni eklenen faturanýn otomatik oluþturulan ID deðerini alýp 
@invoice tablo deðiþkenine kaydediyor.*/
SELECT
	@invoice_id = id
FROM @invoice;
/*Az önce @invoice tablosuna kaydettiðimiz 
ID deðerini normal deðiþkenimize aktarýyoruz.*/

INSERT INTO invoice_items (id, invoice_id, item_name, amount, tax)
VALUES (10, @invoice_id, 'Keyboard', 70, 0.08),
	   (20, @invoice_id, 'Mouse' , 50, 0.08);

UPDATE invoices 
SET total = (
	SELECT SUM(amount*(1+tax))
	FROM invoice_items
	WHERE invoice_id = @invoice_id
);
/*invoices	Fatura bilgilerini tutar (müþteri ID, toplam tutar).
invoice_items	Faturadaki ürünleri tutar.
@invoice	Yeni oluþturulan faturanýn ID'sini geçici olarak saklar.*/
COMMIT;--iþlemi kaydeder


/*Bunlarýn amacý bütün iþlemleri tek bir bütün olarak gerçekleþtirmek.

Örneðin fatura oluþturuldu ama ürünler eklenirken hata oluþtu. 
Böyle bir durumda ROLLBACK ile iþlemleri geri alabiliriz.*/
