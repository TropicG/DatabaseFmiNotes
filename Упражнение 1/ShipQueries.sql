use ships;

-- Напишете заявка, която извежда името на класа и държавата за всички класове с брой на оръдията, по-малък от 10
select class, country from classes where numguns < 10

-- Напишете заявка, която извежда имената на всички кораби, пуснати на вода преди 1918. Задайте псевдоним на колоната shipName
select name as shipName from ships where launched < 1918

-- Напишете заявка, която извежда имената на корабите, потънали в битка, и имената на битките, в които са потънали
select ship as shipName, battle from outcomes where result = 'sunk'

-- Напишете заявка, която извежда имената на корабите с име, съвпадащо с името на техния клас
select name from ships where name = class

-- Напишете заявка, която извежда имената на всички кораби, започващи с буквата R
select name from ships where name LIKE 'R%'

-- Напишете заявка, която извежда имената на всички кораби, чието име е съставено от точно две думи
select name from ships where name LIKE '__'