use movies;

-- Напишете заявка, която извежда имената на актрисите, които са също и продуценти с нетна стойност, по-голяма от 10 милиона.
select name from MOVIESTAR where gender = 'F' and name IN (select name from MOVIEEXEC where networth >10000000)

-- Напишете заявка, която извежда имената на тези филмови звезди, които не са продуценти.
select name from Moviestar where name NOT IN (select name from MOVIEEXEC)
