use movies

-- Напишете заявка, която извежда адреса на студио ‘MGM’
select address from STUDIO where name = 'MGM'

-- Напишете заявка, която извежда  рождената дата на актрисата Sandra Bullock
select birthdate from MOVIESTAR where name = 'Sandra Bullock'

-- Напишете заявка, която извежда имената на всички филмови звезди, които са участвали във филм през 1980, в заглавието на които има думата ‘Empire’
-- LIKE "%Empire%" означава да се вземат тези movietitle който съдържат Empire в името си 
select starname from STARSIN where movieyear = 1980 and movietitle LIKE '%Empire%'

-- Напишете заявка, която извежда имената на всички изпълнители на филми с нетна стойност над 10 000 000 долара
select name from MOVIEEXEC where NETWORTH > 10000000

-- Напишете заявка, която извежда имената на всички актьори, които са мъже или живеят в Malibu
select name from MOVIESTAR where gender = 'M' OR ADDRESS LIKE '%Malibu%'
