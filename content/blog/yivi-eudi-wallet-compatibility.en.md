---
title: "Yivi takes a major step toward EUDI Wallet compatibility"
date: 2026-06-25
draft: false
author: "Yivi Team"
description: "The new Yivi release in the app store supports the DIIPv5 interop profile. With it, Yivi takes a major step toward compatibility with the EUDI Wallet, and our own issuers can now also be used over OpenID4VP."
featured_image: "/img/blog/eduwallet.png"
featured_image_contain: true
tags: ["Yivi", "EUDI Wallet", "DIIP", "OpenID4VP", "OpenID4VCI", "open standards", "interoperability", "SD-JWT VC", "eIDAS"]
---

The latest Yivi release is live in the app store, and it brings an important new capability with it. From now on, Yivi supports the [DIIPv5 interop profile](https://fidescommunity.github.io/DIIP/). That sounds technical, but it comes down to something simple: Yivi now speaks the same language as the wider world of European digital identity, and with that takes a major step toward compatibility with the EUDI Wallet.

## What is the DIIP interop profile?

The Decentralized Identity Interop Profile, or DIIP for short, is an interoperability profile that pins down a concrete set of standards and mandatory features. Instead of every party having to choose and implement dozens of separate specifications themselves, you can simply say "we use DIIPv5" and know that your systems will line up.

DIIPv5 was approved on 15 January 2026 and selects, among other things:

- **OpenID4VP** for presenting credentials, with support for both same-device and cross-device flows.
- **OpenID4VCI** for issuing credentials, including the pre-authorized code flow and the authorization code flow with PKCE and PAR.
- **SD-JWT VC** as the credential format, the same selectively disclosable format that is central to Europe's wallet direction.
- **ES256** as the signature algorithm, and **did:jwk** and **did:web** for identifying issuers, holders, and verifiers.
- The **IETF Token Status List** for revocation, and validFrom/validUntil for validity.

These are exactly the protocols and formats that Europe is moving toward with eIDAS 2.0 and the EUDI Wallet. By supporting DIIPv5, Yivi aligns with that direction instead of walking its own vendor-specific path.

{{< partners >}}
<figure style="margin: 1.5rem auto 2rem; text-align: center;">
  <img src="/img/blog/eduid.png" alt="Yivi can now be used within SURF's EduWallet project" loading="lazy" style="max-width: 640px; width: 100%; height: auto; border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.12);">
  <figcaption style="font-size: 0.85rem; color: #6b7280; margin-top: 0.6rem;">Yivi can now be used within SURF's EduWallet project.</figcaption>
</figure>
{{< /partners >}}

## What this means for you

The best part of this step is in its practical consequences. Our own issuers, the parties that already issue credentials to Yivi users today, can now also be used with **OpenID4VP**. A verifier built on the open OpenID4VP standard can therefore request credentials that were issued in Yivi, without needing a Yivi-specific integration.

That means the credentials your users already hold in their Yivi wallet become more broadly usable. The same wallet, the same credentials, but now usable within the wider ecosystem forming around the EUDI Wallet. For verifiers and issuers it lowers the barrier to taking part, and it makes Yivi a natural on-ramp to a world where European wallets and standards are the norm.

## Open standards as the foundation

This release fits a deliberate choice Yivi has been making for a while: build on the open standards Europe actually embraces, not on a closed profile tied to a single vendor. OpenID4VP, OpenID4VCI, and SD-JWT VC are the same building blocks used worldwide for the EU Digital Identity Wallet.

By supporting DIIPv5, Yivi chooses interoperability over lock-in. Your users keep their credentials in their own wallet, on their own device, and you do not tie your future to one company's roadmap. Open standards mean systems line up, and that you can move with the European developments instead of standing beside them.

## Get started

- **Update the Yivi app**: the new release with DIIPv5 support is in the app store, available on iOS and Android.
- **Understand what Yivi is**: [docs.yivi.app/what-is-yivi](https://docs.yivi.app/what-is-yivi)
- **For developers**: [yivi.app/for_developers](https://yivi.app/for_developers/)
- **More about DIIPv5**: [fidescommunity.github.io/DIIP](https://fidescommunity.github.io/DIIP/)
- **Get in touch**: questions about implementing Yivi with OpenID4VP? [Contact us](https://yivi.app/contact/)
