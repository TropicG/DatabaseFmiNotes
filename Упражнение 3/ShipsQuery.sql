use ships;

-- Напишете заявка, която извежда страните, чиито класове кораби са с най-голям брой оръдия.
select distinct country from Classes where numguns <= all(select numguns from Classes)


-- Напишете заявка, която извежда имената на корабите с 16-инчови оръдия (bore).
select distinct name from Ships where class in (select class from Classes where bore = 16)

-- Напишете заявка, която извежда имената на битките, в които са участвали кораби от клас ‘Kongo’.
select distinct  battle from Outcomes where ship in (select ship from SHIPS where class = 'Kongo')