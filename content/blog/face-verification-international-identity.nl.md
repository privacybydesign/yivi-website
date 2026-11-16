---
title: "Gezichtsverificatie is live: betrouwbaar internationaal identiteitsbewijs in Yivi"
date: 2026-08-26
draft: false
author: "Yivi Team"
description: "Yivi controleert nu met een korte gezichtsscan of jij de rechtmatige eigenaar bent van je paspoort, ID-kaart of rijbewijs, en overbrugt zo het gat tussen een geldig document en een geverifieerd persoon."
featured_image: "/img/blog/banner-gezichtsverificatie.png"
tags: ["gezichtsverificatie", "internationale digitale identiteit", "paspoort", "ID-kaart", "KYC", "identiteits wallet", "eIDAS 2.0"]
---

## Een geldig document is niet hetzelfde als een geverifieerd persoon

Sinds we paspoort- en ID-kaartondersteuning introduceerden in Yivi, kan vrijwel iedereen met een modern paspoort met chip de beveiligde chip in het document uitlezen en omzetten in een privacyvriendelijke credential in de identiteits wallet. Dat bewees al iets belangrijks: het document is echt, de gegevens erin zijn niet gemanipuleerd, en het is uitgegeven door een vertrouwde autoriteit.

Wat het nog niet bewees, was iets anders: dat de persoon die de telefoon vasthoudt ook daadwerkelijk de eigenaar van dat document is. Een geldig document kan worden geleend, gevonden of gestolen. Precies dat gat, tussen "er bestaat een geldig document" en "dit document is van de persoon die nu voor me staat", wordt nu gedicht met gezichtsverificatie.

We zijn er trots op om aan te kondigen dat gezichtsverificatie live staat in Yivi. Bij het toevoegen van een paspoort, ID-kaart of Nederlands rijbewijs doorloopt de gebruiker nu een korte gezichtsscan die bevestigt dat hij of zij de rechtmatige eigenaar van het document is, voordat de credential aan de wallet wordt toegevoegd.

## Zo werkt het

Het toevoegen van een document aan je Yivi wallet bestaat nu uit zes stappen. Klik ze hieronder door:

{{< id-steps >}}

Die vijfde stap is nieuw, en juist die stap maakt het hele proces van begin tot eind betrouwbaar. De chip bewijst dat het document echt is. De gezichtsscan bewijst dat het document van jou is.

## Welke documenten worden ondersteund

Gezichtsverificatie werkt voor alle documenttypen die Yivi al ondersteunt:

- **Paspoorten en ID-kaarten** uit elk land dat de [ICAO-specificatie (Doc Series 9303)](/international_digital_identity/) volgt, mits het uitgevende land voorkomt in de Nederlandse of Duitse overheidsmasterlijsten. In de praktijk betekent dit dat vrijwel elk internationaal paspoort met chip werkt, want de standaard voor het biometrische paspoort is wereldwijd hetzelfde, van de hele Europese Unie tot Australië, China, Japan, Marokko, Thailand, Oekraïne, het Verenigd Koninkrijk, de Verenigde Staten en verder.
- **Nederlandse rijbewijzen**, die vandaag volledig worden ondersteund. We onderzoeken de mogelijkheden om ook rijbewijzen uit andere landen te ondersteunen.

Voor het volledige, actuele overzicht van ondersteunde landen en documenttypen verwijzen we naar onze [pagina over internationale digitale identiteit](/international_digital_identity/).

## Waarom dit ertoe doet

Voor organisaties die Yivi gebruiken voor onboarding of identiteitscontroles verhoogt gezichtsverificatie het betrouwbaarheidsniveau van elke credential die op deze manier wordt uitgegeven, zonder dat dit extra drempels opwerpt voor de gebruiker. Een paar concrete toepassingen:

- **Hoogwaardige KYC en onboarding**: financiële instellingen en andere gereguleerde organisaties kunnen erop vertrouwen dat de persoon die de onboarding doorloopt daadwerkelijk de eigenaar van het document is, en niet iemand die een document gebruikt dat niet van hem of haar is.
- **Grensoverschrijdend identiteitsbewijs**: omdat de onderliggende documentcontrole al internationaal werkt, maakt gezichtsverificatie dat internationale bewijs echt betrouwbaar, waardevol voor organisaties met klanten of medewerkers in meerdere landen.
- **Leeftijdsverificatie**: bewijs dat je oud genoeg bent voor een dienst, met de zekerheid dat het document, en nu ook het gezicht erachter, daadwerkelijk bij die persoon hoort.
- **Voorkomen van misbruik van gestolen of geleende documenten**: een gestolen of geleend paspoort of ID-kaart kan de chipcontrole doorstaan, maar niet de gezichtscontrole.

## Privacy blijft voorop staan

Het toevoegen van een gezichtsscan aan het proces verandert niets aan waar Yivi voor staat. De gezichtsverificatie zelf draait op ons eigen cluster, gehost op Europese servers in Nederland, niet op infrastructuur van een derde partij buiten de EU. Er wordt niets bewaard: je gezichtsscan wordt alleen verwerkt om de match met je document te bevestigen en daarna direct weer verwijderd. De credentials die daaruit voortkomen volgen nog steeds de dual-protocol aanpak van Yivi:

- **IRMA/Idemix credentials** voor maximale privacy, met zero-knowledge proofs waarmee je bijvoorbeeld kunt bewijzen dat je ouder bent dan 18 zonder je exacte geboortedatum prijs te geven.
- **OpenID4VP met SD-JWT VC credentials** voor brede interoperabiliteit, in lijn met de richting die Europa heeft ingezet met [eIDAS 2.0](/blog/private-eudi-wallet-opportunity/).

Gezichtsverificatie versterkt de betrouwbaarheid achter een credential. Het doet niets af aan de dataminimalisatie waar Yivi op is gebouwd. Jij bepaalt nog steeds wat je deelt, en met wie.

## Zelf uitproberen

Gezichtsverificatie staat vandaag live voor iedereen die een paspoort, ID-kaart of Nederlands rijbewijs toevoegt aan zijn of haar Yivi wallet. Wil je zien welke landen en documenten precies worden ondersteund, kijk dan op onze [pagina over internationale digitale identiteit](/international_digital_identity/). Ben je een organisatie die hoogwaardige onboarding of grensoverschrijdende identiteitsverificatie met Yivi wil verkennen, neem dan contact op met ons team via **support@yivi.app**.

---

## Meer informatie

- **Internationale digitale identiteit met Yivi:** [yivi.app/international_digital_identity](/international_digital_identity/)
- **Yivi paspoort credentials, oproep voor testen en feedback:** [Lees onze blog](/blog/passport/)
- **Yivi en de private EUDI-wallet:** [Lees onze blog](/blog/private-eudi-wallet-opportunity/)
- **Wat is Yivi:** [docs.yivi.app](https://docs.yivi.app/what-is-yivi)
- **Neem contact op:** [yivi.app/contact](https://yivi.app/contact/)
