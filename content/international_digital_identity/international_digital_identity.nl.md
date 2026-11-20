---
layout: international_digital_identity
title: Internationale digitale identiteit

introduction: |
  Yivi heeft een de standaard gezet voor privacy-vriendelijke digitale identiteit die internationaal werkt. Onze oplossing ondersteunt tientallen landen en biedt gebruikers een echte keuze in hoe ze hun identiteitsinformatie over grenzen heen delen. Met deze feature kan iedereen met een paspoort nu zeer privacy-vriendelijke digitale credentials aanmaken in Yivi. Deze credentials maken veilige identiteitsverificatie, leeftijdsverificatie en tal van andere gebruikssituaties mogelijk, terwijl gebruikers controle over hun persoonlijke gegevens krijgen.

  #### Ongeëvenaarde privacy en interoperabiliteit
  Wat Yivi onderscheidt is onze dual-protocol benadering: we bieden zowel IRMA/Idemix credentials voor maximale privacy als OpenID4VP/SD-JWT VC credentials voor brede interoperabiliteit. Dit betekent dat gebruikers de technologie kunnen kiezen die het beste bij hun behoeften past, of ze nu prioriteit geven aan cryptografische privacygaranties of aan compatibiliteit met opkomende internationale standaarden.
  
  Geen enkel ander digitaal identiteitsplatform biedt momenteel deze combinatie van privacytechnologieën. Waar andere aanbieders zich uitsluitend richten op interoperabiliteit of gebruikers vastleggen in propriëtaire systemen, levert Yivi beide: cryptografisch sterke privacybescherming door middel van selective-disclosure en compatibiliteit met ontwikkelende Europese en internationale identiteitskaders.

how_it_works:
  title: Hoe het werkt
  steps:
    - image: /img/id/01_add_data_id.png
      title: Gegevens toevoegen
      description: Voeg de gegevens van je identiteitskaart toe aan Yivi. Je kiest zelf welke credentials je ophaalt.
    - image: /img/id/02_id_mrz.png
      title: MRZ-code scannen
      description: Scan de Machine Readable Zone onderaan je ID-kaart om het document te identificeren.
    - image: /img/id/03_id_start_scan.png
      title: NFC-chip lezen
      description: Houd de achterkant van je telefoon tegen je ID-kaart om de beveiligde NFC-chip te lezen.
    - image: /img/id/04_id_scanning.png
      title: Scannen
      description: De app leest cryptografisch beveiligde gegevens rechtstreeks uit de chip van je document.
    - image: /img/id/05_id_face_verification.png
      title: Gezichtsverificatie
      description: Verifieer met een korte gezichtsscan dat jij de rechtmatige eigenaar van het document bent.
    - image: /img/id/06_id_add_credential.png
      title: Credential toevoegen
      description: Bevestig het toevoegen van je ID-kaart credential. Klaar voor gebruik.

coverage:
  title: Gebruikers uit de volgende landen zijn u reeds voorgegaan
  introduction: |
    Elk land dat de standaard volgt zoals gespecificeerd door de International Civil Aviation Organization (ICAO), in Doc Series 9303, werkt voor zowel paspoorten als ID-kaarten, mits het aanwezig is in de Nederlandse of Duitse masterlijsten die door de overheid worden onderhouden.

    We hebben gebruik gezien vanuit de volgende landen:
  table:
    headers:
      country: Land
      documents:
        - name: Paspoort
        - name: ID-kaart
        - name: Rijbewijs

  statuses:
    verified: Geverifieerd
    implemented: Geïmplementeerd

    test: Test
    not_supported: Niet Ondersteund


  countries:
    - name: Australië
      flag: 🇦🇺
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: België
      flag: 🇧🇪
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Bulgarije
      flag: 🇧🇬
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Chili
      flag: 🇨🇱
      eu_member: false
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: China
      flag: 🇨🇳
      eu_member: false
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Cyprus
      flag: 🇨🇾
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Denemarken
      flag: 🇩🇰
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Duitsland
      flag: 🇩🇪
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Estland
      flag: 🇪🇪
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Finland
      flag: 🇫🇮
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Frankrijk
      flag: 🇫🇷
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Griekenland
      flag: 🇬🇷
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Hongarije
      flag: 🇭🇺
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Ierland
      flag: 🇮🇪
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Iran
      flag: 🇮🇷
      eu_member: false
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Italië
      flag: 🇮🇹
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Japan
      flag: 🇯🇵
      eu_member: false
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Kroatië
      flag: 🇭🇷
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Letland
      flag: 🇱🇻
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Litouwen
      flag: 🇱🇹
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Luxemburg
      flag: 🇱🇺
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Malta
      flag: 🇲🇹
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Marokko
      flag: 🇲🇦
      eu_member: false
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Nederland
      flag: 🇳🇱
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: verified
    - name: Oeganda
      flag: 🇺🇬
      eu_member: false
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Oekraïne
      flag: 🇺🇦
      eu_member: false
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Oostenrijk
      flag: 🇦🇹
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Polen
      flag: 🇵🇱
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Portugal
      flag: 🇵🇹
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Roemenië
      flag: 🇷🇴
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Servië
      flag: 🇷🇸
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: Slowakije
      flag: 🇸🇰
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Slovenië
      flag: 🇸🇮
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Spanje
      flag: 🇪🇸
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Thailand
      flag: 🇹🇭
      eu_member: false
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Tsjechië
      flag: 🇨🇿
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Turkije
      flag: 🇹🇷
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: Verenigd Koninkrijk
      flag: 🇬🇧
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: Verenigde Staten
      flag: 🇺🇸
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: Zuid-Korea
      flag: 🇰🇷
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: Zweden
      flag: 🇸🇪
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported

additional_info:
  - title: Over internationale digitale identiteit
    content: |
      Yivi ondersteunt drie documenttypes voor identiteitsverificatie: paspoorten, ID-kaarten en rijbewijzen. Gebruikers uit tientallen landen zijn u reeds voorgegaan.

      - **Paspoorten en ID-kaarten**: Elk land dat de ICAO-specificatie (Doc Series 9303) volgt werkt. Deze kunnen worden gebruikt voor zowel leeftijdsverificatie als complete identificatie.
      - **Rijbewijzen**: Nederlandse rijbewijzen worden volledig ondersteund. We onderzoeken de mogelijkheden om rijbewijzen van andere landen ook te ondersteunen.

  - title: Privacy en interoperabiliteit
    content: |
      Yivi biedt het beste van twee werelden:

      - **Idemix/IRMA-protocollen** bieden maximale privacy door middel van zero-knowledge proofs. Je kunt bijvoorbeeld bewijzen dat je ouder bent dan 18 jaar zonder je exacte geboortedatum te delen.
      - **OpenID4VP met SD-JWT credentials** zorgt voor maximale interoperabiliteit met andere digitale identiteitssystemen en voldoet aan de nieuwste internationale standaarden (eIDAS 2.0).

  - title: Contact en vragen
    content: |
      Voor vragen over specifieke landen, documenttypes of implementatie kun je contact opnemen met ons team via **support@yivi.app**.

---