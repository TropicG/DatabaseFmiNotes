use ships;

-- Два британски бойни кораба (type = 'bb') от класа Nelson - Nelson и Rodney - са били пуснати на вода едновременно през 1927 г.
-- Имали са девет 16-инчови оръдия (bore) и водоизместимост от 34 000 тона (displacement).
-- Добавете тези факти към базата от данни.
insert into CLASSES(class, type, country, bore, DISPLACEMENT) values ('Nelson', 'bb', 'Gt.Britain', '16x', 34000)
insert into CLASSES(class, type, country, bore, DISPLACEMENT) values ('Nelson', 'bb', 'Gt.Britain', '16x', 34000)

insert into SHIPS(name, class, launched) values ('Nelson', 'Nelson', 1927)
insert into Ships(name, class, launched) values ('Nelson', 'Rodney', 1927)

-- Изтрийте от Ships всички кораби, които са потънали в битка 
delete from SHIPS where name in (select ship from Outcomes where RESULT = 'sunk')

-- Променете данните в релацията Classes така, че калибърът (bore) да се измерва в сантиметри (в момента е в инчове, 1 инч ~ 2.54 см) и водоизместимостта да се измерва в метрични тонове (1 м.т. = 1.1 т.)update Classesset bore = bore * 2.54, DISPLACEMENT = DISPLACEMENT / 1.1-- Изтрийте всички класове, от които има помалко от три кораба.delete from CLASSESwhere class in (select class from classes group by class having count(*) < 3)--Променете калибъра на оръдията и водоизместимостта на класа Iowa, така че да са същите като тези на класа Bismarck.Update CLASSES set bore = (select bore from classes where class = 'Bismarck'), displacement = (select displacement from classes where class = 'Iowa')where class = 'Iowa'