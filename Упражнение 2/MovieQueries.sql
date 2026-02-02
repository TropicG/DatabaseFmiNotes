use movies;

-- Напишете заявка, която извежда имената на актрисите, участвали в Terms of Endearment.
select starname from starsin join moviestar on starname = name where gender = 'F' AND movietitle = 'Terms of Endearment'

-- Напишете заявка, която извежда имената на филмовите звезди, участвали във филми на студио MGM през 1995 г
select starname from starsin join movie on movietitle = title where STUDIONAME = 'MGM' AND MOVIEYEAR = 1995