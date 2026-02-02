--use movies; 

-- Създайте изглед, който извежда имената и рождените дати на всички актриси.
create view v_actresses_MOVIESTAR(name, birthdate)
as
	select name, birthdate from MOVIESTAR where gender = 'F'

-- Създайте изглед, който за всяка филмова звезда извежда броя на филмите,в които се е снимала.
-- Ако за дадена звезда не знаем какви филми има, за нея да се изведе 0.
create view v_acttress_numFils_MOVIESTAR(name, numfilms)
as 
	select name, count(*) from MOVIESTAR group by name
