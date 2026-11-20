---
title: "Coalitieakkoord 2026: Yivi kan leveren op de digitale ambities"
date: 2026-02-03
draft: false
author: "Yivi Team"
description: "Het coalitieakkoord 2026-2030 vraagt expliciet om privacyvriendelijke leeftijdsverificatie en digitale soevereiniteit. Yivi is de enige Nederlandse soevereine partij met een productie-bewezen, privacy-first oplossing voor leeftijdsverificatie."
featured_image: "/img/blog/ca-banner.png"
tags: ["coalitieakkoord", "leeftijdsverificatie", "sociale media", "privacy", "digitale soevereiniteit", "open source", "desinformatie"]
---

Op 30 januari 2026 werd het coalitieakkoord ["Aan de slag — Bouwen aan een beter Nederland"](https://www.kabinetsformatie2025.nl/documenten/2026/01/30/aan-de-slag---coalitieakkoord-2026-2030) gepresenteerd. Het akkoord bevat concrete ambities op het gebied van digitalisering, online veiligheid en digitale soevereiniteit. In dit artikel lichten we drie thema's uit waar Yivi direct op kan leveren: privacyvriendelijke leeftijdsverificatie, digitale soevereiniteit en de aanpak van desinformatie.

## Privacyvriendelijke leeftijdsverificatie voor sociale media

Het hoofdstuk "Veilig en gezond online" bevat een opvallend specifieke eis:

> "Een handhaafbare Europese minimumleeftijd van 15 jaar voor sociale media met privacyvriendelijke leeftijdsverificatie voor jongeren, zolang sociale media onvoldoende veilig zijn."

Het akkoord vraagt niet om willekeurige leeftijdscontrole — het vraagt om **privacyvriendelijke** leeftijdsverificatie. Dat onderscheid is cruciaal. De meeste bestaande oplossingen werken op een manier die haaks staat op die eis:

- **ID-upload systemen** vereisen dat gebruikers bij elke verificatie een kopie van hun identiteitsbewijs overhandigen aan een commerciële partij. Het uitlezen van een identiteitsdocument is op zich niet het probleem — het probleem ontstaat wanneer je bij elk social media platform, elke goksite en elke online dienst opnieuw je volledige ID moet afgeven. Zo ontstaan tientallen kopieën van je identiteitsgegevens bij evenzoveel partijen, elk een potentieel doelwit voor datalekken. Een volledige ID-upload is bovendien niet nodig voor leeftijdsverificatie: het vrijgeven van een afgeleid attribuut zoals "ouder dan 15" zou voldoende moeten zijn.
- **Gezichtsschatting (AI-based)** analyseert het gezicht van een gebruiker om de leeftijd te schatten. Dit vereist biometrische gegevensverwerking en is inherent onnauwkeurig en discriminerend.
- **Digitale identiteit via betaalmiddelen**, zoals iDIN, koppelt leeftijdsverificatie aan de bankrelatie van de gebruiker. Dit brengt meerdere problemen met zich mee: iDIN is [end-of-life](/blog/idin-discontinuation/) en wordt afgebouwd, lang niet alle banken zijn aangesloten — zelfs niet alle Nederlandse banken, laat staan buitenlandse, en je wilt de bank niet betrekken bij elke leeftijdscontrole op een social media platform of goksite — dat creëert een onnodige afhankelijkheid en een spoor van verificatiemomenten bij de bank.
- **Buitenlandse oplossingen** plaatsen de controle over Nederlandse burgergegevens bij partijen buiten onze jurisdictie.

Geen van deze methoden is privacyvriendelijk. Toch is dat precies wat het coalitieakkoord eist.

### Yivi is de enige Nederlandse oplossing die dit vandaag al levert

**Yivi is de enige Nederlandse soevereine partij die een productie-gebruikte, privacy-first leeftijdsverificatieoplossing klaar heeft.** Dit is geen theoretische mogelijkheid — Yivi wordt vandaag al in productie gebruikt voor leeftijdsverificatie.

Yivi leest dezelfde identiteitsdocumenten uit als andere oplossingen — de chip in machine-leesbare reisdocumenten (paspoort, identiteitskaart) of de Basisregistratie Personen (BRP) — maar zet deze om in credentials waarmee dataminimalisatie wordt gecreëerd zonder in te boeten op zekerheid. Uit deze bronnen wordt een "ouder dan 15" attribuut afgeleid dat de gebruiker in de Yivi-app opslaat. Het identiteitsdocument wordt eenmalig uitgelezen; daarna hoeft de gebruiker het nooit meer te delen.

Bij verificatie toont de gebruiker uitsluitend dit ene attribuut aan de verifier. De verifier ontvangt een cryptografisch bewijs dat de leeftijdsgrens is gehaald — geen naam, geen geboortedatum, geen documentnummer, niets anders. Of de gebruiker nu bij een social media platform, een goksite of een webwinkel verifieert: het enige wat de tegenpartij ontvangt is het antwoord op de vraag "ouder dan 15?", niet een kopie van een identiteitsbewijs.

Wat Yivi werkelijk privacyvriendelijk maakt, is het gebruik van zero-knowledge proofs. Dit betekent dat zelfs de staat — de oorspronkelijke uitgever van het attribuut — geen spoor kan volgen van waar en wanneer een gebruiker dit attribuut toont. Er is geen centrale logging, geen terugkoppeling naar de issuer, en geen mogelijkheid om een gebruikersprofiel op te bouwen. De gebruiker is volledig in controle.

Dit is het verschil tussen leeftijdsverificatie die privacy schendt en leeftijdsverificatie die privacy beschermt. Het coalitieakkoord vraagt om het tweede. Yivi levert het. Probeer het zelf uit via de [Yivi leeftijdsverificatie demo](https://casino-demo.yivi.app/).

### Yivi is operationeel — de NL-wallet niet

Een belangrijk verschil met de Europese digitale identiteitswallet (NL-wallet) is dat Yivi nu al operationeel is en gebruikt kan worden. De NL-wallet zal naar verwachting pas rond 2028 beschikbaar komen. Bovendien biedt de NL-wallet niet de hoogste privacygaranties: zero-knowledge proofs — waarmee uitgiftes van leeftijdsattributen nooit aan elkaar te koppelen zijn — worden door de Europese Unie wel gevraagd voor leeftijdsverificatie, maar zijn geen onderdeel van de huidige NL-wallet plannen. Yivi biedt deze technologie vandaag al.

## Digitale soevereiniteit

Het coalitieakkoord formuleert duidelijke eisen voor digitale autonomie:

> "Digitale autonomie moet het uitgangspunt zijn voor de overheid. We kiezen voor een Europese digitale infrastructuur, bouwen strategische afhankelijkheden in cloud, data en cruciale systemen doelgericht af."

En concreter over inkoop:

> "Digitale inkoop en aanbestedingen worden gestandaardiseerd en gecentraliseerd, gestuurd op security-by-design, zero-trust, soevereiniteit, open source en ketenveiligheid."

Yivi voldoet aan elk van deze eisen:

- **Soeverein**: Yivi is ontwikkeld in Nederland, voortgekomen uit onderzoek aan de Radboud Universiteit Nijmegen. De technologie, de code en de governance zijn Nederlands. Yivi host alles in Nederland op non-BigTech cloudleveranciers.
- **Open source**: De volledige Yivi-stack is open source. Iedereen kan de code inspecteren, auditen en bijdragen.
- **Security-by-design**: Yivi is vanaf de basis ontworpen met privacy en beveiliging als uitgangspunt, niet als afterthought.
- **Zero-trust**: Het Yivi-protocol vereist geen vertrouwen in een centrale partij. Cryptografische bewijzen vervangen blind vertrouwen.
- **Geen buitenlandse afhankelijkheden**: Waar andere identiteitsoplossingen draaien op Amerikaanse cloud-infrastructuur of afhankelijk zijn van buitenlandse leveranciers, biedt Yivi een volledig Nederlands en Europees alternatief.

Het akkoord spreekt ook over het oprichten van een "Nederlandse Digitale Dienst" met doorzettingsmacht die kwaliteitsstandaarden opstelt, en over de afbouw van strategische technologieafhankelijkheden. Identiteitsinfrastructuur is een van de meest kritieke componenten in dat plaatje. Wanneer de identiteitslaag van een land afhankelijk is van buitenlandse leveranciers, is dat een strategisch risico. Yivi biedt hier een soeverein alternatief.

## Desinformatie en online identiteit

Het akkoord adresseert de groeiende dreiging van desinformatie:

> "We bestrijden desinformatie en online beïnvloeding. We vergroten de mogelijkheden om desinformatie te verwijderen in Europees verband en benutten alle mogelijkheden om sociale media platforms hierbij op hun verantwoordelijkheid aan te spreken."

Desinformatie is fundamenteel een identiteitsprobleem. Nepaccounts, bots en gecoördineerde beïnvloedingscampagnes opereren op schaal juist omdat online identiteit niet verifieerbaar is. Zolang iedereen anoniem onbeperkt accounts kan aanmaken, blijft het technisch eenvoudig om het publieke debat te manipuleren met nep-entiteiten.

Online identiteitsverificatie is een cruciaal onderdeel van de oplossing. Niet door anonimiteit af te schaffen — dat zou de vrijheid van meningsuiting ondermijnen — maar door platforms de mogelijkheid te geven om te verifiëren dat een account aan een echt persoon toebehoort, zonder te hoeven weten wie die persoon is. Verifiable credentials, zoals Yivi die biedt, maken precies dit mogelijk.

### AuthentiMark: watermerken op basis van identiteit

Yivi zet hier niet alleen bestaande technologie in, maar investeert ook in onderzoek naar de volgende stap. Yivi participeert in [**AuthentiMark**](https://www.uva.nl/content/nieuws/nieuwsberichten/2025/12/uva-ontvangt-grote-nwo-subsidie-voor-baanbrekend-onderzoek-om-online-imitatie-tegen-te-gaan.html?cb), een door NWO (Nederlandse Organisatie voor Wetenschappelijk Onderzoek) gefinancierd onderzoeksproject dat zich richt op online watermerken op basis van identiteit.

Het idee achter AuthentiMark is dat digitale content — tekst, beeld, video — kan worden voorzien van een cryptografisch watermerk dat gekoppeld is aan een geverifieerde identiteit, zonder dat die identiteit zelf zichtbaar wordt. Dit maakt het mogelijk om de herkomst en authenticiteit van content te verifiëren, en om gemanipuleerde of synthetische content te onderscheiden van authentiek materiaal.

In een tijdperk van deepfakes en AI-gegenereerde content wordt dit steeds urgenter. Het coalitieakkoord erkent dit expliciet:

> "We pakken (seksuele) deepfakes aan, door wetgeving te actualiseren, zodat mensen meer zeggenschap krijgen over hun portret, lichaam en stem."

AuthentiMark combineert de kracht van verifiable credentials met watermerktechnologie om een infrastructuur te bouwen waarmee de authenticiteit van online content verifieerbaar wordt — zonder de privacy van de maker te schenden. Het idee van digitale handtekeningen voor authenticiteit is nader uitgewerkt in het wetenschappelijke artikel [*The Authenticity Crisis*](https://doi.org/10.1016/j.clsr.2024.105962) van Bart Jacobs. Dit is precies het type oplossing dat nodig is om desinformatie structureel aan te pakken.

## Van akkoord naar uitvoering

Het coalitieakkoord formuleert ambities die concrete technische oplossingen vereisen. Voor privacyvriendelijke leeftijdsverificatie hoeft het wiel niet opnieuw te worden uitgevonden. De technologie bestaat, is bewezen in productie, en is beschikbaar — vandaag.

Yivi kan leveren op:

- **Privacyvriendelijke leeftijdsverificatie** voor sociale media en online platforms — als enige Nederlandse soevereine partij met een productie-bewezen oplossing
- **Soevereine digitale identiteitsinfrastructuur** die voldoet aan de eisen van security-by-design, zero-trust, open source en ketenveiligheid
- **Bestrijding van desinformatie** door verifieerbare online identiteit en onderzoek naar identity-based watermerken via AuthentiMark

---

## Meer informatie

- **Coalitieakkoord 2026-2030:** [kabinetsformatie2025.nl](https://www.kabinetsformatie2025.nl/documenten/2026/01/30/aan-de-slag---coalitieakkoord-2026-2030)
- **AuthentiMark (NWO):** [uva.nl](https://www.uva.nl/content/nieuws/nieuwsberichten/2025/12/uva-ontvangt-grote-nwo-subsidie-voor-baanbrekend-onderzoek-om-online-imitatie-tegen-te-gaan.html?cb)
- **The Authenticity Crisis:** B. Jacobs, *Computer Law & Security Review* 53, 2024. [doi.org](https://doi.org/10.1016/j.clsr.2024.105962)
- **Yivi leeftijdsverificatie demo:** [demos.yivi.app](https://casino-demo.yivi.app/)
- **Wat is Yivi:** [docs.yivi.app](https://docs.yivi.app/what-is-yivi)
- **Yivi en de EUDI wallet:** [Lees onze blog over private EUDI wallet ecosystemen](/blog/private-eudi-wallet-opportunity/)
- **Business- en vertrouwensmodellen:** [Lees onze blog over trust models](/blog/business-and-trust-models/)
- **Voor ontwikkelaars:** [yivi.app/for_developers](https://yivi.app/for_developers/)
- **Neem contact op:** [yivi.app/contact](https://yivi.app/contact/)
