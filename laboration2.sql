-- Del A: Normalisering
-- Uppgift 2: Skapa databasen

drop database if exists vetclinic;
create database vetclinic;
use vetclinic;

create table owner(owner_id int primary key auto_increment,
                    name varchar(255),
                    phone varchar(20) unique
            );

create table pet
(
    pet_id   int primary key auto_increment,
    name     varchar(255) not null,
    species  varchar(50),
    owner_id int,
    foreign key (owner_id) references owner (owner_id)
);

create table visit (
    visit_id int primary key auto_increment,
    pet_id int,
    visit_date date,
    diagnosis varchar(255),
    fee decimal(10,2) check (fee >= 0),
    foreign key (pet_id) references pet(pet_id)
);