use pc;
use pc;

-- Използвайки две INSERT заявки, съхранете в базата от данни факта, че персонален компютър модел 1100 е направен от производителя C, има процесор 2400 MHz, RAM 2048 MB, твърд диск 500 GB, 52x DVD устройство и струва $299.
-- Нека новият компютър има код 12. Забележка: моделът и CD са от тип низ.
insert into Product(model,maker,type) values ('1100', 'C', 'PC')
insert into PC(code, model, speed, ram, hd,cd, price) values (12, '1100', 2400, 2048, 500, '52', 299)

-- Да се изтрие всичката налична информация за компютри модел 1100.
delete from PC where model = 1100
delete from Product where model = 1100

-- За всеки персонален компютър се продава и 15-инчов лаптоп със същите параметри, но с $500 по-скъп. Кодът на такъв лаптоп е със 100 по-голям от кода на съответния компютър.
-- Добавете тази информация в базата.insert into laptop(code, model, speed, ram, hd, price, screen)select code+100, model, speed, ram, hd, price+500, 15from pc;-- виж как взима информацията директно от pc и базирано на нея добавя промени в лаптопа -- Да се изтрият всички лаптопи, направени от производител, който не произвежда принтери.
delete from Laptop where model in (select model from Product where type = 'Laptop'where maker is not in (select maker from Product where type = 'Printer'))

-- Производител А купува производител B. На всички продукти на В променете производителя да бъде А.
Update Product
set maker = 'A'
where maker = 'B'

-- Да се намали два пъти цената на всеки компютър и да се добавят по 20 GB към всеки твърд диск. Упътване: няма нужда от две отделни заявки.
update PC
set price = price / 2, hd = hd + 20*1024

-- За всеки лаптоп от производител B добавете по един инч към диагонала на екрана.
update Laptop
set screen = screen + 1
where moodel in (select model from Product where type = 'Laptop' and maker = 'B')
