# ISIN Validation Scripts (Multi-Language Collection)

Short, self-contained, single-file **ISO 6166 ISIN** validators in 9 languages/formats. Each file implements the same strict ASCII format check and Luhn mod-10 check-digit algorithm.

| Language / Format | File | How to Run |
|---|---|---|
| Python | `isin_validator.py` | `python3 isin_validator.py US0378331005` |
| JavaScript (Node.js) | `isin_validator.js` | `node isin_validator.js US0378331005` |
| HTML (Browser) | `isin_validator.html` | Open directly in any web browser |
| PHP | `isin_validator.php` | `php isin_validator.php US0378331005` |
| C# | `IsinValidator.cs` | `dotnet script` / `csc` or paste into a console project |
| C++ | `isin_validator.cpp` | `g++ -std=c++17 isin_validator.cpp -o isin_validator && ./isin_validator US0378331005` |
| Java | `IsinValidator.java` | `java IsinValidator.java US0378331005` (JDK 11+) |
| Go | `isin_validator.go` | `go run isin_validator.go US0378331005` |
| VBA (Excel) | `IsinValidator.bas` | Import into Excel VBA (`Alt+F11`) and use `=IsValidISIN(A1)` |

## Related Projects

- [isin-enricher](https://github.com/dmitrenkoivan/isin-enricher) — Live ISIN enrichment via OpenFIGI & GLEIF APIs (no local database)
- [isin-validator](https://github.com/dmitrenkoivan/isin-validator) — Full Python package, CLI & unit tests for ISO 6166 ISIN validation
- [iban-validator](https://github.com/dmitrenkoivan/iban-validator) — Full Python package, CLI & unit tests for ISO 13616 IBAN validation (91 countries)
- [iban-validation-scripts](https://github.com/dmitrenkoivan/iban-validation-scripts) — Minimal IBAN validators in 9 languages
- [iban-bank-lookup](https://github.com/dmitrenkoivan/iban-bank-lookup) — Live IBAN bank/BIC/EDRPOU lookup via OpenIBAN & NBU (`bank.gov.ua`)
- [ua-bank-lookup](https://github.com/dmitrenkoivan/ua-bank-lookup) — Live Ukrainian bank lookup via NBU (`bank.gov.ua`)
- [nbu-fx-rates](https://github.com/dmitrenkoivan/nbu-fx-rates) — Live NBU (`bank.gov.ua`) official exchange rates importer (EN/UA)

## License & Legal Notice

Released under the [Apache-2.0 License](./LICENSE) (see [NOTICE](./NOTICE) for required attribution to Ivan Dmytrenko and this repository). Implements the public ISO 6166 check-digit algorithm without redistributing any proprietary ANNA or ISO databases. Provided as-is for engineering and reference use.
