-- Del A: Normalisering
-- Uppgift 2: Skapa databasen

drop database if exists vetclinic;
create database vetclinic;
use vetclinic;

create table owner(
    owner_id int primary key auto_increment,
    name varchar(255) not null,
    phone varchar(20) unique not null
    );

create table pet(
    pet_id   int primary key auto_increment,
    name     varchar(255) not null,
    species  varchar(50),
    owner_id int,
    foreign key (owner_id) references owner (owner_id)
);

create table visit(
    visit_id int primary key auto_increment,
    pet_id int,
    visit_date date,
    diagnosis varchar(255),
    fee decimal(10,2) check (fee >= 0),
    foreign key (pet_id) references pet(pet_id)
);

-- Uppgift 3, insert data

insert into owner (name, phone)
values ('Anna Berg','070-1111111'),
        ('Erik Holm','070-2222222'),
        ('Sara Lind','070-3333333');

select * from owner;

insert into pet(name, species, owner_id)
    values ('Rex','Hund',1),
           ('Misse','Katt',1),
           ('Bella','Hund',2),
            ('Pelle','Kanin',3);

select * from pet;

insert into visit(pet_id, visit_date, diagnosis, fee)
        values (1,'2026-01-10','Vaccination',450),
               (1, '2026-03-02', 'Klokklippning', 150),
               (2, '2026-02-14', 'Öroninflammation', 600),
               (3, '2026-01-20', 'Hälta', 800),
               (3, '2026-04-05', 'Kontroll', 300),
               (4, '2026-02-28', 'Tandkontroll', 350);

insert into owner (name, phone)
        values ('Laura Nylander','0730123456');

insert into pet(name, species, owner_id)
        values('Santos','Katt','7'); -- jag fick ID '7' för jag råkade köra insert into owner 2 gånger tidigare

insert into visit(pet_id, visit_date, diagnosis, fee)
        values(5,'2026-10-09','Hypertyreos', 500);



