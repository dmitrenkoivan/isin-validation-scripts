// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/isin-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
package main

import (
	"fmt"
	"os"
	"strconv"
	"strings"
)

func isValidIsin(raw string) bool {
	isin := strings.ToUpper(strings.TrimSpace(raw))
	if len(isin) != 12 {
		return false
	}
	for i := 0; i < 2; i++ {
		if isin[i] < 'A' || isin[i] > 'Z' {
			return false
		}
	}
	for i := 2; i < 11; i++ {
		isUpper := isin[i] >= 'A' && isin[i] <= 'Z'
		isDigit := isin[i] >= '0' && isin[i] <= '9'
		if !isUpper && !isDigit {
			return false
		}
	}
	if isin[11] < '0' || isin[11] > '9' {
		return false
	}

	var digits strings.Builder
	digits.Grow(22)
	for i := 0; i < 11; i++ {
		if isin[i] >= 'A' && isin[i] <= 'Z' {
			digits.WriteString(strconv.Itoa(int(isin[i]-'A') + 10))
		} else {
			digits.WriteByte(isin[i])
		}
	}

	d := digits.String()
	total := 0
	for idx := 0; idx < len(d); idx++ {
		val := int(d[len(d)-1-idx] - '0')
		if idx%2 == 0 {
			val *= 2
		}
		total += val/10 + val%10
	}

	expected := (10 - (total % 10)) % 10
	return int(isin[11]-'0') == expected
}

func main() {
	samples := os.Args[1:]
	if len(samples) == 0 {
		samples = []string{"US0378331005", "NL0000009165", "UA4000204150", "US0378331000"}
	}
	for _, code := range samples {
		status := "INVALID"
		if isValidIsin(code) {
			status = "VALID"
		}
		fmt.Printf("%-14s %s\n", strings.ToUpper(strings.TrimSpace(code)), status)
	}
}
