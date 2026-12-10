<?php
// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/isin-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
declare(strict_types=1);

/**
 * Validate an ISIN according to ISO 6166.
 */
function isValidIsin(string $raw): bool
{
    $isin = strtoupper(trim($raw));
    if (preg_match('/^[A-Z]{2}[A-Z0-9]{9}[0-9]$/', $isin) !== 1) {
        return false;
    }

    $digits = '';
    for ($i = 0; $i < 11; $i++) {
        $ch = $isin[$i];
        $digits .= ctype_alpha($ch) ? (string)(ord($ch) - 55) : $ch;
    }

    $total = 0;
    $len = strlen($digits);
    for ($idx = 0; $idx < $len; $idx++) {
        $val = (int)$digits[$len - 1 - $idx] * ($idx % 2 === 0 ? 2 : 1);
        $total += intdiv($val, 10) + ($val % 10);
    }

    $expected = (10 - ($total % 10)) % 10;
    return (int)$isin[11] === $expected;
}

$samples = array_slice($argv, 1);
if (empty($samples)) {
    $samples = ['US0378331005', 'NL0000009165', 'UA4000204150', 'US0378331000'];
}

foreach ($samples as $code) {
    $normalized = strtoupper(trim($code));
    $status = isValidIsin($code) ? 'VALID' : 'INVALID';
    echo sprintf("%-14s %s\n", $normalized, $status);
}
