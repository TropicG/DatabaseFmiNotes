use pc;

-- Напишете заявка, която извежда средната честота на процесорите на компютрите.
select avg(speed) from pc;

-- Напишете заявка, която за всеки производител извежда средния размер на екраните на неговите лаптопи.
select maker, avg(laptop.screen) from product
join Laptop on product.model = laptop.model
group by maker

-- Напишете заявка, която извежда средната честота на лаптопите с цена над 1000.
select avg(speed) from laptop where price > 1000

-- Напишете заявка, която извежда средната цена на компютрите, произведени от производител ‘A’.
select avg(speed) from pc join Product on product.model = pc.model where maker= 'A'

-- Напишете заявка, която извежда средната цена на компютрите и лаптопите на производител ‘B’ (едно число).select avg(price) from (	select price from PC join Product on product.model = pc.model where maker = 'B'	UNION ALL	select price from Laptop join Product on product.model = laptop.model where maker = 'B') allPrices-- Напишете заявка, която извежда средната цена на компютрите според различните им честоти на процесоритеselect speed, avg(price)from pcgroup by speed-- Напишете заявка, която извежда производителите, които са произвели поне по 3 различни модела компютъраselect makerfrom Productwhere type = 'PC'group by makerhaving Count(*) >= 3-- Напишете заявка, която извежда производителите на компютрите с най-висока цена.select maker from Product where model in (select model from Pc where price = (select max(price) from pc))-- Напишете заявка, която извежда средната цена на компютрите за всяка честота, по-голяма от 800 MHz.select speed, avg(price)from pcwhere speed > 800group by speed-- Напишете заявка, която извежда средния размер на диска на тези компютри, произведени от производители, които произвеждат и принтери.select avg(hd) from Pc join Product on pc.model = product.modelwhere maker in (select maker from Product where type='Printer')-- Напишете заявка, която за всеки размер на лаптоп намира разликата в цената на най-скъпия и най-евтиния лаптоп със същия размер.select screen, max(price) - min(price) as difffrom Laptopgroup by screen