---
title: "AI doet inmiddels aan cryptoanalyse. Een identiteitswallet moet zijn cryptografie kunnen vervangen."
date: 2026-12-01
draft: false
author: "Yivi Team"
description: "Dit jaar vonden AI-modellen nieuwe aanvallen op een kandidaat voor post-quantum handtekeningen en op een afgezwakte versie van AES, en deze week een theoretisch quantumalgoritme tegen de wiskunde achter ML-KEM en ML-DSA. Niets wat in gebruik is, is gebroken. Maar de aanname dat een eenmaal gekozen algoritme tientallen jaren veilig blijft, is zwakker dan zij was. We leggen uit waarom crypto agility daarmee een eis wordt voor identiteitswallets, en hoe Yivi dat invult."
tags: ["crypto agility", "cryptografie", "AI", "cryptoanalyse", "post-quantum", "EUDI Wallet", "Idemix", "SD-JWT VC", "mdoc", "OpenID4VP", "OpenID4VCI", "eIDAS 2.0", "Yivi"]
---

Maandag werd bekend dat een nog niet uitgebracht Claude-model onderzoekers van Anthropic heeft geholpen een theoretisch quantumalgoritme te vinden tegen de wiskundige problemen onder ML-KEM en ML-DSA, de twee post-quantum standaarden waar de rest van de wereld naartoe migreert. Volgens [CNBC](https://www.cnbc.com/2026/12/01/anthropic-ai-math-security-shortcut.html) is de methode te kostbaar om de standaarden bij hun huidige instellingen te bedreigen, en raden de externe cryptografen die het werk hebben beoordeeld aan om gewoon door te gaan met de standaarden.

Er is dus niets gebroken en niemand hoeft deze week iets te doen. Toch vinden wij dit nieuws dat iedereen die digitale identiteit bouwt of inkoopt zorgvuldig moet lezen. Het is het tweede resultaat van deze soort in vijf maanden, en beide gaan over wiskunde, niet over programmeerfouten. In deze blog leggen we uit wat er is gebeurd, wat het wel en niet betekent, waarom het voor een identiteitswallet zwaarder weegt dan voor de meeste systemen, en hoe Yivi is gebouwd om ermee om te gaan.

## Wat er in 2026 gebeurde

| Wanneer | Wat | Praktisch gevolg |
|---|---|---|
| Januari tot april | Het AI-systeem van beveiligingsbedrijf AISLE vindt 20 van de 23 kwetsbaarheden die in drie OpenSSL-releases zijn opgelost, volgens de [eigen telling van AISLE](https://piszczek.pl/blog/ai-cryptanalysis-timeline). | Echte, gerepareerde fouten in de meest gebruikte cryptobibliotheek. Implementatiefouten, geen gebroken wiskunde. |
| 28 juli | Anthropic [meldt](https://www.anthropic.com/research/discovering-cryptographic-weaknesses) dat Claude Mythos Preview een nieuwe aanval heeft gevonden op HAWK, een op roosters (lattices) gebaseerde kandidaat in het NIST-proces voor aanvullende post-quantum handtekeningen. De verwachte kosten om een HAWK-256-sleutel te achterhalen dalen van 2^64 naar 2^38: de effectieve sleutellengte halveert. | HAWK was een kandidaat en nergens in gebruik. Voor de grotere parametersets blijft de aanval onpraktisch. Volgens [Security Boulevard](https://securityboulevard.com/2026/11/we-have-been-waiting-for-quantum-ai-isnt-waiting/) trokken de ontwerpers het schema een dag later terug. |
| 28 juli | In dezelfde publicatie: een aanval op AES-128 met zeven rondes die 200 tot 800 keer sneller is dan de beste bekende. | Geen. Echte AES-128 heeft tien rondes, en Anthropic noemt de aanval zelf veel te duur om uit te voeren. |
| 30 november | Een nog niet uitgebracht Claude-model helpt een theoretisch quantumalgoritme te vinden tegen de gestructureerde roosters achter ML-KEM en ML-DSA, meldt [CNBC](https://www.cnbc.com/2026/12/01/anthropic-ai-math-security-shortcut.html). | Geen bij de huidige parameters, volgens de beoordelaars. Het vereist bovendien een quantumcomputer die niet bestaat. |

Anthropic schreef over de resultaten van juli dat geen van beide praktische gevolgen heeft voor de computersystemen van vandaag. De [Cloud Security Alliance](https://labs.cloudsecurityalliance.org/research/csa-research-note-ai-cryptanalysis-assumption-horizon-202610/) merkt op dat de cijfers van Anthropic zelf komen en niet onafhankelijk zijn gereproduceerd. Een onafhankelijke [tijdlijn](https://piszczek.pl/blog/ai-cryptanalysis-timeline) van alle claims tot en met 29 november concludeert dat geen enkel AI-systeem een praktische breuk van een cryptografische bouwsteen in gebruik heeft gepubliceerd.

## Wat het niet betekent

AES is niet gebroken. ML-KEM en ML-DSA zijn niet gebroken. De handtekeningen op elliptische krommen onder uw paspoortgegevens in een EUDI wallet zijn niet gebroken. Wie het nieuws van deze week gebruikt om u een product te verkopen dat een acuut probleem oplost, overdrijft.

## Wat het wel betekent

Er zijn drie dingen veranderd, en ze gaan over planning, niet over paniek.

**Cryptoanalyse wordt niet langer begrensd door het aantal cryptoanalisten.** Het vertrouwen in een algoritme komt voort uit jaren waarin de paar honderd mensen ter wereld die het kunnen aanvallen dat hebben geprobeerd, zonder succes. Anthropic schat het HAWK-resultaat op ongeveer 60 uur werk en ruwweg 100.000 dollar aan rekenkracht, met één onderzoeker die bijstuurde. Als dat standhoudt, is de hoeveelheid toetsing die een algoritme per jaar krijgt geen constante meer.

**De jongste schema's lopen het meeste risico.** RSA, elliptische krommen en AES hebben tientallen jaren aandacht gehad. De post-quantum schema's veel minder, en de privacybeschermende schema's die wallets willen gebruiken voor onkoppelbare onthulling, zoals post-quantum zero-knowledge proofs, nog minder. Dat zijn precies de bouwstenen waar de identiteitswereld naartoe wil.

**De migratie naar post-quantum is niet de laatste migratie.** De meeste roadmaps behandelen haar als één stap: van elliptische krommen naar roosters, en dan zijn we klaar. HAWK laat zien dat een bestemming kan verdwijnen terwijl u ernaar onderweg bent. Alan Shimel [schreef](https://securityboulevard.com/2026/11/we-have-been-waiting-for-quantum-ai-isnt-waiting/) het zo: bouw het vermogen om na deze verandering nog een verandering door te voeren.

{{< callout label="De vraag die u moet stellen" quote="Als een algoritme waar u van afhankelijk bent morgen faalt, hoe lang duurt het dan om het te vervangen?" >}}
Vrij naar Alan Shimel in Security Boulevard, november 2026.
{{< /callout >}}

Dat vermogen heeft een naam. [NIST](https://csrc.nist.gov/pubs/cswp/39/upd1/considerations-for-achieving-crypto-agility/final) definieert crypto agility als de capaciteiten die nodig zijn om cryptografische algoritmen in protocollen, applicaties, software, hardware, firmware en infrastructuren te vervangen en aan te passen, terwijl de veiligheid en de lopende bedrijfsvoering behouden blijven. De Cloud Security Alliance trekt uit de AI-resultaten dezelfde conclusie: kies ontwerpen die vervangen kunnen worden zonder herbouw, en vermijd afhankelijkheid van één familie van algoritmen.

## Waarom dit zwaarder weegt voor een identiteitswallet

Een webserver die een nieuw algoritme nodig heeft, krijgt een software-update en een nieuw certificaat. Een walletecosysteem is moeilijker in beweging te krijgen, om vier redenen.

- **Credentials leven lang.** Een uitgever ondertekent vandaag een credential dat jaren geldig is. De sleutel van de uitgever, en de certificaten en vertrouwenslijsten daarboven, leven nog langer. Faalt het handtekeningalgoritme, dan staat alles wat al is uitgegeven tegelijk ter discussie.
- **Iedereen moet tegelijk bewegen.** Uitgevers, verifiërende partijen, walletaanbieders, beheerders van vertrouwenslijsten en de beveiligde hardware in miljoenen telefoons moeten de vervanger allemaal ondersteunen voordat één credential hem kan gebruiken.
- **De standaarden leggen één algoritme vast.** Het [high assurance-profiel](https://openid.net/specs/openid4vc-high-assurance-interoperability-profile-1_0-final.html) voor EUDI wallets schrijft ES256 voor, ECDSA op de P-256-kromme, voor uitgevers, wallets en verifiërende partijen. Dat is vandaag een goede keuze. Het is ook één algoritme voor een heel continent.
- **Certificering vertraagt verandering.** Een gecertificeerde wallet kan een cryptografisch mechanisme niet in een middag vervangen. Wijzigingsbeheer is onderdeel van het [certificeringsstelsel](/blog/dutch-eudi-wallet-certification-system/).

We beschreven hetzelfde probleem eerder vanuit de quantumkant in [The post-quantum gap in the EUDI wallet ecosystem](https://docs.yivi.app/blog/post-quantum-gap-eudi-wallet). De AI-resultaten voegen daar iets aan toe: de vervangende algoritmen worden nu zelf sneller getoetst, dus een wallet moet meer dan één keer kunnen veranderen.

## Hoe Yivi crypto agility invult

Yivi begon als IRMA, een wallet rond één credentialschema (Idemix) en één protocol. De afgelopen twee jaar hebben we het omgebouwd tot wat onze documentatie een [crypto agile wallet](https://docs.yivi.app/what-is-yivi#crypto-agile-and-open-standards) noemt: meerdere cryptografische schema's, credentialformaten en protocollen naast elkaar. In de praktijk bestaat dat uit vier onderdelen.

### 1. Meerdere credentialformaten in één wallet

| Formaat | Cryptografie | In Yivi |
|---|---|---|
| Idemix | Zero-knowledge proofs op Camenisch-Lysyanskaya-handtekeningen, gebaseerd op de sterke RSA-aanname | Vanaf het begin |
| SD-JWT VC | Gezouten hashes met een ECDSA-handtekening (ES256) van de uitgever | Sinds appversie 7.10 |
| ISO mdoc | Gezouten hashes met een ECDSA-handtekening van de uitgever in COSE | Sinds appversie 8.3 |
| W3C VCDM, beveiligd met SD-JWT | Als SD-JWT VC | Sinds appversie 8.4 |
| Post-quantum formaten | Nog te bepalen door de standaarden | Voorzien in de architectuur |

Deze formaten rusten niet op dezelfde wiskunde. Idemix hangt af van de moeilijkheid van een RSA-achtig probleem, de EUDI-formaten van elliptische krommen. Een nieuwe klassieke aanval op de ene familie raakt de andere niet automatisch. Een uitgever die dezelfde attributen in twee formaten uitgeeft, wat Yivi in één uitgiftesessie ondersteunt, heeft een terugvaloptie die al in de wallet van zijn gebruikers staat.

### 2. Meerdere protocollen

Yivi spreekt het eigen IRMA-protocol en de open standaarden OpenID4VCI voor uitgifte en OpenID4VP voor onthulling. Beide OpenID-protocollen zijn ontworpen als drager: het credentialformaat en het handtekeningalgoritme worden via metadata afgesproken en liggen niet vast in het protocol. Een nieuw formaat kan over dezelfde rails.

### 3. Een kern die niet weet welk formaat hij verwerkt

Dit is het onderdeel dat de rest mogelijk maakt, en het was het meeste werk. Sinds [Yivi 8.0](https://docs.yivi.app/blog/2026-yivi-8-0-crypto-agility) gaat de app niet meer uit van een credential in IRMA-vorm. Attributen worden geadresseerd met hun pad binnen een credential, elke sessie levert hetzelfde soort momentopname op, ongeacht het protocol, en de formaatspecifieke logica zit in één laag van onze Go-bibliotheek, irmago. Een credentialformaat toevoegen is een wijziging in die laag. De schermen die de gebruiker ziet, de credentialkaarten, de onthullingsvragen en het activiteitenlog veranderen niet.

Dat bedoelen wij met agility als eigenschap van de architectuur. Ondersteuning voor mdoc en voor W3C VCDM kwam na 8.0 als toevoeging, niet als herbouw. Een post-quantum formaat komt er op dezelfde manier bij.

### 4. Meerdere vertrouwensschema's

Een algoritme vervangen betekent ook sleutels, certificaten en vertrouwenslijsten vervangen. Yivi gaat van één vertrouwensschema naar meerdere naast elkaar, op dit moment in besloten bèta. Daardoor kan een nieuw schema met nieuwe cryptografie naast een bestaand schema worden geïntroduceerd, en kan het oude worden uitgefaseerd zonder harde overgang.

### Wat dit oplevert als een algoritme valt

Stel dat er een ernstige zwakte wordt gevonden in één handtekeningalgoritme. In een ecosysteem dat op één formaat is gebouwd, moeten alle uitgevers, verifiërende partijen en wallets worden vervangen voordat er weer iets werkt. In Yivi is de weg korter:

1. Uitgevers geven opnieuw uit in een formaat dat niet is geraakt, via een protocol dat de wallet al spreekt.
2. Gebruikers ontvangen de nieuwe credentials in de app die zij al hebben, met hooguit een app-update.
3. Verifiërende partijen vragen het andere formaat op, via dezelfde OpenID4VP- of IRMA-koppeling.
4. Het geraakte formaat wordt uitgeschakeld in het vertrouwensschema.

Het blijft werk, en het moet worden gecoördineerd. Maar het is opnieuw uitgeven en opnieuw configureren over rails die er al liggen, niet het ecosysteem opnieuw bouwen.

## Wat crypto agility niet oplost

We willen precies zijn over de grenzen.

- **Yivi is vandaag niet post-quantum.** Zowel Idemix op basis van RSA als ES256 valt voor een grote quantumcomputer. Twee klassieke families helpen tegen een klassieke of door AI gevonden aanval op één ervan. Ze helpen niet tegen het algoritme van Shor.
- **Een wallet kan niet wendbaarder zijn dan zijn standaarden.** Hybride handtekeningen, waarbij een aanvaller een klassiek en een post-quantum algoritme tegelijk moet breken, zijn wat de Europese [agreed cryptographic mechanisms](https://certification.enisa.europa.eu/document/download/a845662b-aee0-484e-9191-890c4cfa7aaa_en?filename=ECCG%20Agreed%20Cryptographic%20Mechanisms%20version%202.pdf) aanbevelen. SD-JWT VC, mdoc en de OpenID4VC-profielen definiëren ze nog niet. Na HAWK en het nieuws van deze week is het argument voor hybriden sterker: ze beschermen net zo goed tegen een fout in het nieuwe algoritme als tegen een quantumcomputer.
- **Hardware is het traagste onderdeel.** Sleutels van de houder staan in beveiligde hardware die vandaag een kleine set algoritmen ondersteunt. Yivi bouwt een eigen WSCA op SECDSA, waarbij een deel van de sleutelbewerking plaatsvindt in een hardware security module bij de aanbieder. Dat neemt de afhankelijkheid van de telefoon niet weg, maar legt een deel ervan op een plek die wij zelf kunnen bijwerken.
- **Voor privacy is er nog geen post-quantum vervanger.** Er bestaat geen gestandaardiseerd, uitrolbaar post-quantum schema dat de onkoppelbaarheid van Idemix biedt. Dit is het minst bestudeerde gebied van allemaal, en dus het gebied waar cryptoanalyse met AI het meest waarschijnlijk voor verrassingen zorgt.
- **Agility heeft een prijs.** Meer formaten betekent meer code om te testen en te certificeren, en meer keuzes die bij de gebruiker weg moeten blijven. De onderhandeling over algoritmen mag een aanvaller niet de kans geven een terugval naar de zwakste optie af te dwingen. We schreven eerder over de [UX-uitdagingen van een crypto agile wallet](https://docs.yivi.app/blog/2025-ux-crypto-agile-wallet).

## Wat u nu kunt doen

**Als u credentials uitgeeft of verifieert:**

- Breng in kaart waar uw organisatie afhankelijk is van één algoritme of één credentialformaat, en wijs een eigenaar aan die het nieuws over cryptoanalyse volgt.
- Bouw uw koppeling niet rond één formaat. Gebruik een protocol en een wallet die er meerdere kunnen dragen.
- Stel uw leveranciers de vraag hierboven: hoe lang duurt het om een algoritme te vervangen, en is dat ooit getest?
- Stel uw post-quantum plannen niet uit vanwege het nieuws van deze week. De beoordelaars raden aan door te gaan met ML-KEM en ML-DSA. Plan hybriden waar uw standaarden dat toelaten.

**Als u standaarden of profielen schrijft:** laat ruimte voor meer dan één algoritme, definieer hybride handtekeningen voor credentials, en beschrijf hoe een algoritme wordt uitgefaseerd. Een profiel dat één algoritme vastlegt, is een profiel dat onder tijdsdruk moet worden opengebroken.

Lange tijd was de vraag wanneer er een quantumcomputer zou komen, en was er één datum om naartoe te plannen. Nu is er een tweede bron van verrassingen, zonder datum. Het antwoord op beide is hetzelfde: bouw systemen waarin cryptografie een vervangbaar onderdeel is.

Wilt u weten wat dat betekent voor uw koppeling als uitgever of verifiërende partij? [Neem contact op](https://yivi.app/contact/).

---

## Meer weten

- **Yivi als crypto agile wallet:** [docs.yivi.app/what-is-yivi](https://docs.yivi.app/what-is-yivi#crypto-agile-and-open-standards)
- **De architectuur erachter:** [Yivi 8.0: a foundation built for crypto agility](https://docs.yivi.app/blog/2026-yivi-8-0-crypto-agility)
- **De quantumkant van hetzelfde probleem:** [The post-quantum gap in the EUDI wallet ecosystem](https://docs.yivi.app/blog/post-quantum-gap-eudi-wallet)
- **Het nieuws van deze week:** [CNBC over het roosterresultaat](https://www.cnbc.com/2026/12/01/anthropic-ai-math-security-shortcut.html)
- **De resultaten van juli:** [Discovering cryptographic weaknesses with Claude (Anthropic)](https://www.anthropic.com/research/discovering-cryptographic-weaknesses)
- **Analyse:** [AI Cryptanalysis and the Cryptographic Assumption Horizon (Cloud Security Alliance)](https://labs.cloudsecurityalliance.org/research/csa-research-note-ai-cryptanalysis-assumption-horizon-202610/), [AI cryptanalysis timeline 2019 to 2026](https://piszczek.pl/blog/ai-cryptanalysis-timeline), [We have been waiting for quantum. AI isn't waiting (Security Boulevard)](https://securityboulevard.com/2026/11/we-have-been-waiting-for-quantum-ai-isnt-waiting/)
- **De definitie van crypto agility:** [NIST CSWP 39, Considerations for Achieving Crypto Agility](https://csrc.nist.gov/pubs/cswp/39/upd1/considerations-for-achieving-crypto-agility/final)
- **Europese richtlijnen voor algoritmen en hybriden:** [ECCG Agreed Cryptographic Mechanisms v2.0](https://certification.enisa.europa.eu/document/download/a845662b-aee0-484e-9191-890c4cfa7aaa_en?filename=ECCG%20Agreed%20Cryptographic%20Mechanisms%20version%202.pdf)
- **Contact:** [yivi.app/contact](https://yivi.app/contact/)
