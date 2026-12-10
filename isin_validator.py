#!/usr/bin/env python3
# Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/isin-validation-scripts)
# SPDX-License-Identifier: Apache-2.0
"""Single-file ISO 6166 ISIN validator."""

import re
import sys


def is_valid_isin(raw: str) -> bool:
    """Return True if raw is a valid ISO 6166 ISIN."""
    isin = raw.strip().upper()
    if not re.fullmatch(r"[A-Z]{2}[A-Z0-9]{9}[0-9]", isin, re.ASCII):
        return False

    digits = "".join(str(ord(ch) - 55) if ch.isalpha() else ch for ch in isin[:11])
    total = 0
    for idx, ch in enumerate(reversed(digits)):
        val = int(ch) * (2 if idx % 2 == 0 else 1)
        total += val // 10 + val % 10

    expected = (10 - (total % 10)) % 10
    return int(isin[11]) == expected


if __name__ == "__main__":
    samples = sys.argv[1:] or ["US0378331005", "NL0000009165", "UA4000204150", "US0378331000"]
    for code in samples:
        print(f"{code.strip().upper():<14} {'VALID' if is_valid_isin(code) else 'INVALID'}")
