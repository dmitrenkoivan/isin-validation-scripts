// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/isin-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
using System;
using System.Text;
using System.Text.RegularExpressions;

public static class IsinValidator
{
    private static readonly Regex FormatRegex =
        new Regex("^[A-Z]{2}[A-Z0-9]{9}[0-9]$", RegexOptions.Compiled);

    public static bool IsValidIsin(string raw)
    {
        if (string.IsNullOrWhiteSpace(raw)) return false;

        string isin = raw.Trim().ToUpperInvariant();
        if (!FormatRegex.IsMatch(isin)) return false;

        var digits = new StringBuilder(22);
        for (int i = 0; i < 11; i++)
        {
            char ch = isin[i];
            if (ch >= 'A' && ch <= 'Z')
                digits.Append((ch - 'A' + 10).ToString());
            else
                digits.Append(ch);
        }

        int total = 0;
        string stream = digits.ToString();
        for (int idx = 0; idx < stream.Length; idx++)
        {
            int val = (stream[stream.Length - 1 - idx] - '0') * (idx % 2 == 0 ? 2 : 1);
            total += (val / 10) + (val % 10);
        }

        int expected = (10 - (total % 10)) % 10;
        return (isin[11] - '0') == expected;
    }

    public static void Main(string[] args)
    {
        string[] samples = args.Length > 0
            ? args
            : new[] { "US0378331005", "NL0000009165", "UA4000204150", "US0378331000" };

        foreach (string code in samples)
        {
            string normalized = code.Trim().ToUpperInvariant();
            Console.WriteLine($"{normalized,-14} {(IsValidIsin(code) ? "VALID" : "INVALID")}");
        }
    }
}
