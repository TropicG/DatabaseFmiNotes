--Създайте БД “test”.
create database test;
go 
use test;
go

-- Създайте следните таблици в нея:
-- Product(maker, model, type): моделът е низ от точно 4 символа, maker - точно един символ, type - низ до 7 символа 
-- Printer(code, model, color, price): code е цяло число, color е 'y' или 'n', по default е 'n', price цена с точност до 2 знака след запетаята
-- Classes(class,type): където class е до 50 символа, а type може да бъде 'bb' или 'bc'
create table Product (
	maker char(1),
	model char(4),
	type varchar(7)
);
create table Printer (
	code int,
	model char(4),
	color char(1) default 'n',
	price dec(9,2)
);
create table Classes (
	class varchar(50),
	type char(2)
)
-- Добавете редове с примерни данни към новосъздадените таблици. Добавете информация за принтер, за който знаем само кода и модела.
insert into Product(maker, model, type) values ('A', '1110', 'Laptop')
insert into Product(maker, model, type) values ('A', '5764', 'Pc')
insert into Product(maker, model, type) values ('B', '9821', 'Laptop')
insert into Printer values (5, '1104', NULL, NULL)

-- Добавете към Classes колона borre - число със знак число с плаваща запетая.
alter table Classes
add bore dec(2,2)

-- Напишете заявка, която премахва колоната price от Printer.alter table Printer
drop column price 

-- Изтрийте всички таблици и БД, които сте създали в това упражнение.
drop table Product;
drop table Classes;
drop table Printer;

use master 
go 
drop database test;
go

