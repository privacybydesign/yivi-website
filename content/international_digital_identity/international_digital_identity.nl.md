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
    - image: /img/passport/1-add-data.jpg
      title: Paspoortgegevens toevoegen
      description: Begin met het selecteren van het toevoegen van je paspoortinformatie aan je Yivi-app.
    - image: /img/passport/2-credential-info.jpg
      title: Credential informatie
      description: Bekijk welke informatie wordt opgeslagen in je digitale credential.
    - image: /img/passport/3-scan-mrz.jpg
      title: MRZ-code scannen
      description: Scan de Machine Readable Zone (MRZ) onderaan je paspoort of voer handmatig je geboortedatum, vervaldatum en documentnummer in
    - image: /img/passport/4-start-nfc.jpg
      title: NFC-uitlezing starten
      description: Bereid je apparaat voor om de NFC-chip in je paspoort uit te lezen.
    - image: /img/passport/5-read-nfc.jpg
      title: NFC-gegevens uitlezen
      description: Houd je paspoort tegen je apparaat om de chipgegevens veilig uit te lezen.
    - image: /img/passport/6-read-nfc.jpg
      title: Chipgegevens verwerken
      description: De app en onze open-source server verifiëren en verwerken de cryptografische gegevens van je paspoort.
    - image: /img/passport/7-passport-credential.jpg
      title: Paspoort credential gereed
      description: Je digitale paspoort credential is nu klaar voor gebruik voor veilige identiteitsverificatie.

coverage:
  title: Ondersteunde landen en documenten
  introduction: |
    We ondersteunen alle landen die de standaard hebben geïmplementeerd zoals gespecificeerd door de International Civil Aviation Organization (ICAO), in Doc Series 9303 en aanwezig zijn in de Nederlandse of Duitse masterlijsten die door de overheid worden onderhouden.

    De volgende tabel toont een lijst van Europese lidstaten en internationale landen die geverifieerd zijn. In theorie is het aantal ondersteunde landen voor ID-kaarten groter, maar we onderhouden een gecureerde lijst van ID-kaarten waarvan we zeker weten dat ze werken.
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
    - name: China
      flag: 🇨🇳
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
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
        - status: not_supported
        - status: not_supported
    - name: Italië
      flag: 🇮🇹
      eu_member: true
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
    - name: Nederland
      flag: 🇳🇱
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: test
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
      Yivi ondersteunt paspoorten en ID-kaarten van meer dan 30 landen voor identiteitsverificatie.

      - **Paspoorten**: Volledig geverifieerd en beschikbaar voor alle vermelde landen. Deze kunnen worden gebruikt voor zowel leeftijdsverificatie als complete identificatie.
      - **ID-kaarten**: Geverifieerd en beschikbaar voor alle vermelde EU-lidstaten. In theorie is het aantal ondersteunde landen groter, maar we onderhouden een gecureerde lijst waarvan we zeker weten dat ze werken.
      - **Rijbewijzen**: Nederlandse rijbewijzen bevinden zich momenteel in de testfase. We onderzoeken de mogelijkheden om rijbewijzen van andere landen ook te ondersteunen.

  - title: Privacy en interoperabiliteit
    content: |
      Yivi biedt het beste van twee werelden:

      - **Idemix/IRMA-protocollen** bieden maximale privacy door middel van zero-knowledge proofs. Je kunt bijvoorbeeld bewijzen dat je ouder bent dan 18 jaar zonder je exacte geboortedatum te delen.
      - **OpenID4VP met SD-JWT credentials** zorgt voor maximale interoperabiliteit met andere digitale identiteitssystemen en voldoet aan de nieuwste internationale standaarden (eIDAS 2.0).

  - title: Contact en vragen
    content: |
      Voor vragen over specifieke landen, documenttypes of implementatie kun je contact opnemen met ons team via **support@yivi.app**.

---