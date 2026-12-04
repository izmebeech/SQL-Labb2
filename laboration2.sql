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
               (1, '2026-03-02', 'Kloklippning', 150),
               (2, '2026-02-14', 'Öroninflammation', 600),
               (3, '2026-01-20', 'Hälta', 800),
               (3, '2026-04-05', 'Kontroll', 300),
               (4, '2026-02-28', 'Tandkontroll', 350);

insert into owner (name, phone)
        values ('Laura Nylander','0730123456');

-- jag fick ID '7' för jag råkade köra insert into owner 2 gånger tidigare, i en nyskapad databas skulle det bli ID 4
insert into pet(name, species, owner_id)
        values('Santos','Katt','7');

insert into visit(pet_id, visit_date, diagnosis, fee)
        values(5,'2026-10-09','Hypertyreos', 500);

select count(*) from owner;
select count(*) from pet;
select count(*) from visit;

-- Del B: Skydda data
-- Uppgift 4: Constraints
-- NOT NULL, UNIQUE och CHECK implementerades
-- redan vid skapandet av tabellerna i uppgift 2.

-- Uppgift 5: Testa databasens constraints

-- Test 1: Försöker ta bort en ägare som har registrerade djur
delete from owner
where owner_id = 1;

-- Test 2: Försöker registrera ett besök med negativ avgift
insert into visit(pet_id, visit_date, diagnosis, fee)
values (2, '2026-04-10', 'Tandkontroll', -350);

-- Uppgift 6: Transaktion
-- Registrerar en ny ägare och överför Misse till denne

start transaction;

insert into owner(name, phone)
values ('Emma Berglund', '070-4444444');

update pet
set owner_id = last_insert_id()
where pet_id = 2;

commit;

select * from owner;
select * from pet;

-- Del D:
-- Uppgift 9: Normalisering av species

create table species(
    species_id int primary key auto_increment,
    name varchar(50) not null unique

);

insert into species (name)
select distinct species from pet;

select * from species
order by species_id;

alter table pet
add column species_id int;

select * from pet;

update pet
join species on pet.species = species.name
set pet.species_id = species.species_id
where pet.species_id is null;

alter table pet
add foreign key (species_id)
references species (species_id);

-- making sure no data has been lost
select pet.name, pet.species, pet.species_id, species.name
from pet
left join species on pet.species_id = species.species_id;

alter table pet
drop column species;

select * from pet;

select pet.pet_id, pet.name, species.name as species, pet.owner_id
from pet
join species on pet.species_id = species.species_id;

