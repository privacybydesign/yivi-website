---
layout: international_digital_identity
title: International digital identity

introduction: |
  Yivi has an unprecedented standard for privacy-preserving digital identity that works internationally. Our solution supports dozens of countries and offers users genuine choice in how they share their identity information across borders. With this, anyone with a passport can now create highly private digital credentials in Yivi. These credentials enable secure identity verification, age verification, and numerous other use cases while giving users unprecedented control over their personal data.

  #### Unmatched privacy and interoperability
  What sets Yivi apart is our dual-protocol approach: we offer both IRMA/Idemix credentials for maximum privacy and OpenID4VP/SD-JWT VC credentials for broad interoperability. This means users can choose the technology that best fits their needs—whether prioritizing cryptographic privacy guarantees or compatibility with emerging international standards.
  
  No other digital identity platform currently offers this combination of privacy technologies. Where other providers focus solely on interoperability or lock users into proprietary systems, Yivi delivers both: cryptographically strong privacy protections through selective disclosure and compatibility with evolving European and international identity frameworks.

how_it_works:
  title: How it works
  steps:
    - image: /img/passport/1-add-data.jpg
      title: Add passport data
      description: Start by selecting to add your passport information to your Yivi app.
    - image: /img/passport/2-credential-info.jpg
      title: Credential information
      description: Review what information will be stored in your digital credential.
    - image: /img/passport/3-scan-mrz.jpg
      title: Scan MRZ code
      description: Scan the Machine Readable Zone (MRZ) at the bottom of your passport or manually enter date of birth, date of expiry and document number 
    - image: /img/passport/4-start-nfc.jpg
      title: Start NFC reading
      description: Prepare your device to read the NFC chip in your passport.
    - image: /img/passport/5-read-nfc.jpg
      title: Reading NFC data
      description: Hold your passport against your device to securely read the chip data.
    - image: /img/passport/6-read-nfc.jpg
      title: Processing chip data
      description: The app and our open-source server verify and process the cryptographic data from your passport.
    - image: /img/passport/7-passport-credential.jpg
      title: Passport credential ready
      description: Your digital passport credential is now ready to use for secure identity verification.

coverage:
  title: Supported countries and documents
  introduction: |
    We support all countries that have implemented the standard as specified by the International Civil Aviation Organization (ICAO), in Doc Series 9303 and are present in either the Dutch or German masterlists maintained by the government.

    The following table shows a list of European Member States and international countries that are verified. In theory, the number of supported countries for ID cards is larger, but we maintain a curated list of ID cards that we have confirmed to work.
  table:
    headers:
      country: Country
      documents:
        - name: Passport
        - name: ID Card
        - name: Driver's License

  statuses:
    verified: Verified
    implemented: Implemented

    test: Test
    not_supported: Not Supported


  countries:
    - name: Austria
      flag: 🇦🇹
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Belgium
      flag: 🇧🇪
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Bulgaria
      flag: 🇧🇬
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: China
      flag: 🇨🇳
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: Croatia
      flag: 🇭🇷
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Cyprus
      flag: 🇨🇾
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Czech Republic
      flag: 🇨🇿
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Denmark
      flag: 🇩🇰
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Estonia
      flag: 🇪🇪
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Finland
      flag: 🇫🇮
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: France
      flag: 🇫🇷
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Germany
      flag: 🇩🇪
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Greece
      flag: 🇬🇷
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Hungary
      flag: 🇭🇺
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Iran
      flag: 🇮🇷
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: Ireland
      flag: 🇮🇪
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Italy
      flag: 🇮🇹
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Latvia
      flag: 🇱🇻
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Lithuania
      flag: 🇱🇹
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Luxembourg
      flag: 🇱🇺
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Malta
      flag: 🇲🇹
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Netherlands
      flag: 🇳🇱
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: test
    - name: Poland
      flag: 🇵🇱
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Portugal
      flag: 🇵🇹
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Romania
      flag: 🇷🇴
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Serbia
      flag: 🇷🇸
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: Slovakia
      flag: 🇸🇰
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Slovenia
      flag: 🇸🇮
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Spain
      flag: 🇪🇸
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Sweden
      flag: 🇸🇪
      eu_member: true
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Turkey
      flag: 🇹🇷
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: United Kingdom
      flag: 🇬🇧
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
    - name: United States
      flag: 🇺🇸
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported

additional_info:
  - title: About international digital identity
    content: |
      Yivi supports passports and ID cards from more than 30 countries for identity verification.

      - **Passports**: Fully verified and available for all listed countries. These can be used for both age verification and complete identification.
      - **ID Cards**: Verified and available for all listed EU member states. In theory, the number of supported countries is larger, but we maintain a curated list of ID cards that we have confirmed to work.
      - **Driver's Licenses**: Dutch driver's licenses are currently in the testing phase. We are exploring the possibilities to support driver's licenses from other countries as well.

  - title: Privacy and interoperability
    content: |
      Yivi offers the best of both worlds:

      - **Idemix/IRMA protocols** provide maximum privacy through zero-knowledge proofs. For example, you can prove that you are over 18 years old without sharing your exact date of birth.
      - **OpenID4VP with SD-JWT credentials** ensures maximum interoperability with other digital identity systems and complies with the latest international standards (eIDAS 2.0).

  - title: Contact and questions
    content: |
      For questions about specific countries, document types, or implementation, please contact our team at **support@yivi.app**.

---
