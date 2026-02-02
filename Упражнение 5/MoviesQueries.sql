use movies;

-- за всеки актьор/актриса изведете броя на различните студиа, с които са записвали филми
select starname, count(distinct studioname) from STARSIN
join movie on movie.title = MOVIETITLE and MOVIE.year = movieyear 
group by starname 

-- Изведете имената на актьорите, участвали в поне три филма след 1990 г.
select starname
from starsin
where movieyear>1990
group by starname
having count(*)>=3;