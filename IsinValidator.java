// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/isin-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
import java.util.Locale;
import java.util.regex.Pattern;

public class IsinValidator {
    private static final Pattern FORMAT_PATTERN =
            Pattern.compile("^[A-Z]{2}[A-Z0-9]{9}[0-9]$");

    public static boolean isValidIsin(String raw) {
        if (raw == null) return false;
        String isin = raw.trim().toUpperCase(Locale.ROOT);
        if (!FORMAT_PATTERN.matcher(isin).matches()) return false;

        StringBuilder digits = new StringBuilder(22);
        for (int i = 0; i < 11; i++) {
            char ch = isin.charAt(i);
            if (ch >= 'A' && ch <= 'Z') {
                digits.append(ch - 'A' + 10);
            } else {
                digits.append(ch);
            }
        }

        int total = 0;
        for (int idx = 0; idx < digits.length(); idx++) {
            int val = (digits.charAt(digits.length() - 1 - idx) - '0') * (idx % 2 == 0 ? 2 : 1);
            total += (val / 10) + (val % 10);
        }

        int expected = (10 - (total % 10)) % 10;
        return (isin.charAt(11) - '0') == expected;
    }

    public static void main(String[] args) {
        String[] samples = args.length > 0
                ? args
                : new String[]{"US0378331005", "NL0000009165", "UA4000204150", "US0378331000"};

        for (String code : samples) {
            String normalized = code.trim().toUpperCase(Locale.ROOT);
            System.out.printf("%-14s %s%n", normalized, isValidIsin(code) ? "VALID" : "INVALID");
        }
    }
}
