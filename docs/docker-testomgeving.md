# Docker-testomgeving

Deze configuratie maakt een lege, zelfstandige testomgeving. De live website en
haar database worden niet benaderd. SQL Server Developer is uitsluitend bedoeld
voor ontwikkeling/testen, niet voor productie. Vereist: x86-64, Docker Engine met
Compose v2 op Linux Mint, of Docker Desktop met Linux-containers op Windows.
De Windows-VM op de Mint-laptop is niet nodig.

## Eerste start

Voer onderstaande opdrachten uit vanuit de projectmap. Op Windows kan dit in
PowerShell; op Linux in de terminal.

1. Kopieer `.env.example` naar `.env`. Vul `SQL_PASSWORD` in met een lang,
   willekeurig wachtwoord met hoofdletters, kleine letters en cijfers (geen
   puntkomma of aanhalingstekens). Deel dit bestand niet.
2. Maak een afzonderlijk wachtwoord voor bezoekers van de testomgeving:

   ```sh
   docker run --rm -it caddy:2 caddy hash-password
   ```

   Voer het wachtwoord interactief in. Plak de resulterende hash in `.env` bij
   `TEST_PASSWORD_HASH`, tussen enkele aanhalingstekens. Gebruikersnaam: `tester`.
   Dit wachtwoord staat los van het beheerdersaccount van het framework.
3. Bouw en start:

   ```sh
   docker compose up -d --build
   docker compose ps -a
   docker compose logs --tail=50 migrate app
   ```

   De eerste build kan enkele minuten duren. De migratiecontainer maakt de
   database en tabellen aan en hoort daarna met status `Exited (0)` te stoppen.
   Als de migratie mislukt, start de applicatie niet. Wijzigingen gelden alleen
   voor de eigen Docker-testdatabase.
4. Maak interactief een frameworkbeheerder aan:

   ```sh
   docker compose run --rm --no-deps app --create-admin
   ```

   Het framework vraagt om gebruikersnaam en wachtwoord. Geef wachtwoorden niet
   mee in opdrachten of chatberichten.
5. Open **https://localhost:8443**, voer eerst de testtoegang in en meld je daarna
   bij Beheer aan. Configureer de website, schakel die in en voeg testproducten toe.

## Lokaal certificaat

Caddy gebruikt een lokale certificaatautoriteit. De browser vertrouwt die niet
standaard. Exporteer het publieke rootcertificaat en importeer dit als vertrouwde
certificaatautoriteit in de browser van de testcomputer:

```sh
docker compose cp proxy:/data/caddy/pki/authorities/local/root.crt ./hdwebframework-test-root.crt
```

Importeer alleen dit publieke certificaat van je eigen container; deel geen
private sleutels. De URL is bewust aan `127.0.0.1` gebonden en is dus alleen op de
Docker-computer bereikbaar. SQL Server en de backend hebben geen openbare poort.
De proxy verzorgt HTTPS en vertrouwt de backend als interne dienst. De backend
accepteert doorgestuurde headers uitsluitend binnen deze afgeschermde opzet;
publiceer de backendpoort niet rechtstreeks.

## Een testlink delen

Er wordt nog geen externe URL aangemaakt. Na de lokale test kan een beveiligde
tunnel worden ingericht naar deze HTTPS-poort. De tunnel moet het lokale
certificaat vertrouwen en de origin-host `localhost` gebruiken. Houd het extra
testwachtwoord actief. Open hiervoor geen databasepoort of routerpoort.
De proxy geeft alle antwoorden een `X-Robots-Tag: noindex, nofollow, noarchive`;
het toegangswachtwoord voorkomt bovendien openbare toegang. Gebruik geen echte
klantgegevens. De laptop moet aanblijven; schakel slaapstand uit.

## Bijwerken, stoppen en gegevens

```sh
docker compose up -d --build
docker compose stop
docker compose start
```

Database en geüploade afbeeldingen staan in het volume `database` (afbeeldingen
worden door dit framework in de database opgeslagen). Beveiligingssleutels staan
in `app-data`, Caddy-certificaten in `caddy-data`. Containervervanging behoudt deze
volumes. **Gebruik niet `docker compose down -v` als je de gegevens wilt bewaren.**
Een volume is geen back-up: maak voor belangrijke testgegevens een SQL-back-up
en bewaar ook de beveiligingssleutels apart. Importeer niet zomaar een kopie van
de productiedatabase: die kan accounts, e-mailwachtrijen en echte API-sleutels
bevatten. Een nieuwe database heeft e-mailverzending standaard uitgeschakeld.

Het databasewachtwoord in `.env` wijzigen wijzigt niet automatisch het wachtwoord
in een al bestaand SQL Server-volume. Bewaar `.env` veilig.

## Controle

Controleer na de eerste start: beheerlogin, instelling opslaan, product aanmaken,
afbeelding uploaden en behouden na `docker compose restart`, en geen toegang tot
de website zonder het testwachtwoord. De containerbuild en eerste SQL-migratie
moeten op een computer met Docker nog daadwerkelijk worden uitgevoerd.
