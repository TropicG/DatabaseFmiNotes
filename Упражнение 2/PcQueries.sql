use pc;

-- Напишете заявка, която извежда производителя и честотата на процесора на лаптопите с размер на харддиска поне 9 GB.
select maker, laptop.speed from Product join Laptop on laptop.model = Product.model where hd >= 9

-- Напишете заявка, която извежда номер на модел и цена на всички продукти, произведени от производител с име ‘B’. Сортирайте резултата така, че първо да се изведат най-скъпите продукти.
(select Laptop.model, price from Laptop join Product on Product.model = Laptop.model where maker = 'B')
UNION
(select Pc.model, price from PC join Product on Product.model = PC.model where maker = 'B')
UNION
(select PRINTER.model, price from Printer join Product on Product.model = Printer.model where maker = 'B')
ORDER BY price desc

-- Напишете заявка, която извежда размерите на тези харддискове, които се предлагат в поне два компютъра.
select * from pc p1
join pc p2 on p1.hd = p2.hd and p1.code <> p2.code
-- свързва ти две таблици на компютрите една до друга и сравнява дали паметта им е равна, но кода различен

-- Напишете заявка, която извежда всички двойки модели на компютри, които имат еднаква честота на процесора и памет.
-- Двойките трябва да се показват само по веднъж, например ако вече е изведена двойката (i, j), не трябва да се извежда (j, i)
select distinct p1.model, p2.model
from pc p1
join pc p2 ON p1.speed = p2.speed and p1.ram = p2.ram
where p1.model < p2.model
-- Съединява  данните в таблицата, така да имаме само компютъри с еднаква бързина на процесора и рам памет
-- Накрая казваме, че моделът на втория компютър трябва да е по голям, за да може да няма двойки от вида <1232,1260> и <1260,1232>

