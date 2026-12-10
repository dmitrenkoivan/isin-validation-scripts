Attribute VB_Name = "IsinValidator"
' Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/isin-validation-scripts)
' SPDX-License-Identifier: Apache-2.0
Option Explicit

' Validate an ISIN according to ISO 6166.
' Can be used as an Excel worksheet formula: =IsValidISIN(A1)
Public Function IsValidISIN(ByVal raw As String) As Boolean
    Dim isin As String
    Dim i As Long
    Dim ch As String
    Dim code As Long
    Dim digits As String
    Dim total As Long
    Dim idx As Long
    Dim val As Long
    Dim expected As Long

    isin = UCase$(Trim$(raw))
    If Len(isin) <> 12 Then
        IsValidISIN = False
        Exit Function
    End If

    ' Country prefix: 2 ASCII letters A-Z
    For i = 1 To 2
        code = Asc(Mid$(isin, i, 1))
        If code < 65 Or code > 90 Then
            IsValidISIN = False
            Exit Function
        End If
    Next i

    ' NSIN: 9 ASCII alphanumeric characters A-Z, 0-9
    For i = 3 To 11
        code = Asc(Mid$(isin, i, 1))
        If Not ((code >= 65 And code <= 90) Or (code >= 48 And code <= 57)) Then
            IsValidISIN = False
            Exit Function
        End If
    Next i

    ' Check digit: 1 ASCII digit 0-9
    code = Asc(Mid$(isin, 12, 1))
    If code < 48 Or code > 57 Then
        IsValidISIN = False
        Exit Function
    End If

    ' Convert letters A-Z to 10-35
    digits = ""
    For i = 1 To 11
        ch = Mid$(isin, i, 1)
        code = Asc(ch)
        If code >= 65 And code <= 90 Then
            digits = digits & CStr(code - 55)
        Else
            digits = digits & ch
        End If
    Next i

    ' Luhn mod-10 right-to-left
    total = 0
    For idx = 0 To Len(digits) - 1
        val = CLng(Mid$(digits, Len(digits) - idx, 1)) * IIf(idx Mod 2 = 0, 2, 1)
        total = total + (val \ 10) + (val Mod 10)
    Next idx

    expected = (10 - (total Mod 10)) Mod 10
    IsValidISIN = (CLng(Mid$(isin, 12, 1)) = expected)
End Function

Public Sub TestIsinValidator()
    Dim samples As Variant
    Dim item As Variant

    samples = Array("US0378331005", "NL0000009165", "UA4000204150", "US0378331000")
    For Each item In samples
        Debug.Print item, IIf(IsValidISIN(CStr(item)), "VALID", "INVALID")
    Next item
End Sub
