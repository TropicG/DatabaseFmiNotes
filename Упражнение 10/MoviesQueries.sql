use movies;

--Да се направи така, че да не може два филма да имат еднаква дължина.
alter table MOVIE
add constraint PK_MOVIE PRIMARY KEY(title)

-- Да се направи така, че да не може едно студио да има два филма с еднаква дължина.
alter table STUDIO
add CONSTRAINT FK_STUDIO_MOVIE FOREIGN KEY(name) REFERENCES MOVIE(TITLE)


-- Изтрийте ограниченията, създадени в зад. 1.
alter table MOVIE
drop CONSTRAINT PK_MOVIE

alter table STUDIO
drop CONSTRAINT FK_STUDIO_MOVIE