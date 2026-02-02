use movies;

-- Да се добави информация за актрисата Nicole Kidman. За нея знаем само, че е родена на 20-и юни 1967.
-- Insert into MovieStar (name, BIRTHDATE) values ('Nicole Kidman', '1967-06-20')

-- Да се изтрият всички продуценти с печалба (networth) под 10 милиона.) под 10 милиона.
-- delete from MOVIEEXEC where NETWORTH < 10000000

-- Да се изтрие информацията за всички филмови звезди, за които не се знае адресът.
-- delete from MOVIESTAR where ADDRESS = NULL

-- Да се добави титлата „Pres.“ Pres.“ пред името на всеки продуцент, който е и президент на студио.
-- update MOVIEEXEC
-- set name = 'Prec.' + name
-- where cert# in (select presc# from Studio)



