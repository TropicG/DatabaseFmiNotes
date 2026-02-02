--use ships;

-- Дефинирайте изглед BritishShips, който извежда за всеки  британски кораб неговия клас, тип, брой оръдия, калибър, водоизместимост и годината, в която е пуснат на вода.
--create view v_Britishships(class,type,numguns,bore,displacement,launched)
--as 
--	select c.class, type, numguns, bore, displacement, launched from Classes c join Ships s on c.class = s.class where country = 'Gt.Britain'

-- Напишете заявка, която използва изгледа от предната задача, за да покаже броя оръдия и водоизместимост на британските бойни кораби (type = 'BB'), пуснати на вода преди 1919.
select numguns, displacement
from v_Britishships
where type = 'bb' and launched < 1919

-- Средната стойност на displacement за най-тежките класове кораби от всяка страна.
select c1.country, avg(displacement)
from classes c1
 where displacement >= (select max(displacement) from CLASSES c2 where c1.country = c2.country)
group by country

-- Създайте изглед за всички потънали кораби по битки.
create view v_sunkedships(ship, battle)
as
	select ship, battle from outcomes where result = 'sunk'

-- Въведете кораба California като потънал в битката при Guadalcanal чрез изгледа от задача 5.
-- За целта задайте подходяща стойност по премълчаване на колоната result от таблицата Outcomes.
insert into v_sunkedships(ship, battle)
values ('California', 'Guadalcanal')

-- Създайте изглед за всички класове с поне 9 оръдия.
-- Използвайте WITH CHECK OPTION. Опитайте се да промените през изгледа броя оръдия на класа Iowa последователно на 15 и на 5.
create view v_morethan9guns
as 
	select class from Classes where numguns >= 9
	with check option

-- Променете изгледа от задача 7, така че броят оръдия да може да се променя без ограничения.
drop view v_morethan9guns
create view v_morethan9guns
as
	select class from Classses where numguns >= 9
	with check option

-- Създайте изглед с имената на битките, в които са участвали поне 3 кораба с под 9 оръдия и от тях поне един е бил увреден.
create view v_defeat
as
	select o.battle, sum(o.result case result when 'sunk' then 1 else 0 end)
	from Outcomes o
	join Ships s on o.ship = s.name
	join Classes c on s.CLASS = c.CLASS
	group by batttle
	having count(*) >= 3 and 
