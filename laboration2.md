# Inlämningsuppgift 2 – Vetclinic

## Del A – Normalisering (LR 2)

### Uppgift 1 – Upprepning av data

Anna Bergs namn och telefonnummer upprepas på flera rader i tabellen. Om hon skulle byta telefonnummer och det endast 
uppdateras på ett ställe, skulle det finnas olika telefonnummer registrerade för samma person, alltså en uppdateringsanomali.
Det skulle kunna leda till att veterinärkliniken inte kan nå henne om de endast ser fel telefonnummer.

### Uppgift 2 – Skapa databasen

Se laboration2.sql.

### Uppgift 3 – Lägg in data

Se laboration2.sql.

Antal rader efter uppgift 3:
- owner: 4
- pet: 5
- visit: 7

## Del B – Skydda data (LR 4)

### Uppgift 4 – Constraints

NOT NULL, UNIQUE och CHECK implementerades redan vid skapandet
av tabellerna i uppgift 2. Se laboration2.sql.

### Uppgift 5 – Test av constraints

**Test 1: FOREIGN KEY**

Jag försökte ta bort en ägare som fortfarande har djur registrerade på sig.

Felmeddelande:
[23000][1451] Cannot delete or update a parent row: a foreign key constraint fails (`vetclinic`.`pet`, CONSTRAINT `pet_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `owner` (`owner_id`))

Databasen förhindrar att ägaren tas bort eftersom det finns djur som refererar till ägarens owner_id.
Detta säkerställer referensintegriteten.

**Test 2: CHECK**

Jag försökte registrera ett veterinärbesök för Misse med en negativ avgift på -350 kr.

Felmeddelande:
[HY000][3819] Check constraint 'visit_chk_1' is violated.

Databasen nekar registreringen eftersom avgiften måste vara större än eller lika med 0.
Detta förhindrar att ogiltiga avgifter registreras.

### Uppgift 6 – Transaktion

Se laboration2.sql.

## Del C – Java mot databasen (LR 5)
### Uppgift 7 – JDBC och JPA/Hibernate

**SQL från JDBC:**
select * from pet;


**SQL genererad av Hibernate:**
select
    p1_0.pet_id,
    p1_0.name,
    p1_0.owner_id,
    p1_0.species
from
    pet p1_0;

I JDBC skriver jag SQL-frågan själv och använder ett ResultSet för att manuellt hämta värden från respektive kolumn.
I JPA använder jag istället JPQL för att hämta Pet-entiteter. Hibernate översätter automatiskt JPQL-frågan till SQL
och mappar resultatet till Java-objekt.

En skillnad mellan SQL-frågorna är att Hibernate specificerar vilka kolumner som ska hämtas och automatiskt skapar ett 
alias för tabellen, medan min JDBC-fråga använder "*" för att hämta samtliga kolumner.

Båda lösningarna returnerar samma information, men med JPA behöver jag inte själv hantera ett ResultSet eller manuellt 
hämta värden från varje kolumn.

SQL-loggning aktiverades genom "hibernate.show_sql" i persistence.xml. Java-lösningarna är anpassade för 
databasstrukturen i G-delen, innan normaliseringen i uppgift 9 genomförs.

Eftersom jag påbörjade laborationen innan vi hade gått igenom JPA i undervisningen valde jag att avvakta med JPA-delen 
av uppgift 7 och istället gå vidare med uppgift 8–10 under tiden.
När jag återgick till uppgift 7 hade jag därför redan normaliserat databasen och ersatt kolumnen species med en foreign
key i uppgift 9... För att kunna testa JPA-lösningen utan att återställa normaliseringen skapade jag därför en 
tillfällig testdatabas med den ursprungliga strukturen för tabellen pet. Efter att jag verifierat att JPA-lösningen 
fungerade och returnerade samtliga fem djur, tog jag bort den tillfälliga testdatabasen och återställde 
databasanslutningen till vetclinic. Den normaliserade databasen från uppgift 9 förblev därmed oförändrad. 

Nästa gång ska jag inte göra uppgifter i "fel" ordning hehe, även om det ledde till en intressant problemlösning.

### Uppgift 8 – Säker JDBC-metod

Metoden findPetsByName(String name) söker efter djur med ett angivet namn.

SQL: select * from pet where name = ?;

Jag använde PreparedStatement och setString() för att binda parametern till SQL-frågan istället för att använda 
string concatenation vilket hade öppnat upp för en säkerhetsrisk (en s.k SQL-injection).
Min metod skyddar alltså mot SQL-injektion eftersom parametern behandlas som data och inte som SQL-kod.

Metoden testades genom anropet findPetsByName("Rex") och ("Bella"), vilket returnerade rätt sökresultat.

## Del D – Fördjupning (VG)
### Uppgift 9 – Normalisering av species

Innan normaliseringen lagrades artnamnen direkt i varje rad i tabellen "pet", vilket innebar att samma artnamn kunde 
förekomma flera gånger.

Om man exempelvis ville ändra artnamnet från "Hund" till "Dog" behövde man uppdatera samtliga rader där arten var Hund. 
Om man glömde att uppdatera en av dessa rader skulle databasen innehålla två olika benämningar för samma art, 
vilket leder till inkonsekvent data.

Efter normaliseringen lagras varje artnamn endast en gång i tabellen "species", och alla djur av samma art refererar 
till en och samma rad via en främmande nyckel (species_id). Detta förhindrar uppdateringsanomalier eftersom en ändring 
av artnamnet endast behöver göras på ett ställe. Det minskar även redundansen och risken för inkonsekvent data.

### Uppgift 10 – Denormalisering

Man kan medvetet välja att denormalisera en databas för att förbättra prestandan, framför allt när data läses ofta men 
sällan uppdateras. Ett exempel är en webbutik där kategorinamnet lagras direkt i produkttabellen trots att det redan 
finns i en separat kategoritabell. På så sätt kan man undvika en JOIN vid hämtning av produktinformation, 
vilket kan ge snabbare läsning. Nackdelen är att man återinför redundans och därmed ökar risken för uppdateringsanomalier
och inkonsekvent data.