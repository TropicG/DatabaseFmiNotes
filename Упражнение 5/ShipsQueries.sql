use ships;

-- Напишете заявка, която извежда броя на класовете кораби.
select count(*) from classes 

-- Напишете заявка, която извежда средния брой на оръдията (numguns) за всички кораби, пуснати на вода (т.е. изброени са в таблицата Ships).
select avg(numguns) from Classes
join Ships on classes.class = ships.class
where launched is NOT NULL
 
-- Напишете заявка, която извежда за всеки клас първата и последната година, в която кораб от съответния клас е пуснат на вода.
select class, min(launched) as firstYear, max(launched) as LastYear from Ships
group by class

-- Напишете заявка, която за всеки клас извежда броя на корабите, потънали в битка.
select class, count(*) from Ships
join OUTCOMES on ship = name 
where result = 'sunk'
group by class

-- Напишете заявка, която за всеки клас с над 4 пуснати на вода кораба извежда броя на корабите, потънали в битка.
select class, count(name) from Ships s join Outcomes on ship = name
where result = 'sunk' and class in (select class from ships group by class having count(*) > 4)
group by class

-- Напишете заявка, която извежда средното тегло на корабите (displacement) за всяка страна. 
select country, avg(displacement) from Classes
group by country 