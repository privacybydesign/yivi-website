---
layout: international_digital_identity
title: International digital identity

introduction: |
  Yivi has an unprecedented standard for privacy-preserving digital identity that works internationally. Our solution supports dozens of countries and offers users genuine choice in how they share their identity information across borders. With this, anyone with a passport can now create highly private digital credentials in Yivi. These credentials enable secure identity verification, age verification, and numerous other use cases while giving users unprecedented control over their personal data.

  #### Unmatched privacy and interoperability
  What sets Yivi apart is our dual-protocol approach: we offer both IRMA/Idemix credentials for maximum privacy and OpenID4VP/SD-JWT VC credentials for broad interoperability. This means users can choose the technology that best fits their needs, whether prioritizing cryptographic privacy guarantees or compatibility with emerging international standards.
  
  No other digital identity platform currently offers this combination of privacy technologies. Where other providers focus solely on interoperability or lock users into proprietary systems, Yivi delivers both: cryptographically strong privacy protections through selective disclosure and compatibility with evolving European and international identity frameworks.

how_it_works:
  title: How it works
  steps:
    - image: /img/id/01_add_data_id.png
      title: Add data
      description: Add your ID card data to Yivi. Choose which credentials you want to retrieve.
    - image: /img/id/02_id_mrz.png
      title: Scan MRZ code
      description: Scan the Machine Readable Zone at the bottom of your ID card to identify the document.
    - image: /img/id/03_id_start_scan.png
      title: Read NFC chip
      description: Hold the back of your phone against your ID card to read the secured NFC chip.
    - image: /img/id/04_id_scanning.png
      title: Scanning
      description: The app reads cryptographically secured data directly from the chip in your document.
    - image: /img/id/05_id_face_verification.png
      title: Face verification
      description: Verify that you are the rightful owner of the document with a quick face scan.
    - image: /img/id/06_id_add_credential.png
      title: Add credential
      description: Confirm adding your ID card credential to Yivi. Ready to use.

coverage:
  title: Users from the following countries have already gone before you
  introduction: |
    Every country that follows the standard as specified by the International Civil Aviation Organization (ICAO), in Doc Series 9303, works for both passports and ID cards, provided it is present in either the Dutch or German masterlists maintained by the government.

    We have seen usage from the following countries:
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
    - name: Australia
      flag: 🇦🇺
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
        - status: not_supported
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
    - name: Chile
      flag: 🇨🇱
      eu_member: false
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: China
      flag: 🇨🇳
      eu_member: false
      documents:
        - status: verified
        - status: verified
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
        - status: verified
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
    - name: Japan
      flag: 🇯🇵
      eu_member: false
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
    - name: Morocco
      flag: 🇲🇦
      eu_member: false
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
        - status: verified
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
    - name: South Korea
      flag: 🇰🇷
      eu_member: false
      documents:
        - status: verified
        - status: not_supported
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
    - name: Thailand
      flag: 🇹🇭
      eu_member: false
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
    - name: Uganda
      flag: 🇺🇬
      eu_member: false
      documents:
        - status: verified
        - status: verified
        - status: not_supported
    - name: Ukraine
      flag: 🇺🇦
      eu_member: false
      documents:
        - status: verified
        - status: verified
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
      Yivi supports three document types for identity verification: passports, ID cards, and driver's licenses. Users from dozens of countries have already gone before you.

      - **Passports and ID Cards**: Every country that follows the ICAO specification (Doc Series 9303) works. These can be used for both age verification and complete identification.
      - **Driver's Licenses**: Dutch driver's licenses are fully supported. We are exploring the possibilities to support driver's licenses from other countries as well.

  - title: Privacy and interoperability
    content: |
      Yivi offers the best of both worlds:

      - **Idemix/IRMA protocols** provide maximum privacy through zero-knowledge proofs. For example, you can prove that you are over 18 years old without sharing your exact date of birth.
      - **OpenID4VP with SD-JWT credentials** ensures maximum interoperability with other digital identity systems and complies with the latest international standards (eIDAS 2.0).

  - title: Contact and questions
    content: |
      For questions about specific countries, document types, or implementation, please contact our team at **support@yivi.app**.

---
