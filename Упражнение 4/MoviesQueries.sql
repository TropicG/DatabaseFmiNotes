use movies;

-- Напишете заявка, която извежда името на студиото и имената на актьорите, участвали във филми, произведени от това студио, подредени по име настудио.
select name, starname from studio
join Movie ON name = studioname
join Starsin on movietitle = title
order by name 

-- Напишете заявка, която извежда имената на продуцентите на филмите, в които е играл Harrison Ford.
select distinct name from MOVIEEXEC
join Movie on PRODUCERC# = CERT#
join STARSIN on title = movietitle
where starname = 'Harrison Ford'

-- Напишете заявка, която извежда имената на актрисите, играли във филми на MGM.
select name from Moviestar 
join Starsin on name = starname 
join Movie on movietitle = title 
where gender = 'F' and studioname = 'MGM'

-- Напишете заявка, която извежда името на продуцента и имената на филмите, продуцирани от продуцента на ‘Star Wars’.
select name from MOVIEEXEC where CERT# in (select PRODUCERC# from Movie where title like '%Star Wars%')

-- Напишете заявка, която извежда заглавието, годината и името на продуцента на всеки филм.
-- Ако за даден филм продуцентът е неизвестен, за име да се използва стойността NULL.
select title, year, name from Movie 
right join MOVIEEXEC on CERT# = PRODUCERC#

-- Напишете заявка, която извежда заглавието, годината, името на продуцента, името на студиото и адреса на студиото на всеки филм.
-- Да се включат и филмите, за които продуцентът и/или студиото неизвестно.
select title, year, studioname from Movie
left join MOVIEEXEC on CERT# = PRODUCERC#
left join STUDIO on STUDIONAME = Studio.name

-- Напишете заявка, която извежда имената на актьорите, които не са участвали в нито един филм.
select name, MOVIETITLE from MovieStar 
left join StarsIN on name = starname 


