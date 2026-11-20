---
title: "De VOG in je Yivi wallet: bewijs dat de VOG echt van jou is"
date: 2026-09-08
draft: false
author: "Yivi Team"
description: "Met vog.yivi.app zet je de Verklaring Omtrent het Gedrag als kaartje in je Yivi wallet. De VOG wordt gecontroleerd bij validatie.nl en gekoppeld aan je bewezen identiteit, zodat een organisatie zeker weet dat de VOG hoort bij de persoon die hem toont."
featured_image: "/img/blog/vog-banner.png"
tags: ["VOG", "Verklaring Omtrent het Gedrag", "Justis", "validatie.nl", "identiteits wallet", "verifieerbare credentials", "screeningsprofiel", "identificatie"]
---

## Een document dat steeds opnieuw moet reizen

Jaarlijks geeft [Justis](https://www.justis.nl/producten/verklaring-omtrent-het-gedrag), de screeningsautoriteit van het ministerie van Justitie en Veiligheid, zo'n 1,8 miljoen Verklaringen Omtrent het Gedrag af. Een VOG laat zien dat je gedrag in het verleden geen bezwaar vormt voor een specifieke functie of taak: werken in de kinderopvang, in de zorg, als taxichauffeur, in het havengebied, of als vrijwilliger bij een van de ruim 26.000 sportclubs die ermee werken.

De aanvraag is inmiddels grotendeels digitaal. De werkgever zet de aanvraag klaar, de aanvrager logt in met DigiD, betaalt 33,85 euro en ontvangt de VOG na één tot vier weken op papier of als digitaal verzegelde pdf in de Berichtenbox van MijnOverheid. Daarna begint het eigenlijke probleem pas. De aanvrager stuurt de pdf door, of neemt het papier mee. De werkgever moet vervolgens controleren of het document echt is: bij papier met watermerk, hologram en uv-lamp, bij een pdf via [validatie.nl](https://www.justis.nl/producten/verklaring-omtrent-het-gedrag/informatie-over-de-vog-voor-werkgevers-en-organisaties/controleren-van-de-vog). Een screenshot of een foto is niet te controleren, en dat weten fraudeurs ook.

Die fraude is geen theoretisch risico. De Inspectie Gezondheidszorg en Jeugd ontving in 2023 [198 meldingen](https://www.nbbu.nl/nl/nieuws/diploma-en-vog-fraude-neemt-toe-wat-u-hiertegen-kunt-doen) van zorgverleners die werkten met vervalste diploma's, certificaten of VOG's, tegen 106 in 2022. In 2025 bleek een [veroordeelde controller](https://www.accountancyvanmorgen.nl/2025/10/13/veroordeelde-controller-kon-met-vervalste-vog-blijven-doorwerken/) met een vervalste VOG bij meerdere grote organisaties te hebben gewerkt.

En zelfs een echte VOG heeft een zwakke plek: het document zegt niets over de persoon die het aan je overhandigt of mailt. Een pdf is eindeloos door te sturen. Wie hem ontvangt moet dus altijd nog een identiteitsbewijs vragen en zelf de naam en geboortedatum vergelijken.

Machiel Tesser beschreef het onlangs treffend in zijn artikel [De VOG is geen documentprobleem. Het is een tussenruimteprobleem](https://www.linkedin.com/pulse/de-vog-geen-documentprobleem-het-een-machiel-tesser-svjce/). Het document zelf is prima. Het probleem ontstaat in de ruimte tussen organisaties: Justis heeft de beoordeling al gedaan, maar elke werkgever of vereniging moet die zekerheid helemaal opnieuw opbouwen. Dat leidt tot kopieën, e-mails, lokale registraties en steeds meer controles.

{{< callout label="Uit het artikel van Machiel Tesser" quote="Laat niet steeds het document reizen. Laat verifieerbaar bewijs stromen." >}}
Precies dat principe is de kern van een identiteits wallet. Een credential wordt één keer uitgegeven en kan daarna door de houder worden getoond aan wie het nodig heeft. Elke ontvanger controleert de cryptografische handtekening, niet het papier of de pdf.
{{< /callout >}}

## De VOG als kaartje in je Yivi wallet

Met [vog.yivi.app](https://vog.yivi.app) zet je je VOG als kaartje in je Yivi wallet. Je hebt daarvoor alleen de digitale VOG nodig die je als pdf van Justis hebt ontvangen. Zo werkt het:

1. **Upload je VOG.** Je kiest de originele, digitaal verzegelde pdf die je van Justis hebt gekregen. Het bestand wordt alleen tijdens de sessie bewaard, maximaal een uur, en niet opgeslagen.
2. **De VOG wordt gecontroleerd bij validatie.nl.** De dienst stuurt de pdf naar validatie.nl, de validatiedienst van het ministerie van Justitie en Veiligheid, die vaststelt dat het document echt is en niet is gewijzigd na afgifte. Een pdf die daar niet bekend is, of die is aangepast, komt niet verder. Pas na een positieve uitslag worden de gegevens uit de VOG gelezen: kenmerk, datum, naam, geboortedatum, doel en screeningsprofiel.
3. **Bewijs dat jij het bent.** Je bewijst je identiteit in de Yivi app met je BRP-persoonsgegevens, paspoort, identiteitskaart of rijbewijs. De dienst vergelijkt voornamen, achternaam en geboortedatum met wat er op de VOG staat.
4. **Het kaartje wordt uitgegeven.** Komen de gegevens overeen, dan wordt de VOG als kaartje aangeboden aan je Yivi app. Komen ze niet overeen, dan wordt het kaartje niet uitgegeven: alleen de persoon aan wie de VOG is afgegeven kan hem toevoegen. Na afloop staat het kaartje alleen op je telefoon en is de pdf uit de dienst verwijderd.

{{< figure src="/img/blog/vog.png" alt="De VOG als kaartje in de Yivi app, met per functieaspect van het screeningsprofiel Ja of Nee en een geldigheidsdatum" class="small-image" >}}

Het kaartje bevat wat een organisatie wil weten. Naast kenmerk, datum, naam en geboortedatum staat per functieaspect uit het [algemeen screeningsprofiel](https://www.justis.nl/producten/verklaring-omtrent-het-gedrag/informatie-over-de-vog-voor-werkgevers-en-organisaties/screeningsprofielen) of het is getoetst: bijvoorbeeld 84 zorg voor minderjarigen, 85 zorg voor hulpbehoevende personen, 63 vervoer van personen of 91 havengebied.

## Identificatie en VOG in één keer

Het echte verschil zit aan de kant van de ontvanger. Het kaartje in Yivi is niet zomaar een digitale kopie van de pdf. Het is uitgegeven nadat twee dingen zijn vastgesteld: de VOG is echt volgens validatie.nl, en de persoon die hem toevoegde heeft in Yivi bewezen dezelfde persoon te zijn als op de VOG staat. Wie het kaartje toont, is dus per definitie de houder van die VOG.

Een sportclub, kinderopvang of HR-afdeling toont een QR-code en vraagt in één sessie om de VOG, eventueel samen met andere gegevens uit de wallet, zoals een e-mailadres of telefoonnummer om de persoon aan het eigen dossier te koppelen. De houder ziet in de app precies wat er wordt gevraagd, keurt het goed, en de ontvanger heeft binnen seconden een cryptografisch gecontroleerd antwoord. Geen pdf om zelf te valideren, geen kopie van een identiteitsbewijs om te bewaren en geen handmatige vergelijking van namen en geboortedata. Tesser vat de winst in één zin samen: verificatie verschuift van weken naar seconden.

Voor de houder verandert er net zo veel. Wie als vrijwilliger bij twee verenigingen actief is, of als zzp'er voor meerdere opdrachtgevers werkt, laat steeds hetzelfde kaartje zien in plaats van steeds opnieuw de pdf op te zoeken en door te sturen. En bij elke keer delen bepaal je zelf welke gegevens de organisatie te zien krijgt.

## Wat organisaties ermee kunnen

- **Sportverenigingen en vrijwilligersorganisaties** controleren aan het begin van het seizoen in één keer de VOG van nieuwe trainers en begeleiders, met de zekerheid dat de VOG bij die persoon hoort, zonder kopieën van identiteitsbewijzen te hoeven bewaren.
- **Zorg en kinderopvang** koppelen de VOG-controle aan de onboarding, met precies de functieaspecten die voor de functie gelden, en herhalen die controle eenvoudig bij een nieuwe functie of periodieke herscreening.
- **Uitzendbureaus en detacheerders** controleren bij elke plaatsing hetzelfde kaartje opnieuw, in plaats van te vertrouwen op een pdf in het dossier.
- **Werkgevers in vervoer, logistiek en het havengebied** bouwen de controle in bestaande toegangs- en registratieprocessen, met dezelfde Yivi-integratie die ze ook voor inloggen of identificatie gebruiken.

## Privacy blijft voorop staan

Een VOG bevat gevoelige informatie, en juist daarom past het bij de manier waarop Yivi met gegevens omgaat. De geüploade pdf wordt niet bewaard en is na het uitgeven van het kaartje verwijderd. Het kaartje staat alleen op het toestel van de houder, niet in een centrale database. De houder bepaalt per sessie wat hij deelt: een sportclub die alleen wil weten of functieaspect 84 is getoetst, hoeft niet te zien welke andere aspecten op de VOG staan. De ontvanger moet als verifiër vooraf geregistreerd zijn en kan alleen de gegevens uitvragen waarvoor toestemming is gegeven, in lijn met de dataminimalisatie die [eIDAS 2.0](/blog/eidas-2-voor-gemeenten/) voorschrijft.

## Zelf uitproberen

Heb je een digitale VOG van Justis? Ga naar [vog.yivi.app](https://vog.yivi.app), upload de pdf en bewijs je identiteit met de Yivi app. Nog geen identiteitsgegevens in Yivi? Laad dan eerst je [paspoort, ID-kaart of rijbewijs](/international_digital_identity/), of haal je BRP-persoonsgegevens op.

Ben je een organisatie die veel met VOG's werkt en wil je de VOG-controle inbouwen in je eigen proces? Neem contact op met ons team via **support@yivi.app**.

---

## Meer informatie

- **De VOG toevoegen aan Yivi:** [vog.yivi.app](https://vog.yivi.app)
- **Machiel Tesser, De VOG is geen documentprobleem. Het is een tussenruimteprobleem:** [Lees het artikel op LinkedIn](https://www.linkedin.com/pulse/de-vog-geen-documentprobleem-het-een-machiel-tesser-svjce/)
- **Justis over de VOG:** [justis.nl](https://www.justis.nl/producten/verklaring-omtrent-het-gedrag)
- **Gezichtsverificatie in Yivi:** [Lees onze blog](/blog/face-verification-international-identity/)
- **Internationale digitale identiteit met Yivi:** [yivi.app/international_digital_identity](/international_digital_identity/)
- **Neem contact op:** [yivi.app/contact](https://yivi.app/contact/)
