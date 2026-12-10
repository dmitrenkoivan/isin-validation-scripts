// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/isin-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
#include <algorithm>
#include <cctype>
#include <iomanip>
#include <iostream>
#include <string>
#include <vector>

bool is_valid_isin(const std::string& raw) {
    size_t start = raw.find_first_not_of(" \t\r\n");
    if (start == std::string::npos) return false;
    size_t end = raw.find_last_not_of(" \t\r\n");

    std::string isin = raw.substr(start, end - start + 1);
    if (isin.size() != 12) return false;

    for (char& ch : isin) {
        ch = static_cast<char>(std::toupper(static_cast<unsigned char>(ch)));
    }

    for (int i = 0; i < 2; ++i) {
        if (isin[i] < 'A' || isin[i] > 'Z') return false;
    }
    for (int i = 2; i < 11; ++i) {
        bool is_upper = (isin[i] >= 'A' && isin[i] <= 'Z');
        bool is_digit = (isin[i] >= '0' && isin[i] <= '9');
        if (!is_upper && !is_digit) return false;
    }
    if (isin[11] < '0' || isin[11] > '9') return false;

    std::string digits;
    digits.reserve(22);
    for (int i = 0; i < 11; ++i) {
        if (isin[i] >= 'A' && isin[i] <= 'Z') {
            digits += std::to_string(isin[i] - 'A' + 10);
        } else {
            digits += isin[i];
        }
    }

    int total = 0;
    for (size_t idx = 0; idx < digits.size(); ++idx) {
        int val = (digits[digits.size() - 1 - idx] - '0') * (idx % 2 == 0 ? 2 : 1);
        total += (val / 10) + (val % 10);
    }

    int expected = (10 - (total % 10)) % 10;
    return (isin[11] - '0') == expected;
}

int main(int argc, char* argv[]) {
    std::vector<std::string> samples;
    if (argc > 1) {
        for (int i = 1; i < argc; ++i) samples.emplace_back(argv[i]);
    } else {
        samples = {"US0378331005", "NL0000009165", "UA4000204150", "US0378331000"};
    }

    for (const auto& code : samples) {
        std::string norm = code;
        std::transform(norm.begin(), norm.end(), norm.begin(),
                       [](unsigned char c) { return static_cast<char>(std::toupper(c)); });
        std::cout << std::left << std::setw(15) << norm
                  << (is_valid_isin(code) ? "VALID" : "INVALID") << '\n';
    }
    return 0;
}
