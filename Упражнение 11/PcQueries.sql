use pc;

-- Създайте изглед, който показва кодовете, моделите и цените на всички лаптопи, PC-та и принтери.
-- Не премахвайте повторенията.
create view v_code_model_price_ALL(code, model, price)
as 
	select * from (select code, model, price from laptop UNION ALL select code, model, price from pc UNION ALL select code, model, price from printer) allProducts

-- Променете изгледа, като добавите и колона type (PC, Laptop, Printer)
-- Променете изгледа, като добавите и колона speed, която е NULL за принтерите
alter view v_code_model_price_ALL(code, model, price, speed, type)
as
	select * from (select code, model, price, speed, 'PC' as type from pc UNION ALL select code, model, price, speed, 'Laptop' as type from laptop UNION ALL select code, model, price , null, 'Printer' as type from Printer)

