#!/usr/bin/env node
// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/isin-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
"use strict";

/**
 * Validate an ISIN according to ISO 6166.
 * @param {string} raw
 * @returns {boolean}
 */
function isValidIsin(raw) {
  if (typeof raw !== "string") return false;
  const isin = raw.trim().toUpperCase();
  if (!/^[A-Z]{2}[A-Z0-9]{9}[0-9]$/.test(isin)) return false;

  let digits = "";
  for (let i = 0; i < 11; i++) {
    const code = isin.charCodeAt(i);
    digits += code >= 65 && code <= 90 ? String(code - 55) : isin[i];
  }

  let total = 0;
  for (let idx = 0; idx < digits.length; idx++) {
    const ch = digits[digits.length - 1 - idx];
    const val = Number(ch) * (idx % 2 === 0 ? 2 : 1);
    total += Math.floor(val / 10) + (val % 10);
  }

  const expected = (10 - (total % 10)) % 10;
  return Number(isin[11]) === expected;
}

const args = process.argv.slice(2);
const samples = args.length > 0 ? args : ["US0378331005", "NL0000009165", "UA4000204150", "US0378331000"];
for (const code of samples) {
  console.log(`${code.trim().toUpperCase().padEnd(14)} ${isValidIsin(code) ? "VALID" : "INVALID"}`);
}
