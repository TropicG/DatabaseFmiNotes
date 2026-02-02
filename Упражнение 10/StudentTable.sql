create database test
go
use test;
go

-- За всеки студент се съхранява следната информация:
-- факултетен номер - от 0 до 99999, първичен ключ;
-- име - до 100 символа;
-- ЕГН - точно 10 символа, уникално;
-- e-mail - до 100 символа, уникален;
-- рождена дата;
-- дата на приемане в университета - трябва да бъде поне 18 години след рождената;
-- За всички атрибути задължително трябва да има зададена стойност (PRIMARY KEY)не може NULL)
-- добавете валидация за e-mail адреса - да бъде във формат <низ>@<низ>.<низ>
create table Student (
	facNumber varchar(5) constraint PK_Student Primary Key,
	name varchar(100) NOT NULL,
	egn char(10) UNIQUE NOT NULL,
	email varchar(100) UNIQUE NOT NULL check (email like '%@%.%'),
	birthdate DATE NOT NULL,
	acceptanceDate DATE NOT NULL,

	CONSTRAINT CK_StudentAge check(year(acceptanceDate) - 18 >= year(birthdate)));

-- създайте таблица за университетски курсове уникален номер и име.
create table Courses (
	courseNum INTEGER PRIMARY KEY,
	name varchar(25) UNIQUE);

-- Всеки студент може да се запише в много курсове и във всеки курс може да има записани много студенти.
-- При изтриване на даден курс автоматично да се отписват всички студенти от него.
create table StudentCourses (
	courseNum INTEGER,
	studentFacNum varchar(5)
);

alter table StudentCouse
add ONSTRAINT FK_StudentCourses_Courses FOREIGN KEY(courseNum) REFERENCES Student(courseNum) ON DELETE CASCADE;




	

