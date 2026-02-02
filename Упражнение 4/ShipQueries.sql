use ships;

-- Напишете заявка, която за всеки кораб извежда името му, държавата, броя оръдия и годината на пускане (launched)
select name, country, numguns, launched from Ships
join Classes on classes.class = ships.class 

-- Напишете заявка, която извежда имената на корабите, участвали в битка от 1942 г. 
select ship from Outcomes
join battles on name = battle
where year(date) = 1942