---
layout: yivi_vs_idin
title: Yivi vs iDIN vs Digidentity
text: Yivi, iDIN and Digidentity are all digital identity solutions, but they differ on fundamental points. Since 2025, iDIN has been acquired by the Belgian company Itsme, meaning the Dutch banking sector has transferred control over digital identity to a foreign party. Digidentity is also owned by foreign investors. Below you'll find an overview of the main differences, key considerations, and developments that are relevant for organizations that value digital autonomy and reliable identity data.
sections:
  - section:
      title: Comparison
      content: |
        | Feature                 | Yivi                                              | iDIN/Itsme                                                     | Digidentity                              |
        |-------------------------|---------------------------------------------------|----------------------------------------------------------------|------------------------------------------|
        | **Ownership**           | Dutch (foundation + family business)              | Belgian (Itsme)                                                | Foreign investors                        |
        | **Can be sold**         | No, contractually protected                       | Yes, already happened                                          | Yes                                      |
        | Privacy                 | High, user decides which attributes to share      | Limited, bank shares fixed set of attributes                   | Limited                                  |
        | **Open Source**         | Yes (Apache 2.0 / GPL 3)                          | No                                                             | No                                       |
        | **Hosting**             | Netherlands/EU (Scaleway, TransIP Amsterdam)      | Unknown/BigTech (many banks on Microsoft Azure)                | Unknown                                  |
        | Address Data            | Reliable, directly from BRP                       | Unreliable, banks often have outdated address data             | Varies                                   |
        | Cost                    | Depends on usage, always lower than iDIN          | High, depends on provider                                      | High                                     |
        | Availability            | 17 million DigiD users                            | Limited: Knab, Triodos, Revolut not supported                  | Limited                                  |
        | Dropout Rate            | Low                                               | High: **up to 30%** excluded                                   | Varies                                   |
        | Technology              | Modern: OpenID Connect, SAML, OpenID4VP, IRMA     | Outdated iDEAL infrastructure                                  | Varies                                   |
        | Cookies Required        | No                                                | Yes                                                            | Yes                                      |
        | Identity Level          | DigiD (High, Substantial, Medium)                 | Depends on the bank                                            | Varies                                   |
        | International           | Yes, 30+ countries                                | No, Dutch bank customers only                                  | Limited                                  |
        | Future-Proof            | Yes, eIDAS 2.0 ready                              | Uncertain                                                      | Uncertain                                |

  - section:
      title: Governance Comparison
      content: |
        The governance structure of an identity solution is crucial for long-term trust:

        | Aspect                     | Yivi                                                        | iDIN/Itsme                    | Digidentity                    |
        |----------------------------|-------------------------------------------------------------|-------------------------------|--------------------------------|
        | **Trademark rights**       | Privacy by Design Foundation (NL non-profit)                | Itsme (Belgian company)       | Foreign investors              |
        | **Operational management** | Caesar Groep (NL family business)                           | Itsme                         | Digidentity                    |
        | **Stock market listing**   | No                                                          | No                            | No                             |
        | **Foreign shareholders**   | No, contractually excluded                                  | Yes (Belgian)                 | Yes                            |
        | **Sale protection**        | Yes, foundation must consent                                | No                            | No                             |
        | **Fall-back clause**       | Yes, returns to foundation if discontinued                  | No                            | No                             |
        | **Hosting location**       | Amsterdam (Scaleway, TransIP)                               | Unknown                       | Unknown                        |
        | **Source code**            | Publicly available (GitHub)                                 | Closed                        | Closed                         |

  - section:
      title: Usable Side by Side
      content: |
        Yivi and iDIN can complement each other. Both can be used for **identification**, **authentication**, **signing**, and more. However, Yivi allows organizations or sectors to load their own data into the Yivi app, eliminating dependence on banks or third parties. This makes Yivi a flexible and future-proof solution for digital identity.

        Organizations can deploy both solutions side by side, depending on the specific needs and context of their users.

        ![alt text](/img/yivi-idin.png)
        This way, you can also gain experience with Yivi without having to immediately replace all iDIN functionality. This enables a gradual transition to a future-proof digital identity solution.
  - section:
      title: Key Considerations
      content: |
        - **Digital autonomy**: Since 2024, iDIN has been acquired by the Belgian company Itsme. Digidentity is owned by foreign investors. This means control over Dutch digital identity has ended up in foreign hands. Yivi, on the other hand, is managed by a Dutch foundation and a Dutch family business, and is fully open source. It is contractually stipulated that Yivi cannot be sold without the foundation's consent.

        - **Decentralized hosting without BigTech**: With Yivi, the client decides where the infrastructure runs. What Yivi hosts itself runs on European data centers: Scaleway and TransIP in Amsterdam and Alblasserdam. iDIN and Itsme, on the other hand, rely on BigTech infrastructure such as Microsoft Azure, meaning sensitive identity data ends up with American tech giants.

        - **Unreliable address data in iDIN/Itsme**: Since banking is now largely digital, fewer people report address changes to their bank. As a result, address data in iDIN/Itsme is often outdated and unreliable. With Yivi, address data comes directly from the Basisregistratie Personen (BRP), the official civil registry that is always up to date.

        - **Privacy and selective data sharing**: Yivi allows users to share only the personal data needed for a specific transaction. iDIN always shares a fixed set of data (such as name, date of birth), regardless of context.

        - **International reach**: Yivi supports passports and ID cards from over 30 countries, making it suitable for international users as well. iDIN is limited to Dutch bank customers and offers no international coverage whatsoever.

        - **Limited coverage**: iDIN only works with a select group of banks. Customers of **Knab**, **Triodos**, **Revolut**, and other non-affiliated banks cannot use iDIN. This leads to a high dropout rate of **up to 30%**.

        - **Technical barriers**: iDIN requires a working cookie infrastructure for session management. Users with strict browser settings, ad blockers, or privacy plugins may experience errors or be unable to use the service at all.

        - **Regulation is changing the landscape**: With the arrival of **eIDAS 2.0** and the Dutch **Digital Government Act (WDO)**, banks are required to allow **ID-Wallets** on their platforms. These legal developments put pressure on the current iDIN model and make iDIN's long-term future uncertain.
  - section:
      title: Conclusion
      content: |
        For organizations that value digital autonomy, reliable data, and privacy, Yivi offers a powerful alternative. iDIN is now owned by Belgian Itsme, and Digidentity has foreign investors. Both have technical limitations and offer no guarantees against further sale or foreign influence.

        Only Yivi offers:
        - **Contractual protection** against sale to foreign parties
        - **Full transparency** through open source code
        - **Hosting in the Netherlands** at Scaleway and TransIP
        - **Reliable address data** directly from the BRP
        - **Future-proofing** through alignment with eIDAS 2.0

        This makes Yivi a sustainable foundation for digital identity in the years to come.
  - section:
      title: Contact
      content: |
        Would you like to know more about how Yivi can help your organization implement digital identity? Contact us for a non-binding conversation. We're happy to help you make the right choice for your digital identity needs.

        [Contact us](/en/contact) or view our [documentation](https://docs.yivi.app) for more information about Yivi.
---
