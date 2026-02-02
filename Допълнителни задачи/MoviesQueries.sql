use movies;

-- Всички филми, чието заглавие съдържа едновременно думите 'Star' и 'Trek' (не непременно в този ред).
-- Резултатите да се подредят по година (първо най-новите филми), а филмите от една и съща година - по азбучен ред.
select year, title from movie where title like '%Star%' and title like '%Trek%'
order by year desc, title 

-- Заглавията и годините на филмите, в които са играли звезди, родени между 1.1.1970 и 1.7.1980.
select movietitle, movieyear from starsin where starname in (select starname from MOVIESTAR where BIRTHDATE > '1.1.1970' and BIRTHDATE < '1.7.1980')

