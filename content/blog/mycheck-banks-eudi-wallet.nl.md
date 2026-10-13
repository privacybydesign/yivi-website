---
title: "MyCheck: waarom banken en verzekeraars hun eigen EUDI Wallet bouwen"
date: 2026-10-13
draft: false
author: "Yivi Team"
description: "ABN AMRO, Achmea, ASN, Deloitte, KPN en Rabobank bouwen MyCheck, een Nederlandse digitale identiteitswallet onder eIDAS 2.0. Waarom zou een bank of verzekeraar een wallet bouwen? Omdat de wallet onder eIDAS, PSD2 en het aankomende PSD3 de voordeur wordt naar elke financiële dienst."
featured_image: "/img/blog/eudiwallet.png"
tags: ["MyCheck", "EUDI Wallet", "eIDAS", "PSD2", "PSD3", "sterke klantauthenticatie", "KYC", "digitale soevereiniteit", "open source", "digitale euro"]
---

Op 13 oktober 2026 maakte een coalitie van Nederlandse organisaties bekend dat zij een digitale identiteitswallet bouwt met de naam **MyCheck**. De coalitie bestaat uit ABN AMRO, Achmea, ASN, Deloitte, KPN en Rabobank. A.S.R. en Nationale-Nederlanden hebben aangegeven MyCheck te willen gebruiken, en er lopen gesprekken met andere partijen. Volgens het [persbericht](https://nieuws.achmea.nl/bedrijfsleven-ontwikkelt-met-mycheck-een-onafhankelijke-digitale-identiteitswallet/) voldoet MyCheck aan de Europese regels, bepalen gebruikers zelf welke gegevens zij delen met bedrijven en overheden, en wordt de wallet samen met de Nederlandse overheid gebouwd, zonder kosten voor de overheid of voor gebruikers. MyCheck wordt nadrukkelijk gepositioneerd als Nederlands alternatief voor vergelijkbare diensten van grote internationale techbedrijven.

De functionaliteit klinkt bekend: je leeftijd aantonen zonder je naam, adres of geboortedatum prijs te geven, met één app inloggen bij meerdere organisaties, eerder goedgekeurde gegevens hergebruiken in plaats van steeds dezelfde formulieren in te vullen, en contracten digitaal ondertekenen. Dat is precies de agenda van de EU Digital Identity (EUDI) Wallet, die elke lidstaat onder eIDAS 2.0 eind 2027 beschikbaar moet hebben.

De interessantere vraag is niet *wat* MyCheck gaat doen, maar *waarom* banken en verzekeraars ineens een wallet bouwen. Het zijn geen identiteitsbedrijven. Wat is er veranderd?

## De wallet wordt de voordeur van de bank

Het korte antwoord: een wallet is een middel voor **sterke klantauthenticatie**, en in de financiële sector is sterke klantauthenticatie gereguleerd terrein.

Onder PSD2 moet elke bank sterke klantauthenticatie (SCA) toepassen wanneer je inlogt op je rekening of een betaling start: twee onafhankelijke factoren, zoals iets wat je hebt (je telefoon) en iets wat je weet of bent (een pincode of je vingerafdruk). Vandaag is de bankapp dat SCA-middel. Het is de reden dat je de app van je bank überhaupt installeert, en het is het meest waardevolle contactpunt dat de bank met je heeft.

eIDAS 2.0 verandert dat beeld. De verordening verplicht private partijen die wettelijk sterke gebruikersauthenticatie moeten toepassen, met nadrukkelijk **bancaire en financiële diensten** daarbij genoemd, om de EUDI Wallet te accepteren wanneer de gebruiker daarvoor kiest (artikel 5f, lid 2, van de gewijzigde eIDAS-verordening). Het aankomende **PSD3** en de bijbehorende **Payment Services Regulation** bouwen daarop voort, en het Architecture and Reference Framework van de EUDI Wallet bevat betaalauthenticatie al als use case. Bij elkaar opgeteld is de wallet op weg om een erkend SCA-middel voor betalingen te worden.

Hetzelfde geldt voor onboarding. Banken en verzekeraars moeten hun klanten identificeren voordat zij zaken met hen doen (KYC, onder de anti-witwasregels). Ook daarvoor verplicht eIDAS 2.0 hen de EUDI Wallet te accepteren. De persoonsidentificatiegegevens in een wallet worden door de staat geborgd en zijn daarmee minstens zo sterk als een foto van een paspoort plus een selfie.

Trek je dat door, dan is de consequentie groot: **wie de wallet beheert, beheert het moment van authenticatie en onboarding**. Als authenticatie en identiteit in de wallet zitten, zijn de overige onderdelen van een bankapp, je saldo tonen en geld overmaken, steeds meer iets wat elke partij bovenop een EUDI Wallet kan bouwen. Voor een bank is dat een strategisch risico. Als jij de wallet niet bezit, bezit iemand anders de voordeur naar jouw klanten. In dat licht is het volkomen logisch dat banken en verzekeraars er zelf een bouwen.

{{< callout label="Niet alleen in Nederland: Sparkasse in Duitsland" quote="Die d-you-Wallet ist eine große Chance für unsere digitale Souveränität." >}}
De Duitse Sparkassen-Finanzgruppe is startpartner van **d-you**, de Duitse staatswallet onder eIDAS, die op 2 januari 2027 live moet gaan. Bij de start kunnen Sparkasse-klanten zich met de wallet identificeren in tien toepassingen, zoals het openen van een betaal- of beleggingsrekening. Inloggen bij internetbankieren en het goedkeuren van transacties met de wallet staan op de roadmap, en de Sparkassen leggen expliciet de link tussen digitale identiteit en Wero, het Europese betaalsysteem. Het citaat is van Dr. Joachim Schmalzl, bestuurslid van de DSGV. Bron: [persbericht DSGV](https://www.dsgv.de/newsroom/presse/260910-pm-d-you-sparkassen-37.html).
{{< /callout >}}

## Van 27 wallets naar 27 wallets plus banken

De Europese aanpak van de EUDI Wallet is tot nu toe grotendeels nationaal. Elk van de 27 lidstaten is verantwoordelijk voor het aanbieden van een wallet, en in de praktijk bouwen de meeste hun eigen versie, met weinig gedeelde code. De Europese Commissie publiceert wel een referentie-implementatie, maar de nationale trajecten zijn grotendeels hun eigen weg gegaan. Dat is veel parallel werk aan wat uiteindelijk dezelfde standaard is.

MyCheck voegt een nieuw soort speler aan dat landschap toe: banken, verzekeraars en telecomaanbieders. Dat is goed nieuws. Het laat zien dat de wallet geen project van alleen de overheid is, en dat het bedrijfsleven er echte waarde in ziet. Maar het dreigt ook hetzelfde patroon een niveau lager te herhalen: meer wallets, los van elkaar gebouwd, elk met eigen code en eigen governance.

Wij denken dat de EUDI Wallet niet het eindpunt is. Het is een tussenstap. Europa bouwt voor het eerst een gedeelde, soevereine infrastructuur voor identiteit en vertrouwen die niet afhankelijk is van een handvol Amerikaanse techplatforms. Zodra die infrastructuur er staat, volgen de volgende stappen vanzelf, en **digitaal contant geld** is daarvan de meest voor de hand liggende.

Dat is geen speculatie, het staat in de eigen wetgevingstekst van de EU. Het [voorstel van de Commissie voor een verordening tot invoering van de digitale euro](https://eur-lex.europa.eu/legal-content/NL/TXT/?uri=CELEX:52023PC0369) (COM(2023) 369) bepaalt dat de front-enddiensten waarmee mensen de digitale euro gebruiken "interoperabel zijn met of geïntegreerd zijn in de Europese digitale-identiteitsportemonnees" (artikel 25), en dat wallets op verzoek van de gebruiker kunnen worden ingezet voor de klantidentificatie bij het openen van een digitale-eurorekening. Het Europees Comité voor gegevensbescherming en de Europese Toezichthouder voor gegevensbescherming [wezen precies op deze koppeling](https://www.edpb.europa.eu/our-work-tools/our-documents/edpbedps-joint-opinion/edpb-edps-joint-opinion-022023-proposal_en) in hun gezamenlijke advies over het voorstel, en verwelkomden de offline-variant als manier om betaalgegevens tot een minimum te beperken.

De wetgeving komt in beweging. De Raad [bepaalde op 19 december 2025 zijn standpunt](https://www.consilium.europa.eu/nl/press/press-releases/2025/12/19/single-currency-council-agrees-position-on-the-digital-euro-and-on-strengthening-the-role-of-cash/), met een digitale euro die zowel online als offline bruikbaar is. Volgens ECB-directielid Piero Cipollone heeft het Europees Parlement in juli 2026 zijn standpunt vastgesteld, lopen de triloogonderhandelingen, en wil de ECB, als de wetgeving dit jaar wordt afgerond, [klaar zijn voor een mogelijke eerste uitgifte in 2029](https://www.ecb.europa.eu/press/key/date/2026/html/ecb.sp261006~0da978f159.en.html).

Met andere woorden: de wallet waarmee je bewijst wie je bent, is ontworpen om ook de wallet te worden waarmee je betaalt.

Geld is niet het enige dat op de wallet voortbouwt. Europese wetgeving zet de volgende stappen al klaar:

- **Je rijbewijs.** Onder de nieuwe [rijbewijsrichtlijn (EU) 2025/2205](https://eur-lex.europa.eu/eli/dir/2025/2205/oj/nld) worden mobiele rijbewijzen uitgegeven voor gebruik in Europese digitale-identiteitswallets, op basis van de ISO/IEC 18013-5 mdoc-standaard. Het [mobiele rijbewijs wordt het standaardformaat](https://transport.ec.europa.eu/news-events/news/modernised-eu-rules-driving-licences-and-driving-disqualifications-enter-force-2025-11-25_en), met een fysiek pasje nog altijd op verzoek beschikbaar.
- **Je handtekening.** De gewijzigde eIDAS-verordening verplicht dat elke EUDI Wallet mensen laat ondertekenen met een gekwalificeerde elektronische handtekening, juridisch gelijkwaardig aan een handgeschreven handtekening, [kosteloos voor niet-professioneel gebruik](https://digital-strategy.ec.europa.eu/en/faqs/questions-answers-trust-services-under-european-digital-identity-regulation). Daarmee wordt de wallet een juridisch instrument voor contracten, niet alleen een inlogmiddel.
- **Je gezondheidsgegevens.** De [verordening voor de Europese ruimte voor gezondheidsgegevens (EU) 2025/327](https://eur-lex.europa.eu/eli/reg/2025/327/oj/nld) geeft patiënten grensoverschrijdend toegang tot hun eigen medische gegevens, en vereist dat die toegang, inclusief het machtigen van een naaste om namens jou te handelen, aansluit op eIDAS en de technische specificaties van de EUDI Wallet.

Identiteit, betalen, mobiliteit, contracten, zorg: één Europese infrastructuur eronder. Dat werkt alleen als het fundament open, betrouwbaar en echt Europees is.

## Yivi staat open voor samenwerking

Yivi draait al jaren een privacyvriendelijke identiteitswallet in Nederland, en ons doel is om zelf een erkende EUDI Wallet te worden. We bouwen nu al op dezelfde open standaarden die het EUDI-ecosysteem gebruikt, waaronder OpenID4VP, OpenID4VCI en SD-JWT VC, en sinds [Yivi 8.3](https://docs.yivi.app/blog/yivi-8-3-mdoc) ook het ISO mdoc-formaat, het tweede credentialformaat dat de EUDI Wallet gebruikt.

We zien MyCheck niet als concurrent die we moeten bestrijden. We zien het als bewijs dat de richting klopt. En we bouwen het Europese wallet-ecosysteem liever samen dan in nog een set silo's. Yivi staat open voor samenwerking met iedereen, bank, verzekeraar, telecomaanbieder, overheid of start-up, die bereid is om:

1. **Privacy serieus te nemen.** Dataminimalisatie en controle door de gebruiker zijn een ontwerpprincipe, geen marketingzin. Geen tracking van waar en wanneer gebruikers hun gegevens tonen.
2. **Niet afhankelijk te zijn van big tech.** Geen identiteitsinfrastructuur die draait op, of vastzit aan, de platforms van niet-Europese techgiganten. Dat geldt tot op de telefoon: Yivi levert uit voor de-Googlede Android-varianten, via kanalen als [F-Droid](https://f-droid.org/en/packages/org.irmacard.cardemu/), zodat je geen Google-account nodig hebt om te bewijzen wie je bent. Wie dat belangrijk vindt, is voor ons een goede partner.
3. **EU-soeverein te zijn.** Gebouwd, gehost en bestuurd in Europa, onder Europees recht.
4. **Open source te zijn.** Code die iedereen kan inzien, hergebruiken en verbeteren, zodat we ophouden hetzelfde 27 keer te bouwen, of 30 keer.

Concreet werken we graag samen met banken en verzekeraars aan:

- **Het delen van (open source) componenten**, zodat de bouwstenen van een wallet, van het beheren van credentials tot uitgifte en verificatie, één keer worden geschreven en samen worden verbeterd, in plaats van door elke partij opnieuw te worden gebouwd.
- **Gedeelde trust-infrastructuur**, zodat uitgevers, verifiers en wallets elkaar herkennen via gemeenschappelijke trust lists en governance, in plaats van dat elke coalitie haar eigen eiland runt.
- **Toekomstige ontwikkelingen samen met de academische wereld**, zoals post-quantumcryptografie voor wallets. De credentials die mensen vandaag ontvangen, moeten jarenlang veilig blijven, en wallets voorbereiden op het quantumtijdperk is onderzoek dat geen enkele bank of walletaanbieder alleen zou moeten doen. Yivi is zelf voortgekomen uit academisch onderzoek, en die verbinding houden we graag levend.

Herken je jezelf hierin? Dan praten we graag met je.

## Meer weten of aan de slag

- **Begrijp wat Yivi is**: [docs.yivi.app/what-is-yivi](https://docs.yivi.app/what-is-yivi)
- **Voor ontwikkelaars**: [yivi.app/for_developers](https://yivi.app/for_developers/)
- **Download de Yivi-app**: beschikbaar voor iOS en Android
- **Neem contact op**: interesse in samenwerking? [Contact](https://yivi.app/contact/)
