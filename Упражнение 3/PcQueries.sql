use pc;

-- Напишете заявка, която извежда производителите на персонални компютри с честота на процесора поне 500 MHz.
select distinct maker from Product 
join Laptop on Product.model = Laptop.model
where speed > 500

-- Напишете заявка, която извежда лаптопите, чиято честота на CPU е по-ниска от честотата на който и да е персонален компютър.
select speed from Laptop where speed < all(select speed from PC)
-- тоест да се вземи тази чистота на лаптопа, която е по-малка от всички процесори на компютри

-- Напишете заявка, която извежда модела на продукта (PC, лаптоп или принтер) с най-висока цена.
select distinct model from (select model, price from pc UNION ALL select model, price from laptop UNION ALL select model, price from printer) AllProducts
where price >= all(select price from pc UNION ALL select price from laptop UNION ALL select price from printer)
-- взима модел и цена от обединение на всички таблица за лаптоп, компютър и принтер и след това проверява на кого цената е по голяма от обединение на всички таблици за компютър лаптоп и принтер


-- Напишете заявка, която извежда производителите на цветните принтери с най-ниска цена.
select distinct maker from Product
where model in (select model from Printer where color = 'y' and price <= all(select price from Printer where color = 'y'))


-- Напишете заявка, която извежда производителите на тези персонални компютри с най-малко RAM памет, които имат най-бързи процесори.
select distinct maker from Product
where model in (select model from  PC where ram <= all (select ram from PC)
and speed >= all(select speed from PC where ram <= all (select ram from PC)))
