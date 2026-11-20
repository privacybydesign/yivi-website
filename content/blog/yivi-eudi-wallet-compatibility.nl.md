---
title: "Yivi zet grote stap in EUDI wallet compatibiliteit"
date: 2026-06-25
draft: false
author: "Yivi Team"
description: "De nieuwe Yivi-release in de app store ondersteunt het DIIPv5 interop profile. Daarmee zet Yivi een grote stap richting compatibiliteit met de EUDI-wallet, en kunnen onze eigen issuers voortaan ook via OpenID4VP worden gebruikt."
featured_image: "/img/blog/eduwallet.png"
featured_image_contain: true
tags: ["Yivi", "EUDI Wallet", "DIIP", "OpenID4VP", "OpenID4VCI", "open standaarden", "interoperabiliteit", "SD-JWT VC", "eIDAS"]
---

De nieuwste Yivi-release staat in de app store, en die brengt een belangrijke nieuwe mogelijkheid mee. Yivi ondersteunt vanaf nu het [DIIPv5 interop profile](https://fidescommunity.github.io/DIIP/). Dat klinkt technisch, maar het komt neer op iets eenvoudigs: Yivi spreekt nu dezelfde taal als de bredere wereld van Europese digitale identiteit, en zet daarmee een grote stap richting compatibiliteit met de EUDI-wallet.

## Wat is het DIIP interop profile?

Het Decentralized Identity Interop Profile, kortweg DIIP, is een interoperabiliteitsprofiel dat een concrete set standaarden en verplichte features vastlegt. In plaats van dat elke partij zelf dozijnen losse specificaties moet kiezen en implementeren, kun je simpelweg zeggen "wij gebruiken DIIPv5", en weet je dat je systemen op elkaar aansluiten.

DIIPv5 is goedgekeurd op 15 januari 2026 en kiest onder andere voor:

- **OpenID4VP** voor het presenteren van credentials, met ondersteuning voor zowel same-device- als cross-device-flows.
- **OpenID4VCI** voor het uitgeven van credentials, inclusief de pre-authorized code flow en de authorization code flow met PKCE en PAR.
- **SD-JWT VC** als credentialformaat, hetzelfde selectief onthulbare formaat dat ook in de Europese wallet-koers centraal staat.
- **ES256** als handtekeningalgoritme, en **did:jwk** en **did:web** voor het identificeren van issuers, houders en verifiers.
- De **IETF Token Status List** voor intrekking, en validFrom/validUntil voor geldigheid.

Het zijn precies de protocollen en formaten waar Europa met eIDAS 2.0 en de EUDI-wallet naartoe beweegt. Door DIIPv5 te ondersteunen sluit Yivi aan op die richting, in plaats van een eigen, leverancierspecifiek pad te lopen.

{{< partners >}}
<figure style="margin: 1.5rem auto 2rem; text-align: center;">
  <img src="/img/blog/eduid.png" alt="Yivi is nu inzetbaar binnen het EduWallet-project van SURF" loading="lazy" style="max-width: 640px; width: 100%; height: auto; border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.12);">
  <figcaption style="font-size: 0.85rem; color: #6b7280; margin-top: 0.6rem;">Yivi is nu inzetbaar binnen het EduWallet-project van SURF.</figcaption>
</figure>
{{< /partners >}}

## Wat dit voor jou betekent

Het mooiste van deze stap zit in de praktische gevolgen. Onze eigen issuers, de partijen die vandaag al credentials uitgeven aan Yivi-gebruikers, zijn voortaan ook te gebruiken met **OpenID4VP**. Een verifier die op de open OpenID4VP-standaard bouwt, kan dus credentials uitvragen die in Yivi zijn uitgegeven, zonder dat daar een Yivi-specifieke integratie voor nodig is.

Dat betekent dat de credentials die je gebruikers al in hun Yivi-wallet bewaren, breder inzetbaar worden. Dezelfde wallet, dezelfde credentials, maar nu bruikbaar binnen het bredere ecosysteem dat zich rond de EUDI-wallet vormt. Voor verifiers en issuers verlaagt dit de drempel om mee te doen, en het maakt Yivi een natuurlijke opstap naar een wereld waarin Europese wallets en standaarden de norm zijn.

## Open standaarden als fundament

Deze release past in een bewuste keuze die Yivi al langer maakt: bouwen op de open standaarden die Europa daadwerkelijk omarmt, niet op een gesloten profiel dat aan één leverancier vastzit. OpenID4VP, OpenID4VCI en SD-JWT VC zijn dezelfde bouwstenen die wereldwijd worden gebruikt voor de EU Digital Identity Wallet.

Door DIIPv5 te ondersteunen kiest Yivi voor interoperabiliteit boven lock-in. Je gebruikers houden hun credentials in hun eigen wallet, op hun eigen telefoon, en jij bindt je toekomst niet aan de roadmap van één bedrijf. Open standaarden betekenen dat systemen op elkaar aansluiten, en dat je kunt meebewegen met de Europese ontwikkelingen in plaats van ernaast te staan.

## Aan de slag

- **Update de Yivi-app**: de nieuwe release met DIIPv5-ondersteuning staat in de app store, beschikbaar voor iOS en Android.
- **Begrijp wat Yivi is**: [docs.yivi.app/what-is-yivi](https://docs.yivi.app/what-is-yivi)
- **Voor ontwikkelaars**: [yivi.app/for_developers](https://yivi.app/for_developers/)
- **Meer over DIIPv5**: [fidescommunity.github.io/DIIP](https://fidescommunity.github.io/DIIP/)
- **Neem contact op**: vragen over het implementeren van Yivi met OpenID4VP? [Contact](https://yivi.app/contact/)
