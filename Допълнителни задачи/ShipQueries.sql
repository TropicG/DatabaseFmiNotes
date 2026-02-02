use ships;

-- Имената и годините на пускане на всички кораби, които имат същото име като своя клас.
select name, launched from ships where name in (select name from ships where class = name)

-- Имената на всички кораби, за които едновременно са изпълнени следните условия: (1) участвали са в поне една битка и (2) имената им (на корабите) започват с C или K. 
select name from ships where name in (select ship from outcomes) and name like 'C%' or  name like 'K%' 

-- Всички държави, които имат потънали в битка кораби.
select distinct country from classes 
join Ships on classes.class = ships.class
where Ships.name in (select ship from Outcomes where result = 'sunk')

-- Всички държави, които нямат нито един потънал кораб.select distinct country from classes 
join Ships on classes.class = ships.class
where Ships.name not in (select ship from Outcomes where result = 'sunk') 

-- (От държавен изпит) Имената на класовете, за които няма кораб, пуснат на вода (launched) след 1921 г. Ако за класа няма пуснат никакъв кораб, той също трябва да излезе в резултата.
select distinct classes.class from classes 
left join SHIPS on classes.class = ships.CLASS
where ships.name in (select name from ships where launched > 1921)

-- Името, държавата и калибъра (bore) на всички класове кораби с 6, 8 или 10 оръдия. Калибърът да се изведе в сантиметри (1 инч е приблизително 2.54 см)
select class, country, bore * 2.54 as bore from classes where numguns in (6,8,10)

-- Държавите, които имат класове с различен калибър (напр. САЩ имат клас с 14 калибър и класове с 16 калибър, докато Великобритания има само класове с 15).select distinct c1.country from CLASSES c1cross join Classes c2 where c1.bore <> c2.bore-- Страните, които произвеждат кораби с най-голям брой оръдия (numguns).select distinct country from CLASSES where numguns >= all(select numguns from classes)