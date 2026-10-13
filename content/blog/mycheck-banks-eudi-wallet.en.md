---
title: "MyCheck: why banks and insurers are building their own EUDI Wallet"
date: 2026-10-13
draft: false
author: "Yivi Team"
description: "ABN AMRO, Achmea, ASN, Deloitte, KPN and Rabobank are building MyCheck, a Dutch digital identity wallet under eIDAS 2.0. Why would banks and insurers build a wallet? Because under eIDAS, PSD2 and the upcoming PSD3, the wallet is becoming the front door to every financial service."
featured_image: "/img/blog/eudiwallet.png"
tags: ["MyCheck", "EUDI Wallet", "eIDAS", "PSD2", "PSD3", "strong customer authentication", "KYC", "digital sovereignty", "open source", "digital euro"]
---

On 13 October 2026, a coalition of Dutch organisations announced that it is building a digital identity wallet called **MyCheck**. The coalition is ABN AMRO, Achmea, ASN, Deloitte, KPN and Rabobank. A.S.R. and Nationale-Nederlanden have said they want to use it, and talks with other parties are ongoing. According to the [press release](https://nieuws.achmea.nl/bedrijfsleven-ontwikkelt-met-mycheck-een-onafhankelijke-digitale-identiteitswallet/), MyCheck will comply with European rules, let users decide for themselves what they share with companies and governments, and be built together with the Dutch government at no cost to the government or to users. It is positioned explicitly as a Dutch alternative to similar services from large international tech companies.

The functionality will sound familiar: prove your age without revealing your name, address or date of birth, log in to multiple organisations from one app, reuse verified data instead of filling in the same forms again, and sign contracts digitally. This is the EU Digital Identity (EUDI) Wallet agenda that eIDAS 2.0 requires every member state to deliver by the end of 2027.

The more interesting question is not *what* MyCheck will do, but *why* banks and insurers are suddenly building a wallet at all. They are not identity companies. So what changed?

## The wallet is becoming the front door to the bank

The short answer is that a wallet is a means of **strong customer authentication**, and in the financial sector strong customer authentication is regulated territory.

Under PSD2, every bank has to apply strong customer authentication (SCA) when you log in to your account or initiate a payment: two independent factors, such as something you have (your phone) and something you know or are (a PIN or your fingerprint). Today, the bank app *is* that SCA instrument. It is the reason you install your bank's app in the first place, and it is the bank's most valuable touchpoint with you.

eIDAS 2.0 changes the picture. The regulation requires private relying parties that are obliged by law to use strong user authentication, explicitly including **banking and financial services**, to accept the EUDI Wallet when the user chooses to use it (Article 5f(2) of the amended eIDAS Regulation). The upcoming **PSD3** and the accompanying **Payment Services Regulation** build on this, and the EUDI Architecture and Reference Framework already includes payment authentication as a use case. Put together, the wallet is on track to become a recognised SCA instrument for payments.

The same applies to onboarding. Banks and insurers must identify their customers before doing business with them (KYC, under the anti-money laundering rules). eIDAS 2.0 obliges them to accept the EUDI Wallet for that identification, too. The person identification data in a wallet is backed by the state, so it is at least as strong as a photo of a passport and a selfie.

Follow that through and the consequence is significant: **whoever controls the wallet controls the moment of authentication and onboarding**. If authentication and identity live in the wallet, the remaining parts of a bank app, showing your balance and moving money, are increasingly something any party could build on top of an EUDI Wallet. For a bank, that is a strategic risk. If you do not own the wallet, someone else owns the front door to your customers. Seen in that light, it makes perfect sense for banks and insurers to build one themselves.

{{< callout label="Not just the Netherlands: Sparkasse in Germany" quote="Die d-you-Wallet ist eine große Chance für unsere digitale Souveränität." >}}
The German Sparkassen-Finanzgruppe is a launch partner of **d-you**, Germany's state EUDI Wallet, which is scheduled to go live on 2 January 2027. At launch, Sparkasse customers can use the wallet to identify themselves in ten applications, such as opening a current or securities account. Logging in to online banking and approving transactions with the wallet are on the roadmap, and the Sparkassen explicitly link the digital identity to Wero, the European payment system. The quote is from Dr. Joachim Schmalzl, Executive Board Member of the DSGV. Source: [DSGV press release](https://www.dsgv.de/newsroom/presse/260910-pm-d-you-sparkassen-37.html).
{{< /callout >}}

## From 27 wallets to 27 wallets plus banks

Europe's approach to the EUDI Wallet has, so far, been largely national. Each of the 27 member states is responsible for providing a wallet, and in practice most of them have been building their own, with little shared code between them. The European Commission does publish a reference implementation, but the national efforts have largely gone their own way. That is a lot of parallel work on what is, in the end, the same standard.

MyCheck adds a new kind of player to that landscape: banks, insurers and telecom providers. That is good news. It shows the wallet is not a government-only project, and that the private sector sees real value in it. But it also risks repeating the same pattern one level down: more wallets, built separately, each with their own code and their own governance.

We think the EUDI Wallet is not the end game. It is a stepping stone. Europe is building, for the first time, a shared, sovereign infrastructure for identity and trust that does not depend on a handful of American tech platforms. Once that infrastructure exists, the next steps follow naturally, and **digital cash** is the most obvious one.

That is not speculation, it is in the EU's own legislative text. The Commission's [proposal for a regulation establishing the digital euro](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52023PC0369) (COM(2023) 369) requires that the front-end services through which people use the digital euro "shall be interoperable with or integrated in the European Digital Identity Wallets" (Article 25), and that wallets can be used for the know-your-customer check when opening a digital euro account, at the user's request. The European Data Protection Board and the European Data Protection Supervisor [highlighted exactly this link](https://www.edpb.europa.eu/our-work-tools/our-documents/edpbedps-joint-opinion/edpb-edps-joint-opinion-022023-proposal_en) in their joint opinion on the proposal, and welcomed its offline modality as a way to keep payment data to a minimum.

The legislation is moving. The Council [agreed its position on 19 December 2025](https://www.consilium.europa.eu/en/press/press-releases/2025/12/19/single-currency-council-agrees-position-on-the-digital-euro-and-on-strengthening-the-role-of-cash/), with a digital euro usable both online and offline. According to ECB Executive Board member Piero Cipollone, the European Parliament adopted its position in July 2026, trilogue negotiations are under way, and if the legislation is concluded this year the ECB aims to be [ready for a potential first issuance in 2029](https://www.ecb.europa.eu/press/key/date/2026/html/ecb.sp261006~0da978f159.en.html).

In other words: the wallet you use to prove who you are is designed to become the wallet you pay with.

Money is not the only thing building on the wallet. EU legislation is already lining up the next steps:

- **Your driving licence.** Under the new [Driving Licence Directive (EU) 2025/2205](https://eur-lex.europa.eu/eli/dir/2025/2205/oj/eng), mobile driving licences are issued for use with European Digital Identity Wallets, based on the ISO/IEC 18013-5 mdoc standard. The [mobile licence becomes the default format](https://transport.ec.europa.eu/news-events/news/modernised-eu-rules-driving-licences-and-driving-disqualifications-enter-force-2025-11-25_en), with a physical card still available on request.
- **Your signature.** The amended eIDAS Regulation requires every EUDI Wallet to let people sign with a qualified electronic signature, legally equivalent to a handwritten one, [free of charge for non-professional purposes](https://digital-strategy.ec.europa.eu/en/faqs/questions-answers-trust-services-under-european-digital-identity-regulation). That turns the wallet into a legal instrument for contracts, not just a login.
- **Your health data.** The [European Health Data Space Regulation (EU) 2025/327](https://eur-lex.europa.eu/eli/reg/2025/327/oj/eng) gives patients cross-border access to their own health records, and requires that access, including authorising a relative to act on your behalf, to align with eIDAS and the technical specifications of the EUDI Wallet.

Identity, payments, mobility, contracts, healthcare: one European infrastructure underneath all of them. That only works if the foundation is open, trustworthy and genuinely European.

## Yivi is open to collaboration

Yivi has been running a privacy-friendly identity wallet in the Netherlands for years, and our goal is to become a recognised EUDI Wallet ourselves. We are already building on the same open standards the EUDI ecosystem uses, including OpenID4VP, OpenID4VCI and SD-JWT VC, and since [Yivi 8.3](https://docs.yivi.app/blog/yivi-8-3-mdoc) also the ISO mdoc format, the second credential format the EUDI Wallet uses.

We do not see MyCheck as a competitor to fight. We see it as proof that the direction is right. And we would rather build the European wallet ecosystem together than in yet another set of silos. Yivi is open to collaborating with anyone, bank, insurer, telecom provider, government or start-up, who is willing to:

1. **Take privacy seriously.** Data minimisation and user control are a design principle, not a marketing line. No tracking of where and when users show their credentials.
2. **Not depend on big tech.** No identity infrastructure that runs on, or is locked into, the platforms of non-European tech giants. That goes all the way down to the phone: Yivi ships for de-Googled Android flavours, through channels like [F-Droid](https://f-droid.org/en/packages/org.irmacard.cardemu/), so you do not need a Google account to prove who you are. Anyone who values that is a good partner for us.
3. **Be EU sovereign.** Built, hosted and governed in Europe, under European law.
4. **Be open source.** Code that anyone can inspect, reuse and improve, so that we stop building the same thing 27 times, or 30.

Concretely, we would like to work with banks and insurers on:

- **Sharing (open source) components**, so that the building blocks of a wallet, from credential handling to issuance and verification, are written once and improved together, instead of rebuilt by every party.
- **Shared trust infrastructure**, so that issuers, verifiers and wallets can recognise each other through common trust lists and governance, rather than each coalition running its own island.
- **Future developments with academia**, such as post-quantum cryptography for wallets. The credentials people receive today must stay secure for years, and preparing wallets for the quantum era is research that no single bank or wallet provider should do alone. Yivi itself grew out of academic research, and we want to keep that connection alive.

If that sounds like you, we would like to talk.

## Learn more or get started

- **Understand what Yivi is**: [docs.yivi.app/what-is-yivi](https://docs.yivi.app/what-is-yivi)
- **For developers**: [yivi.app/for_developers](https://yivi.app/for_developers/)
- **Download the Yivi app**: available on iOS and Android
- **Get in touch**: interested in working together? [Contact us](https://yivi.app/contact/)
