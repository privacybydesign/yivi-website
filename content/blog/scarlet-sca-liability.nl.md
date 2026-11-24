---
title: "SCARLET: wie is aansprakelijk als een klant een betaling goedkeurt met een EUDI wallet?"
date: 2026-11-23
draft: false
author: "Yivi Team"
description: "Vanaf eind 2027 moeten banken EUDI wallets accepteren voor sterke cliëntauthenticatie. De bank blijft aansprakelijk tegenover de klant, maar heeft geen controle meer over de app die de authenticatie uitvoert. We leggen uit wat SCARLET is, op welke fraudemaatregelen banken het zicht verliezen en waarom aansprakelijkheid de kern van de discussie is."
featured_image: "/img/blog/scarlet-banner.png"
tags: ["EUDI Wallet", "SCARLET", "SCA", "PSD2", "PSR", "betalingsverkeer", "banken", "aansprakelijkheid", "fraudepreventie", "eIDAS 2.0", "wallet provider", "Yivi"]
---

Twintig jaar lang keurde een klant een betaling goed met een middel dat de bank zelf had gekozen, gebouwd en bewaakt: eerst een kaartlezer of token, nu de eigen app. Vanaf eind 2027 kan een klant vragen om diezelfde betaling goed te keuren met een app die de bank niet heeft gebouwd, niet kan inzien en niet beheert: een EUDI wallet. De aansprakelijkheid van de bank tegenover die klant verandert niet.

Dat is het gat dat de European Payments Council (EPC) wil dichten met SCARLET. In deze blog leggen we uit hoe sterke cliëntauthenticatie eruitziet als credential in een wallet, wat SCARLET is, waarom banken het nodig hebben, wat een bank feitelijk uit handen geeft als de authenticatie naar een wallet verhuist, en waarom aansprakelijkheid het onderdeel is waar al het andere van afhangt. We schrijven dit als private walletaanbieder en zitten dus aan de andere kant van de tafel. Wij vinden de zorg van banken terecht. Wij vinden ook dat het antwoord niet kan zijn dat al het risico naar de wallet verschuift.

## Sterke cliëntauthenticatie in het kort

Sterke cliëntauthenticatie, in het Engels Strong Customer Authentication (SCA), is de eis uit [PSD2](https://eur-lex.europa.eu/legal-content/NL/TXT/?uri=CELEX:32015L2366) dat een betaaldienstverlener zeker weet dat hij met zijn eigen klant te maken heeft voordat er iets risicovols gebeurt. De eis geldt wanneer een klant online zijn rekening opent, een elektronische betaling start, of op afstand iets anders doet dat een risico op fraude meebrengt.

SCA heeft drie ingrediënten, uitgewerkt in de [technische reguleringsnormen van de EBA](https://eur-lex.europa.eu/legal-content/NL/TXT/?uri=CELEX:32018R0389):

- **Twee onafhankelijke factoren** uit drie categorieën: iets wat alleen de klant weet (een pincode), iets wat alleen de klant heeft (een geregistreerde telefoon, een pas) en iets wat de klant is (een vingerafdruk, een gezicht). Als de ene factor wordt gebroken, mag de andere daardoor niet ook breken.
- **Een authenticatiecode** die uit die factoren volgt, één keer bruikbaar is en niet kan worden vervalst of hergebruikt.
- **Dynamic linking** bij betalingen op afstand: de klant ziet het bedrag en de begunstigde, en de authenticatiecode is gekoppeld aan precies dat bedrag en die begunstigde. Verandert een van beide, dan is de code waardeloos.

In de bankapp van nu ziet dat er eenvoudig uit. De app is geregistreerd op uw telefoon (bezit), u voert uw pincode in of gebruikt uw vingerafdruk (kennis of inherentie), u ziet "€ 250 naar Bol.com" en u keurt goed. Achter het scherm ondertekent de app die transactie met een sleutel die alleen op uw telefoon bestaat.

## SCA als credential in een wallet

{{< side-figure src="/img/sca-example.png" alt="Een SCA-credential in de Yivi-app: een kaart met de titel Betaalbevestiging (SCA), uitgegeven door Demobank aan Sanne Voorbeeld, met een gemaskeerd IBAN, het rekeningtype, de uitgever, een geldigheid tot 1 juni 2028 en de regel 'bevestigen met dit toestel plus je Yivi-pincode'" caption="Een voorbeeld van een SCA-credential in de Yivi-app, uitgegeven door een demobank. Het noemt de rekeninghouder, een gemaskeerd IBAN, de uitgever en de geldigheid, en het vertelt de gebruiker hoe betalingen worden bevestigd: met dit toestel en de Yivi-pincode." >}}

Een EUDI wallet bevat credentials: digitaal ondertekende verklaringen van een uitgever over de houder. Een paspoort, een diploma, een woonadres. SCA laat zich in dezelfde vorm uitdrukken. De bank geeft een credential uit dat in feite zegt: *de houder van dit credential is onze klant, voor deze rekening*. In de [betaalspecificatie voor de EUDI wallet (TS12)](https://github.com/eu-digital-identity-wallet/eudi-doc-standards-and-technical-specifications/blob/main/docs/technical-specifications/ts12-electronic-payments-SCA-implementation-with-wallet.md) heet dit een SCA-attestatie.

Een betaling verloopt dan zo. De klant rekent af bij een webwinkel. De bank stuurt een verzoek naar de wallet: presenteer uw SCA-attestatie voor € 250 aan deze begunstigde. De wallet toont het bedrag en de begunstigde, de klant bevestigt met zijn pincode, en de wallet stuurt een presentatie terug die is ondertekend met de sleutel die bij de attestatie hoort. De bank controleert of de handtekening past bij de attestatie die zij heeft uitgegeven en of zij dit bedrag en deze begunstigde dekt. Zo ja, dan is de betaling geauthenticeerd.

De elementen van SCA komen als volgt terug in het credential:

| Element van SCA | In de eigen app van de bank | Als credential in een wallet |
|---|---|---|
| Activatie | De bank activeert haar app op de telefoon van de klant | De bank geeft de SCA-attestatie uit in de wallet, nadat zij de klant met haar bestaande middelen heeft geïdentificeerd |
| Bezit | Een sleutel in de bankapp, gebonden aan de telefoon | De attestatie is gebonden aan een sleutel die wordt beschermd door de beveiligde hardware van de wallet en kan niet naar een andere wallet worden gekopieerd |
| Kennis of inherentie | De pincode of biometrie van de bankapp | De pincode of biometrie van de wallet, die die sleutel ontgrendelt |
| Dynamic linking | De app toont bedrag en begunstigde en ondertekent ze | Het verzoek van de bank bevat bedrag en begunstigde, de wallet toont ze, en de ondertekende presentatie bevat ze |
| Authenticatiecode | Een handtekening van de bankapp | De ondertekende presentatie van de attestatie, die de bank verifieert |
| Intrekking | De bank blokkeert de app | De bank trekt de attestatie in |

Let op wat er is gebeurd. Het credential komt van de bank, en de beslissing om de betaling uit te voeren blijft bij de bank. Maar beide factoren, het scherm waarop de klant het bedrag ziet en de sleutel die de authenticatiecode voortbrengt, zijn nu van de wallet. Daar begint de aansprakelijkheidsvraag.

## Wat SCARLET is

SCARLET staat voor *SCA acceptance Rulebook and Liability framework for EUDIW Transactions*. Het is een scheme van de EPC, de organisatie achter de SEPA-betaalschemes, ontwikkeld op uitnodiging van de Europese Commissie en met nauwe betrokkenheid van de Commissie en de EBA. Het bestuur van de EPC keurde het goed op 24 september 2026 en [maakte het bekend op 19 oktober 2026](https://www.europeanpaymentscouncil.eu/document-library/press-releases/press-release-epc-launches-scarlet-initiative-supporting-eu-digital) ([persbericht, pdf](https://www.europeanpaymentscouncil.eu/sites/default/files/kb/file/2026-10/EPC267-26%20v1.0%20SCARLET%20press%20release.pdf)). Het is voor het eerst dat de EPC buiten de betaalschemes treedt en zich met infrastructuur voor digitale identiteit bezighoudt.

Het scheme krijgt vier onderdelen:

- een zakelijk en contractueel kader: wie de deelnemers zijn, wie mag toetreden en welke rechten en plichten ze hebben;
- gemeenschappelijke functionele en operationele regels;
- technische specificaties die voortbouwen op het [Architecture and Reference Framework](https://eudi.dev/latest/architecture-and-reference-framework-main/) (ARF 3.0.0), de betaalspecificatie [TS12](https://github.com/eu-digital-identity-wallet/eudi-doc-standards-and-technical-specifications/blob/main/docs/technical-specifications/ts12-electronic-payments-SCA-implementation-with-wallet.md) en de [bevindingen van de Large Scale Pilots](https://aptitude.digital-identity-wallet.eu/wallet-use/payments-with-strong-customer-authentication/);
- een aansprakelijkheidskader tussen betaaldienstverleners (PSP's) en walletaanbieders.

Versie 1.0 wordt geschreven onder [PSD2](https://eur-lex.europa.eu/legal-content/NL/TXT/?uri=CELEX:32015L2366) en de [technische reguleringsnormen van de EBA voor SCA](https://eur-lex.europa.eu/legal-content/NL/TXT/?uri=CELEX:32018R0389). Versie 1.1 breidt het uit naar de Payment Services Regulation (PSR). Wat dat betekent staat [verderop](#wat-de-psr-verandert).

## Waarom nu

De aanleiding is [eIDAS 2](https://eur-lex.europa.eu/legal-content/NL/TXT/?uri=CELEX:32024R1183). Artikel 5f, lid 2, bepaalt dat private vertrouwende partijen die verplicht zijn sterke gebruikersauthenticatie toe te passen, waaronder banken en financiële dienstverleners, de EUDI wallet moeten accepteren als de gebruiker daar vrijwillig om vraagt. De deadline is 24 december 2027. Lidstaten moeten uiterlijk 24 december 2026 ten minste één wallet aanbieden.

De EPC [verwacht](https://www.europeanpaymentscouncil.eu/news-insights/news/epc-launches-scarlet-initiative-support-consistent-use-eu-digital-identity) meer dan 3.000 PSP's en meer dan 27 walletaanbieders in de EU en EER. Zonder gemeenschappelijke regels zijn dat 3.000 maal 27 bilaterale vraagstukken over techniek, contracten en aansprakelijkheid. Een scheme maakt daar één rulebook van waar elke partij één keer voor tekent.

## De paradigmawisseling: aansprakelijk voor een middel dat je niet koos

Onder PSD2 is de verdeling eenvoudig en streng. Is een betaling niet toegestaan, dan betaalt de bank de klant terug. Heeft de bank geen SCA toegepast, dan draagt de klant helemaal geen verlies, tenzij hij zelf frauduleus handelde. En de bewijslast ligt bij de bank: zij moet aantonen dat de betaling is geauthenticeerd, en het enkele feit dat de inloggegevens zijn gebruikt is niet genoeg om te bewijzen dat de klant de betaling heeft toegestaan.

Banken konden dit aanvaarden omdat zij het SCA-middel zelf kozen en beheersten. [The Quantum Space](https://thequantumspace.org/2026/10/27/europes-digital-identity-wallet-is-entering-the-payments-business/) noemt wat nu volgt een paradigmawisseling. Zij bepaalden hoe het werd gebouwd, hoe klanten zich aanmeldden en wat er werd vastgelegd. Met een EUDI wallet wordt die koppeling doorgesneden. De burger kiest de wallet. De bank moet hem accepteren. De bank blijft aansprakelijk tegenover de klant.

{{< callout label="De kern van het probleem" quote="Banken aanvaardden strikte aansprakelijkheid omdat zij het authenticatiemiddel beheersten. Nu kiest de klant het middel, en de aansprakelijkheid blijft waar ze was." >}}
{{< /callout >}}

## SCA in een bankapp is veel meer dan twee factoren

Het is verleidelijk om SCA te zien als een pincode plus een toestel, en te concluderen dat elke gecertificeerde wallet dat net zo goed kan. Voor de cryptografie klopt dat. Maar een moderne bankapp doet veel meer op het moment dat een klant een betaling goedkeurt, en het meeste daarvan heeft niets met de twee factoren te maken. Een bankapp is net zo goed een fraudesensor als een authenticatiemiddel. De Betaalvereniging Nederland zegt hetzelfde: [SCA onder PSD2 omvat meer dan tweefactorauthenticatie](https://www.betaalvereniging.nl/kennisbank/digitale-identiteit/eidas-2-betalingsverkeer/).

Wat banken in de loop der jaren in hun eigen apps hebben gebouwd:

- **Toestelbinding en gecontroleerde activatie.** De bank bepaalt hoe een app op een nieuwe telefoon wordt geactiveerd: met een ID-scan, een kaartlezer, een brief of een bezoek aan een kantoor. Zij bepaalt ook wat een pas geactiveerd toestel mag doen.
- **Integriteit van het toestel.** Detectie van geroote of gejailbreakte telefoons, emulators, hooking-frameworks, nagemaakte apps en bekende malware, met app shielding tegen manipulatie.
- **Detectie van overlays, schermdelen en overnamesoftware.** De app merkt het als een andere app eroverheen tekent of als het scherm wordt gedeeld via een hulpprogramma voor ondersteuning op afstand. Dat is het standaardscenario bij helpdeskfraude.
- **Gespreksdetectie.** Verschillende banken tonen een waarschuwing, of blokkeren de goedkeuring, als de klant aan het bellen is terwijl hij een betaling goedkeurt. Dit richt zich rechtstreeks op bankhelpdeskfraude.
- **Gedragssignalen.** Hoe de klant typt, veegt en navigeert, en of deze sessie lijkt op die klant of op iemand die door de schermen wordt geleid.
- **Context voor risicoscores.** Toestelkenmerken, locatie, netwerk en sessiegeschiedenis voeden in real time de transactiemonitoring van de bank.
- **Dynamic linking op een scherm dat de bank ontwerpt.** De klant ziet bedrag en begunstigde in een interface die de bank beheert, met haar eigen formuleringen en haar eigen plek voor waarschuwingen.
- **Gerichte frictie.** Waarschuwingen in context ("wordt u gevraagd geld over te maken naar een veilige rekening?"), bedenktijd na een limietverhoging of een nieuw toestel, vertraagde uitvoering van ongebruikelijke betalingen.
- **Herstel en noodstop.** De bank bepaalt hoe een klant weer toegang krijgt na verlies van een telefoon, een klassieke route voor accountovername, en kan een app direct blokkeren.
- **Bewijs.** De bank heeft de logging van elke stap, in de vorm die zij nodig heeft voor een geschil of een toezichthouder.

De meeste fraudeschade ontstaat tegenwoordig niet door gebroken cryptografie. Ze ontstaat doordat klanten worden gemanipuleerd om een betaling zelf goed te keuren. De maatregelen hierboven bestaan juist voor dat geval, en ze zitten in de app.

## Wat verandert als de wallet de authenticatie doet

Zoals hierboven beschreven geeft in het [TS12](https://github.com/eu-digital-identity-wallet/eudi-doc-standards-and-technical-specifications/blob/main/docs/technical-specifications/ts12-electronic-payments-SCA-implementation-with-wallet.md)-model de rekeninghoudende PSP de SCA-attestatie uit, presenteert de wallet haar gebonden aan de transactie, en verifieert de bank haar. De wallet is drager en authenticatiemiddel. Hij is niet de partij die de betaling autoriseert.

Daarmee houdt de bank belangrijke knoppen in handen en raakt ze andere kwijt.

| Maatregel | Eigen app van de bank | EUDI wallet |
|---|---|---|
| Besluit om de SCA-attestatie uit te geven en in te trekken | Bank | Bank |
| Transactiemonitoring aan de serverkant, limieten, controle van de begunstigde | Bank | Bank |
| Eindbeslissing om uit te voeren of te weigeren | Bank | Bank |
| Activatie en herstel van de app op een toestel | Bank | Walletaanbieder |
| Beleid voor pincode en biometrie, aantal pogingen | Bank | Walletaanbieder |
| Controles op toestelintegriteit en malware | Bank, afgestemd op eigen fraudepatronen | Walletaanbieder, volgens certificeringseisen |
| Detectie van schermdelen, overlays en gesprekken | Bank | Buiten de controle van de bank, en geen standaardeis voor wallets |
| Gedrags- en toestelsignalen voor risicoscores | Bank | Worden niet met de bank gedeeld |
| Goedkeuringsscherm, waarschuwingen en frictie | Bank | Walletaanbieder, binnen wat de specificaties toelaten |
| Reactiesnelheid op een nieuw aanvalspatroon | Eigen releasecyclus van de bank | Releasecyclus van de walletaanbieder, met wijzigingsbeheer uit de certificering |
| Logging en bewijs van de goedkeuring | Bank | Verdeeld over bank en walletaanbieder |

Drie punten springen eruit.

**De signalen stoppen.** Een EUDI wallet is gebouwd op dataminimalisatie. Hij hoort een vertrouwende partij niet te vertellen wat er verder op de telefoon gebeurt, en een walletaanbieder hoort niet te zien wat zijn gebruikers doen. Vanuit privacy is dat precies de bedoeling van het ontwerp. Vanuit fraudebestrijding betekent het dat de risico-engine van de bank zijn rijkste bron van invoer verliest, uitgerekend op het moment van goedkeuring.

**Het moment van goedkeuring verhuist.** De waarschuwing dat een klant aan het bellen is, de extra vraag bij een ongebruikelijke begunstigde, de bedenktijd: ze werken omdat de bank het scherm bezit waarop de klant ja zegt. Met een wallet zegt de klant ergens anders ja. De bank kan nog steeds frictie toevoegen ervoor en erna, in haar eigen kanaal, maar niet in de goedkeuring zelf.

**Certificering is geen fraudepreventie.** EUDI wallets worden gecertificeerd op betrouwbaarheidsniveau hoog, en zoals we [vorige week beschreven](/blog/dutch-eudi-wallet-certification-system/) is dat een zwaar regime. Maar het certificeert dat de wallet bestand is tegen aanvallers en dat de aanbieder zijn processen beheerst. Het zegt weinig over een klant die door een nepbankmedewerker wordt overgehaald een betaling goed te keuren. Dat was nooit de taak van de wallet. Het was de taak van de bank, en de bank deed dat in haar app.

De positie van de bank is dus deze: zij moet een authenticatiemiddel accepteren waar zij niet in kan kijken, zij verliest een deel van haar fraudemaatregelen, en onder PSD2 betaalt zij de klant eerst terug. Onder de PSR wordt dit zwaarder. Daarom is een gemeenschappelijk rulebook nodig, en daarom is aansprakelijkheid geen hoofdstuk van SCARLET maar het hart ervan.

## Wat de PSR verandert

SCARLET 1.0 wordt geschreven voor het recht zoals het nu geldt: PSD2 en de technische reguleringsnormen van de EBA. Versie 1.1 volgt de Payment Services Regulation, die de gedragsregels van PSD2 vervangt door een verordening die rechtstreeks geldt in elke lidstaat. De PSR is overeengekomen maar nog niet in werking. De [definitieve compromistekst](https://www.algoodbody.com/insights-publications/psd-3-psr-final-compromise-texts-published) is in 2026 gepubliceerd, de formele vaststelling wordt in december 2026 verwacht, en het grootste deel wordt 21 maanden na inwerkingtreding van toepassing, dus in de loop van 2028.

De PSR lost de aansprakelijkheidsvraag tussen banken en walletaanbieders niet op. Ze maakt het duurder om die vraag open te laten. Vier wijzigingen zijn hier van belang, op basis van de overeengekomen tekst en de [samenvattingen die tot nu toe zijn verschenen](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/psd3-psr-what-the-eus-new-payments-rules-mean-for-your-business-102mrom):

- **Een recht op terugbetaling bij spoofing.** Onder PSD2 heeft een klant die door een nepbankmedewerker wordt overgehaald een betaling goed te keuren, die betaling formeel toegestaan. Terugbetaling hangt dan af van nationale praktijk of coulance. De PSR geeft de klant recht op terugbetaling wanneer een fraudeur zich voordoet als de bank, tenzij de klant grof nalatig was of aan de fraude meedeed. Dit is dezelfde categorie fraude waarvoor banken gespreksdetectie, detectie van schermdelen en waarschuwingen in de app hebben gebouwd. Met een wallet heeft de bank die maatregelen niet meer in handen op het moment dat haar aansprakelijkheid voor die fraude wet wordt.
- **Zwaardere plichten voor monitoring en gegevensdeling.** PSP's moeten transactiemonitoring uitvoeren die SCA ondersteunt en fraude opspoort, en ze mogen fraudegegevens met elkaar delen. Een bank die minder signalen krijgt uit de goedkeuringsstap moet dat aan de serverkant compenseren, en zal willen weten wat een wallet haar kan vertellen.
- **Uitbesteding van SCA wordt een formele categorie.** Zoals [RegReporting Desk](https://regreportingdesk.com/epc-scarlet-eudi-wallet-sca-acceptance-psps-eidas-2/) beschrijft, eist de PSR een uitbestedingsovereenkomst wanneer een technische dienstverlener de elementen van SCA levert en verifieert voor de PSP van de betaler, en zegt een overweging dat de PSP volledig aansprakelijk blijft wanneer de aanbieder van een pass-through wallet geen SCA toepast. Of een aanbieder van een EUDI wallet hieronder valt, hangt af van de definitieve formulering en van wat de wallet feitelijk doet. Is dat zo, dan heeft de bank een contract nodig met elke wallet die zij accepteert. Dat kunnen 3.000 PSP's en 27 of meer walletaanbieders niet bilateraal regelen.
- **Geen wettelijke aansprakelijkheid voor technische dienstverleners.** Het Commissievoorstel uit 2023 maakte technische dienstverleners rechtstreeks aansprakelijk voor schade wanneer zij SCA niet ondersteunen. Volgens Freshfields heeft die regel de onderhandelingen niet overleefd. De wet zegt dus wie de klant betaalt, namelijk de bank, en laat het verhaal op de walletaanbieder over aan het contract. Dat contract is SCARLET.

De PSR verhoogt dus de inzet aan beide kanten. Voor banken valt meer fraude onder verplichte terugbetaling terwijl een deel van de preventie uit hun app verdwijnt. Voor walletaanbieders brengt het uitbestedingskader contracten, auditrechten en toezicht dichterbij. Daarom verdient ook de splitsing in twee versies aandacht: versie 1.0 legt de structuur vast onder de regels van PSD2, en versie 1.1 moet ongeveer een jaar later een aanzienlijk zwaarder aansprakelijkheidsregime in die structuur passen. Banken en walletaanbieders doen er goed aan het eerste rulebook al met de PSR in gedachten te lezen.

## Waarom aansprakelijkheid al het andere bepaalt

Elk ander onderdeel van het scheme volgt uit het antwoord op één vraag: als een betaling die met een wallet is geauthenticeerd frauduleus blijkt, wie draagt dan welk deel van de schade, en onder welke voorwaarden?

- Draagt de bank alles, dan zullen banken strenge toelatingsregels voor wallets willen, aanvullende technische eisen en auditrechten bovenop de eIDAS-certificering.
- Draagt de walletaanbieder een deel, dan heeft die aanbieder inkomsten of een verzekering nodig om dat te dekken, en moet het scheme iets zeggen over vergoedingen.
- Weet niemand het, dan wordt elk geschil een bilaterale juridische discussie. Dat is de situatie die het scheme juist moet voorkomen.

[Een analyse](https://www.financexmagazine.com/post/eu-digital-identity-wallets-get-a-payments-rulebook-ahead-of-eidas-2-0) vatte het goed samen: de verdeling van aansprakelijkheid bepaalt de economie van elke transactie die met een wallet wordt geauthenticeerd.

Op dit moment is hier niets over besloten. Er is nog geen tekst van het rulebook. Er is niets gepubliceerd over tarieven of vergoedingen. Het is niet duidelijk hoe de toelating van walletaanbieders eruit gaat zien, of die verder gaat dan eIDAS-certificering, en of walletaanbieders formeel moeten toetreden tot het scheme zoals PSP's toetreden tot de SEPA-schemes. De eerste echte tekst wordt verwacht bij de [publieke consultatie in de zomer van 2027](https://thepaypers.com/fraud-and-fincrime/news/epc-to-develop-scarlet-scheme-for-eu-digital-identity-wallets).

Enkele richtingen zijn wel zichtbaar:

- **Het uitbestedingskader.** Het [concept van de terms of reference](https://www.europeanpaymentscouncil.eu/sites/default/files/kb/file/2026-11/EPC281-26v1.0%20ToR%20SCARLET%20MSG.pdf) voor de multi-stakeholdergroep rekent het ontwerpen van uitbestedingseisen tussen PSP's en walletaanbieders tot de scope, en de PSR voorziet in een uitbestedingsovereenkomst wanneer een technische dienstverlener de elementen van SCA levert en verifieert voor een PSP. Dat werkt naar twee kanten. In een uitbestedingsrelatie blijft de PSP verantwoordelijk en betaalt hij normaal gesproken voor de dienst. De aanbieder aanvaardt op zijn beurt SLA's, auditrechten en toezichtseisen.
- **Schuldaansprakelijkheid gekoppeld aan certificering.** Een walletaanbieder is aansprakelijk als de schade volgt uit een falen van de wallet of een schending van zijn gecertificeerde verplichtingen, en anders niet.
- **Plafonds en verzekering.** De aansprakelijkheid per incident of per jaar is begrensd en verzekerbaar.
- **Staatsgarantie voor publieke wallets.** Een lidstaat staat garant voor zijn eigen wallet. Dat lost het probleem op voor publieke wallets en creëert er een voor private aanbieders.
- **Een standaardtariefmodel.** De EPC heeft dit eerder gedaan. In het [SPAA-scheme](https://www.europeanpaymentscouncil.eu/document-library/other/version-10-spaa-scheme-default-fees) zijn standaardtarieven tussen deelnemers berekend door een onafhankelijke economische adviseur.

## Het perspectief van een walletaanbieder

[eIDAS 2](https://eur-lex.europa.eu/legal-content/NL/TXT/?uri=CELEX:32024R1183) (artikel 5 bis, lid 13) maakt uitgifte, gebruik en intrekking van een wallet gratis voor natuurlijke personen. Dat is terecht. Maar het betekent dat een walletaanbieder geen inkomsten heeft van de gebruiker. Als SCARLET banken een verhaalsrecht geeft op walletaanbieders en zwijgt over vergoedingen, dan draagt een private walletaanbieder betaalrisico voor 3.000 PSP's zonder inkomsten die daartegenover staan. Geen serieuze organisatie kan daarvoor tekenen.

Onze positie, als inbreng voor de discussie:

1. **Aansprakelijkheid moet op schuld gebaseerd en begrensd zijn.** Een walletaanbieder hoort in te staan voor wat hij beheerst: de wallet, de sleutels, zijn processen. Hij kan niet instaan voor de risicobeslissingen van de bank, of voor social engineering die geen enkel authenticatiemiddel kan voorkomen.
2. **Een scheme dat risico toewijst moet ook vergoedingen regelen.** Risico zonder inkomsten is geen bedrijfsmodel. Wordt het uitbestedingskader gebruikt, gebruik het dan volledig, inclusief het deel waarin de uitbestedende partij voor de dienst betaalt.
3. **Publieke en private wallets hebben een gelijk speelveld nodig.** Wordt staatsgarantie het toegangsbewijs, dan worden alleen wallets van lidstaten geaccepteerd voor betalingen, en wordt de keuze die eIDAS 2 burgers geeft theoretisch.
4. **Los het probleem van de fraudesignalen op met ontwerp, niet met surveillance.** Banken hebben zekerheid nodig op het moment van goedkeuring. Wallets mogen geen telemetriekanaal worden. Daartussen is ruimte: heldere eisen aan wat de wallet zelf controleert, en gestandaardiseerde, minimale signalen die een gebruiker kan begrijpen.

## Bewijs maakt de aansprakelijkheidsvraag kleiner

Een groot deel van elke aansprakelijkheidsdiscussie is in feite een bewijsdiscussie. Wie kan aantonen wat er is gebeurd? Onder PSD2 moet de bank bewijzen dat de klant de betaling heeft geauthenticeerd. Met een wallet ligt een deel van dat bewijs bij de walletaanbieder.

Hier doet het ontwerp van de wallet ertoe. Yivi bouwt een eigen WSCA op basis van SECDSA, een schema met gesplitste sleutels waarin een handtekening alleen tot stand komt met het toestel en de pincode van de gebruiker samen met de hardware security module van de aanbieder. Een eigenschap van dat ontwerp is dat de goedkeuring van een specifieke transactie cryptografisch bewijs achterlaat dat de aanbieder niet in zijn eentje kan produceren. In een geschil helpt dat om drie gevallen te onderscheiden die anders door elkaar lopen: de wallet faalde, het toestel en de pincode van de klant zijn gebruikt, of de transactiegegevens zijn onderweg gewijzigd.

Beter bewijs beantwoordt niet de vraag wie betaalt voor social engineering. Het maakt het model van schuldaansprakelijkheid wel werkbaar, omdat schuld kan worden vastgesteld.

## Wie er aan tafel zit

De governance is net zo belangrijk als de inhoud. De SCARLET Task Force, bestaande uit EPC-leden van de PSP-kant, schrijft het rulebook en de technische specificaties. Het bestuur van de EPC keurt ze goed. Een Multi-Stakeholder Group (MSG) adviseert beide.

Volgens het [concept van de terms of reference](https://www.europeanpaymentscouncil.eu/sites/default/files/kb/file/2026-11/EPC281-26v1.0%20ToR%20SCARLET%20MSG.pdf) heeft de MSG maximaal 30 leden: de voorzitter van de Task Force, maximaal vier andere leden van de PSP-kant, maximaal 11 aanbieders van EUDI wallets, maximaal twee Large Scale Pilots, en maximaal 12 leden uit consumenten-, winkeliers- en bedrijfsverenigingen, commerciële walletaanbieders, technologieleveranciers en standaardisatieorganisaties. DG CNECT, DG FISMA, ENISA, FIDO, ETSI en de OpenID Foundation zijn waarnemer. Er zijn twee covoorzitters, één PSP en één walletaanbieder. De groep besluit bij consensus, of anders met een tweederdemeerderheid, en minderheidsstandpunten worden aan het bestuur gemeld.

Twee dingen vallen op. De MSG is alleen adviserend. Dat is een zwakkere positie dan de MSG had in het SPAA-scheme, waar die het rulebook en de standaardtarieven beheerde. En met meer dan 27 walletaanbieders en 11 zetels gaan de meeste zetels waarschijnlijk naar wallets van lidstaten. De partijen over wier aansprakelijkheid het gaat, houden de pen niet vast.

## Tijdlijn

| Datum | Mijlpaal |
|---|---|
| 24 september 2026 | Bestuur van de EPC keurt SCARLET goed |
| 19 oktober 2026 | Publieke aankondiging |
| 20 november 2026 | Concept van de terms of reference voor de MSG gepubliceerd bij de oproep voor kandidaten |
| 11 december 2026, 18:00 CET | Deadline voor aanmelding voor de MSG |
| 24 december 2026 | Lidstaten moeten ten minste één wallet aanbieden. **Deze deadline wordt niet overal gehaald:** Nederland verwacht de NL Wallet bijvoorbeeld niet vóór 2028 |
| Zomer 2027 | Publieke consultatie over versie 1.0 |
| December 2027 | Publicatie van versie 1.0, gevolgd door een implementatieperiode |
| 24 december 2027 | Acceptatiedeadline uit eIDAS 2 voor banken. **Kan ook opschuiven** als de wallets waarvan zij afhangt te laat zijn |
| 2028/2029 | PSR naar verwachting van toepassing, versie 1.1 |

Twee dingen in deze tijdlijn kloppen niet met elkaar.

Ten eerste wordt de walletdeadline van december 2026 niet gehaald. Lidstaten lopen achter, en Nederland verwacht de eigen wallet pas in 2028. De acceptatieplicht voor banken is vastgesteld op één jaar nadat de wallets er hadden moeten zijn. Zijn de wallets te laat, dan valt er voor een bank op 24 december 2027 weinig te accepteren, en wordt het lastig te verdedigen dat banken worden gehouden aan een datum die lidstaten zelf niet hebben gehaald. Wij verwachten daarom dat ook de acceptatiedeadline kan opschuiven, formeel of in de manier waarop toezichthouders handhaven. Voor de duidelijkheid: dat is onze verwachting. Vandaag staat de datum in de verordening en is er niets besloten.

Ten tweede verschijnt het rulebook in dezelfde maand waarin de acceptatieplicht ingaat. De implementatieperiode voor bouwen, testen, aansluiten en certificeren komt daarna.

Geen van beide is een reden om te wachten. Een mogelijk uitstel is geen plan, wallets uit andere lidstaten en van private aanbieders kunnen er eerder zijn dan de nationale, en de aansprakelijkheidsregels worden nu geschreven. Banken zullen hun walletacceptatie moeten voorbereiden voordat de regels definitief zijn.

## Wat nu te doen

**Als u bij een bank of PSP werkt:**

- Breng in kaart welke fraudemaatregelen in uw app zitten en welke aan de serverkant. Op de eerste groep verliest u het zicht bij een wallet. De tweede groep kunt u versterken.
- Bepaal wat uw beleid voor SCA-attestaties wordt: wie er een krijgt, voor welke wallets, met welke limieten, en wanneer u hem intrekt.
- Volg SCARLET via uw vertegenwoordiging in de EPC en reageer op de consultatie in de zomer van 2027.
- Ga nu in gesprek met walletaanbieders. De vragen aan beide kanten zijn concreet en geen van beide kanten kan ze alleen beantwoorden.

**Als u walletaanbieder bent:** meld u vóór 11 december 2026 aan voor de MSG, en reageer op de consultatie. De [oproep voor kandidaten](https://www.europeanpaymentscouncil.eu/news-insights/news/epc-launches-call-candidates-scarlet-multi-stakeholder-group) staat op de website van de EPC.

Werkt u bij een bank aan betalingsverkeer of fraude en wilt u sparren over wat een wallet u wel en niet kan bieden, [neem dan contact op](https://yivi.app/contact/). We zoeken het liever nu samen uit dan in een geschil in 2028.

---

## Meer weten

- **De oproep van de EPC voor de SCARLET MSG:** [europeanpaymentscouncil.eu](https://www.europeanpaymentscouncil.eu/news-insights/news/epc-launches-call-candidates-scarlet-multi-stakeholder-group)
- **De aankondiging van de EPC:** [persbericht](https://www.europeanpaymentscouncil.eu/document-library/press-releases/press-release-epc-launches-scarlet-initiative-supporting-eu-digital) en [nieuwsbericht](https://www.europeanpaymentscouncil.eu/news-insights/news/epc-launches-scarlet-initiative-support-consistent-use-eu-digital-identity)
- **De terms of reference van de MSG:** [EPC281-26, concept (pdf)](https://www.europeanpaymentscouncil.eu/sites/default/files/kb/file/2026-11/EPC281-26v1.0%20ToR%20SCARLET%20MSG.pdf)
- **SCA met de wallet, technisch:** [TS12 op GitHub](https://github.com/eu-digital-identity-wallet/eudi-doc-standards-and-technical-specifications/blob/main/docs/technical-specifications/ts12-electronic-payments-SCA-implementation-with-wallet.md) en de [APTITUDE-pilot over betalingen met SCA](https://aptitude.digital-identity-wallet.eu/wallet-use/payments-with-strong-customer-authentication/)
- **De lezing van de banken:** [Betaalvereniging Nederland over eIDAS 2 en betalingsverkeer](https://www.betaalvereniging.nl/kennisbank/digitale-identiteit/eidas-2-betalingsverkeer/)
- **De PSR:** [definitieve compromisteksten (A&L Goodbody)](https://www.algoodbody.com/insights-publications/psd-3-psr-final-compromise-texts-published) en [wat de nieuwe regels betekenen (Freshfields)](https://www.freshfields.com/en/our-thinking/blogs/risk-and-compliance/psd3-psr-what-the-eus-new-payments-rules-mean-for-your-business-102mrom)
- **Berichtgeving en analyse:** [The Paypers](https://thepaypers.com/fraud-and-fincrime/news/epc-to-develop-scarlet-scheme-for-eu-digital-identity-wallets), [Biometric Update](https://www.biometricupdate.com/202610/european-payments-council-launches-scarlet-framework-for-eudi-wallet-payments), [The Quantum Space](https://thequantumspace.org/2026/10/27/europes-digital-identity-wallet-is-entering-the-payments-business/), [RegReporting Desk](https://regreportingdesk.com/epc-scarlet-eudi-wallet-sca-acceptance-psps-eidas-2/), [FinanceX Magazine](https://www.financexmagazine.com/post/eu-digital-identity-wallets-get-a-payments-rulebook-ahead-of-eidas-2-0)
- **De acceptatieplicht:** [Verordening (EU) 2024/1183, artikelen 5a en 5f](https://eur-lex.europa.eu/legal-content/NL/TXT/?uri=CELEX:32024R1183)
- **Wat de certificering van een wallet dekt:** [Het Nederlandse certificeringsstelsel voor EUDI wallets](/blog/dutch-eudi-wallet-certification-system/)
- **Yivi en de EUDI Wallet:** [Yivi zet grote stap in EUDI wallet compatibiliteit](/blog/yivi-eudi-wallet-compatibility/)
- **Neem contact op:** [yivi.app/contact](https://yivi.app/contact/)
