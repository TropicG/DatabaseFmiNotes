use movies;

--  Да се изведе статистика за броя филмови звезди, родени в следните периоди:
-- Преди 1960
-- През 60-те
-- През 70-те
-- През 80-те 
-- Таблицата да има две колони – период (напр. ‘60s’) и брой родени.
select case 
			when year(birthdate) < 1960 then 'before 60s'
			when year(birthdate) >= 1960 and year(birthdate) < 1970 then '60s'
			when year(birthdate) >= 1970 and year(birthdate) < 1980 then '70s'
			when year(birthdate) >= 1980 and year(birthdate) < 1990 then '80s'
			else 'after 80s' end as decade_born, count(name) as people_num
from MovieStar
group by case 
			when year(birthdate) < 1960 then 'before 60s'
			when year(birthdate) >= 1960 and year(birthdate) < 1970 then '60s'
			when year(birthdate) >= 1970 and year(birthdate) < 1980 then '70s'
			when year(birthdate) >= 1980 and year(birthdate) < 1990 then '80s'
			else 'after 80s'
			end
			