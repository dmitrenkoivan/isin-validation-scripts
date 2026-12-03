# ISIN Validation Scripts (Multi-Language Collection)

Short, self-contained, single-file **ISO 6166 ISIN** validators in 8 languages/formats. Each file implements the same strict ASCII format check and Luhn mod-10 check-digit algorithm.

| Language / Format | File | How to Run |
|---|---|---|
| Python | `isin_validator.py` | `python3 isin_validator.py US0378331005` |
| JavaScript (Node.js) | `isin_validator.js` | `node isin_validator.js US0378331005` |
| HTML (Browser) | `isin_validator.html` | Open directly in any web browser |
| PHP | `isin_validator.php` | `php isin_validator.php US0378331005` |
| C# | `IsinValidator.cs` | `dotnet script` / `csc` or paste into a console project |
| C++ | `isin_validator.cpp` | `g++ -std=c++17 isin_validator.cpp -o isin_validator && ./isin_validator US0378331005` |
| Java | `IsinValidator.java` | `java IsinValidator.java US0378331005` (JDK 11+) |
| VBA (Excel) | `IsinValidator.bas` | Import into Excel VBA (`Alt+F11`) and use `=IsValidISIN(A1)` |
