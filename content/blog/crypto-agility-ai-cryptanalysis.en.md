---
title: "AI has started doing cryptanalysis. An identity wallet has to be able to change its cryptography."
date: 2026-12-01
draft: false
author: "Yivi Team"
description: "This year AI models found new attacks on a post-quantum signature candidate and on reduced-round AES, and this week a theoretical quantum algorithm against the mathematics behind ML-KEM and ML-DSA. Nothing in use is broken. But the assumption that an algorithm, once chosen, stays safe for decades is weaker than it was. We explain why that makes crypto agility a requirement for identity wallets, and how Yivi implements it."
tags: ["crypto agility", "cryptography", "AI", "cryptanalysis", "post-quantum", "EUDI Wallet", "Idemix", "SD-JWT VC", "mdoc", "OpenID4VP", "OpenID4VCI", "eIDAS 2.0", "Yivi"]
---

On Monday it became known that an unreleased Claude model helped Anthropic's researchers find a theoretical quantum algorithm against the mathematical problems underneath ML-KEM and ML-DSA, the two post-quantum standards that the rest of the world is migrating to. According to [CNBC](https://www.cnbc.com/2026/12/01/anthropic-ai-math-security-shortcut.html), the method is too costly to threaten the standards at their current settings, and the outside cryptographers who reviewed it recommend moving ahead with them.

So nothing is broken, and nobody has to do anything this week. We still think this is news that anyone who builds or buys digital identity should read carefully. It is the second result of this kind in five months, and both concern mathematics, not programming errors. In this blog we explain what happened, what it does and does not mean, why it matters more for an identity wallet than for most systems, and how Yivi is built to deal with it.

## What happened in 2026

| When | What | Practical effect |
|---|---|---|
| January to April | The AI system of security company AISLE is credited with 20 of the 23 vulnerabilities fixed in three OpenSSL releases, according to [AISLE's own count](https://piszczek.pl/blog/ai-cryptanalysis-timeline). | Real, patched bugs in the most widely used crypto library. Implementation errors, not broken mathematics. |
| 28 July | Anthropic [reports](https://www.anthropic.com/research/discovering-cryptographic-weaknesses) that Claude Mythos Preview found a new attack on HAWK, a lattice-based candidate in NIST's process for additional post-quantum signatures. The expected cost of recovering a HAWK-256 key drops from 2^64 to 2^38: the effective key size is halved. | HAWK was a candidate and not deployed anywhere. For the larger parameter sets the attack remains impractical. According to [Security Boulevard](https://securityboulevard.com/2026/11/we-have-been-waiting-for-quantum-ai-isnt-waiting/), the designers withdrew the scheme a day later. |
| 28 July | In the same publication: an attack on AES-128 reduced to seven rounds that is 200 to 800 times faster than the best known one. | None. Real AES-128 has ten rounds, and Anthropic itself calls the attack far too expensive to carry out. |
| 30 November | An unreleased Claude model helps find a theoretical quantum algorithm against the structured lattices behind ML-KEM and ML-DSA, reported by [CNBC](https://www.cnbc.com/2026/12/01/anthropic-ai-math-security-shortcut.html). | None at current parameters, according to the reviewers. It also needs a quantum computer that does not exist. |

Anthropic wrote about the July results that neither has "a practical impact on today's computer systems". The [Cloud Security Alliance](https://labs.cloudsecurityalliance.org/research/csa-research-note-ai-cryptanalysis-assumption-horizon-202610/) notes that the figures are Anthropic's own and have not been independently reproduced. An independent [timeline](https://piszczek.pl/blog/ai-cryptanalysis-timeline) of all claims up to 29 November concludes that no AI system has published a practical break of a deployed cryptographic primitive.

## What it does not mean

AES is not broken. ML-KEM and ML-DSA are not broken. The elliptic curve signatures on your passport data in an EUDI wallet are not broken. Anyone who uses this week's news to sell you a product that solves an urgent problem is exaggerating.

## What it does mean

Three things changed, and they are about planning, not about panic.

**Cryptanalysis is no longer limited by the number of cryptanalysts.** Confidence in an algorithm comes from years in which the few hundred people in the world who can attack it tried and failed. Anthropic puts the HAWK result at about 60 hours of work and roughly $100,000 in compute, with one researcher steering. If that holds up, the amount of scrutiny an algorithm gets per year is no longer a constant.

**The youngest schemes are the most exposed.** RSA, elliptic curves and AES have had decades of attention. The post-quantum schemes have had far less, and the privacy-preserving schemes that wallets want for unlinkable disclosure, such as post-quantum zero-knowledge proofs, even less. Those are exactly the building blocks the identity world plans to move to.

**The migration to post-quantum is not the last migration.** Most roadmaps treat it as one move: from elliptic curves to lattices, and then we are done. HAWK shows that a destination can disappear while you are travelling towards it. As Alan Shimel [put it](https://securityboulevard.com/2026/11/we-have-been-waiting-for-quantum-ai-isnt-waiting/): "Build the ability to make another change after this one."

{{< callout label="The question to ask" quote="If an algorithm you depend on fails tomorrow, how long would it take you to replace it?" >}}
Alan Shimel in Security Boulevard, November 2026.
{{< /callout >}}

That ability has a name. [NIST](https://csrc.nist.gov/pubs/cswp/39/upd1/considerations-for-achieving-crypto-agility/final) defines crypto agility as the capabilities needed to replace and adapt cryptographic algorithms in protocols, applications, software, hardware, firmware and infrastructures while preserving security and ongoing operations. The Cloud Security Alliance draws the same conclusion from the AI results: "favor designs that can be replaced without re-engineering, and avoid dependence on any single algorithm family."

## Why this weighs heavier for an identity wallet

A web server that needs a new algorithm gets a software update and a new certificate. A wallet ecosystem is harder to move, for four reasons.

- **Credentials live long.** An issuer signs a credential today and it is valid for years. The issuer's key, and the certificates and trust lists above it, live longer still. If the signature algorithm fails, everything already issued is in doubt at the same time.
- **Everyone has to move together.** Issuers, verifiers, wallet providers, trust list operators and the secure hardware in millions of phones all have to support the replacement before a single credential can use it.
- **The standards pin one algorithm.** The [high assurance profile](https://openid.net/specs/openid4vc-high-assurance-interoperability-profile-1_0-final.html) for EUDI wallets requires ES256, ECDSA on the P-256 curve, across issuers, wallets and verifiers. That is a good choice today. It is also one algorithm for an entire continent.
- **Certification slows down change.** A certified wallet cannot swap a cryptographic mechanism in an afternoon. Change management is part of the [certification scheme](/blog/dutch-eudi-wallet-certification-system/).

We described the same problem from the quantum angle in [The post-quantum gap in the EUDI wallet ecosystem](https://docs.yivi.app/blog/post-quantum-gap-eudi-wallet). The AI results add something to it: the replacement algorithms themselves are now under faster scrutiny, so a wallet must be able to change more than once.

## How Yivi implements crypto agility

Yivi started as IRMA, a wallet built around one credential scheme (Idemix) and one protocol. Over the past two years we have rebuilt it into what our documentation calls a [crypto agile wallet](https://docs.yivi.app/what-is-yivi#crypto-agile-and-open-standards): multiple cryptographic schemes, credential formats and protocols side by side. In practice that consists of four parts.

### 1. Several credential formats in one wallet

| Format | Cryptography | In Yivi |
|---|---|---|
| Idemix | Zero-knowledge proofs on Camenisch-Lysyanskaya signatures, based on the strong RSA assumption | Since the start |
| SD-JWT VC | Salted hashes with an ECDSA (ES256) issuer signature | Since app version 7.10 |
| ISO mdoc | Salted hashes with an ECDSA issuer signature in COSE | Since app version 8.3 |
| W3C VCDM, secured with SD-JWT | As SD-JWT VC | Since app version 8.4 |
| Post-quantum formats | To be determined by the standards | Foreseen in the architecture |

These formats do not rest on the same mathematics. Idemix depends on the hardness of an RSA-type problem, the EUDI formats on elliptic curves. A new classical attack on one family does not automatically affect the other. An issuer that issues the same attributes in two formats, which Yivi supports in a single issuance session, has a fallback that is already in its users' wallets.

### 2. Several protocols

Yivi speaks its own IRMA protocol and the open standards OpenID4VCI for issuance and OpenID4VP for disclosure. Both OpenID protocols are designed as carriers: the credential format and the signature algorithm are negotiated through metadata, not fixed in the protocol. A new format can travel over the same rails.

### 3. A core that does not know which format it is handling

This is the part that makes the rest possible, and it was the most work. Since [Yivi 8.0](https://docs.yivi.app/blog/2026-yivi-8-0-crypto-agility) the app no longer assumes an IRMA-shaped credential. Attributes are addressed by their path inside a credential, every session produces the same kind of snapshot regardless of protocol, and the format-specific logic sits in one layer of our Go library, irmago. Adding a credential format is a change in that layer. The screens the user sees, the credential cards, the disclosure prompts and the activity log do not change.

That is what we mean by agility as an architectural property. mdoc support and W3C VCDM support arrived after 8.0 as additions, not as rewrites. A post-quantum format will arrive the same way.

### 4. Several trust schemes

Changing an algorithm also means changing keys, certificates and trust lists. Yivi is moving from one trust scheme to several side by side, currently in private beta. That lets a new scheme with new cryptography be introduced next to an existing one, and lets the old one be phased out without a hard cutover.

### What this gives you when an algorithm falls

Suppose a serious weakness is found in one signature algorithm. In an ecosystem built on one format, every issuer, verifier and wallet has to be replaced before anything works again. In Yivi the path is shorter:

1. Issuers reissue in a format that is not affected, over a protocol the wallet already speaks.
2. Users receive the new credentials in the app they already have, with at most an app update.
3. Verifiers request the other format, through the same OpenID4VP or IRMA integration.
4. The affected format is switched off in the trust scheme.

It is still work, and it has to be coordinated. But it is reissuing and reconfiguring on rails that already exist, not re-engineering the ecosystem.

## What crypto agility does not solve

We want to be precise about the limits.

- **Yivi is not post-quantum today.** Both RSA-based Idemix and ES256 fall to a large quantum computer. Having two classical families helps against a classical or AI-found attack on one of them. It does not help against Shor's algorithm.
- **A wallet cannot be more agile than its standards.** Hybrid signatures, in which an attacker must break a classical and a post-quantum algorithm at once, are what the European [agreed cryptographic mechanisms](https://certification.enisa.europa.eu/document/download/a845662b-aee0-484e-9191-890c4cfa7aaa_en?filename=ECCG%20Agreed%20Cryptographic%20Mechanisms%20version%202.pdf) recommend. SD-JWT VC, mdoc and the OpenID4VC profiles do not define them yet. After HAWK and this week's news, the argument for hybrids is stronger: they protect against a flaw in the new algorithm as much as against a quantum computer.
- **Hardware is the slowest part.** Holder keys live in secure hardware that today supports a small set of algorithms. Yivi is building its own WSCA on SECDSA, in which part of the key operation happens in a hardware security module at the provider. That does not remove the dependency on the phone, but it puts part of it in a place we can update ourselves.
- **Privacy has no post-quantum replacement yet.** There is no standardised, deployable post-quantum scheme that gives the unlinkability of Idemix. This is the least studied area of all, and so the one where AI-assisted cryptanalysis is most likely to surprise.
- **Agility has a price.** More formats means more code to test and certify, and more choices to keep away from the user. Negotiation must not allow an attacker to force a downgrade to the weakest option. We wrote earlier about the [UX challenges of a crypto agile wallet](https://docs.yivi.app/blog/2025-ux-crypto-agile-wallet).

## What to do now

**If you issue or verify credentials:**

- Make an inventory of where your organisation depends on one algorithm or one credential format, and name an owner who follows cryptanalysis news.
- Do not build your integration around one format. Use a protocol and a wallet that can carry several.
- Ask your suppliers the question above: how long does it take to replace an algorithm, and has that ever been tested?
- Do not delay your post-quantum plans because of this week's news. The reviewers recommend moving ahead with ML-KEM and ML-DSA. Plan for hybrids where your standards allow them.

**If you write standards or profiles:** leave room for more than one algorithm, define hybrid signatures for credentials, and describe how an algorithm is retired. A profile that pins a single algorithm is a profile that has to be reopened under time pressure.

For a long time the question was when a quantum computer would arrive, and there was one date to plan for. Now there is a second source of surprises, without a date. The answer to both is the same: build systems in which cryptography is a replaceable part.

If you want to know what that means for your issuer or verifier integration, [get in touch](https://yivi.app/contact/).

---

## Learn more

- **Yivi as a crypto agile wallet:** [docs.yivi.app/what-is-yivi](https://docs.yivi.app/what-is-yivi#crypto-agile-and-open-standards)
- **The architecture behind it:** [Yivi 8.0: a foundation built for crypto agility](https://docs.yivi.app/blog/2026-yivi-8-0-crypto-agility)
- **The quantum side of the same problem:** [The post-quantum gap in the EUDI wallet ecosystem](https://docs.yivi.app/blog/post-quantum-gap-eudi-wallet)
- **This week's news:** [CNBC on the lattice result](https://www.cnbc.com/2026/12/01/anthropic-ai-math-security-shortcut.html)
- **The July results:** [Discovering cryptographic weaknesses with Claude (Anthropic)](https://www.anthropic.com/research/discovering-cryptographic-weaknesses)
- **Analysis:** [AI Cryptanalysis and the Cryptographic Assumption Horizon (Cloud Security Alliance)](https://labs.cloudsecurityalliance.org/research/csa-research-note-ai-cryptanalysis-assumption-horizon-202610/), [AI cryptanalysis timeline 2019 to 2026](https://piszczek.pl/blog/ai-cryptanalysis-timeline), [We have been waiting for quantum. AI isn't waiting (Security Boulevard)](https://securityboulevard.com/2026/11/we-have-been-waiting-for-quantum-ai-isnt-waiting/)
- **The definition of crypto agility:** [NIST CSWP 39, Considerations for Achieving Crypto Agility](https://csrc.nist.gov/pubs/cswp/39/upd1/considerations-for-achieving-crypto-agility/final)
- **European guidance on algorithms and hybrids:** [ECCG Agreed Cryptographic Mechanisms v2.0](https://certification.enisa.europa.eu/document/download/a845662b-aee0-484e-9191-890c4cfa7aaa_en?filename=ECCG%20Agreed%20Cryptographic%20Mechanisms%20version%202.pdf)
- **Get in touch:** [yivi.app/contact](https://yivi.app/contact/)
