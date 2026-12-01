# Inlämningsuppgift 2 – Vetclinic

## Del A – Normalisering (LR 2)

### Uppgift 1 – Upprepning av data

Anna Bergs namn och telefonnummer upprepas på flera rader i tabellen. Om hon skulle byta telefonnummer och det endast 
uppdateras på ett ställe, skulle det finnas olika telefonnummer registrerade för samma person, alltså en uppdateringsanomali.
Det skulle kunna leda till att veterinärkliniken inte kan nå henne om de endast ser fel telefonnummer.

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


### Uppgift 8 – Säker JDBC-metod

Metoden findPetsByName(String name) söker efter djur med ett angivet namn.

SQL: select * from pet where name = ?;

Jag använde PreparedStatement och setString() för att binda parametern till SQL-frågan istället för att använda 
string concatenation vilket hade öppnat upp för en säkerhetsrisk (en s.k SQL-injection).
Min metod skyddar alltså mot SQL-injektion eftersom parametern behandlas som data och inte som SQL-kod.

Metoden testades genom anropet findPetsByName("Rex") och ("Bella"), vilket returnerade rätt          sökresultat.