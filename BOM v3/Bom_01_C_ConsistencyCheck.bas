Attribute VB_Name = "Bom_01_C_ConsistencyCheck"
Sub DataConsistancyCheck_BOM_Step_01()
    
    Dim lastRow As Long
    lastRow = Cells(Rows.Count, "A").End(xlUp).Row

    ' Highlight Description fields (Column G) that are empty
    SetConditionFormat_A Range("G2:G" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=LEN(TRIM(G2))=0")

    ' Highlight Part Number fields (Column B) that don't contain "-A-", "-F-", "-P-" or are not "-"
    SetConditionFormat_A Range("B2:B" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=NOT(OR(ISNUMBER(SEARCH(""-A-"", B2)), ISNUMBER(SEARCH(""-F-"", B2)), ISNUMBER(SEARCH(""-P-"", B2)), B2=""-""))")

    ' Highlight Revision fields (Column C) that are not empty and don't contain a single uppercase letter
    SetConditionFormat_A Range("C2:C" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=AND(C2<>"""", NOT(AND(LEN(C2)=1, C2>=""A"", C2<=""Z"")))")

    ' Clear Part Number fields (Column B) matching "000000-A-0000" pattern, visually clear if valid
    SetConditionFormat_B Range("B2:B" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=AND(B2<>""-"", AND(ISNUMBER(VALUE(LEFT(B2, 6))), MID(B2, 7, 1)=""-"", CODE(MID(B2, 8, 1))>=65, CODE(MID(B2, 8, 1))<=90, MID(B2, 9, 1)=""-"", ISNUMBER(VALUE(RIGHT(B2, 4))), LEN(B2)=13))")
        
    ' Clear Part Numbers (Column B) that are numeric and between 4 and 6 digits
    SetConditionFormat_B Range("B2:B" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=AND(ISNUMBER(B2+0), LEN(TRIM(B2))>=4, LEN(TRIM(B2))<=6)")

    ' Highlight BOM Structure (Column N) for Part Number "-" that is not "Purchased"
    SetConditionFormat_A Range("N2:N" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=AND(N2<>""Purchased"", B2=""-"")")
        
    ' Highlight Column L if: A = "Part", G contains "fold" (case-insensitive), and L <> "F"
    SetConditionFormat_A Range("L2:L" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=AND(A2=""Part"", ISNUMBER(SEARCH(""fold"", G2)), L2<>""F"")")

    ' Highlight BOM Structure (Column N) for Assemblies incorrectly marked as "Inseparable"
    SetConditionFormat_A Range("N2:N" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=AND(N2=""Inseparable"", A2=""Assembly"")")

    ' Highlight Description (Column G) for Assemblies that lack "Assembly" or "Fabrication" and are not "Purchased"
    SetConditionFormat_A Range("G2:G" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=AND(A2=""Assembly"", N2<>""Purchased"", ISERROR(SEARCH(""Assembly"", G2)), ISERROR(SEARCH(""Fabrication"", G2)))")

    ' Highlight Thickness (Column J) for folded items with missing value
    SetConditionFormat_A Range("J2:J" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=AND(L2<>"""", L2<>""-"", J2="""")")

    ' Highlight Part Numbers (Column B) with same value but different File Path (Column Q), excluded "-" and "Alfa" characters
    SetConditionFormat_C Range("B2:B" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=AND(ISNUMBER(B2), B2<>""-"", COUNTIFS(B:B, B2, Q:Q, ""<>"" & Q2) > 0)")

    ' Highlight Part Numbers (Column B) that include "ISO " or "BSI " OR "BS 4"
    SetConditionFormat_D Range("B2:B" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=OR(LEFT(B2, 4)=""ISO "", LEFT(B2, 4)=""BSI "", LEFT(B2, 3)=""BS "")")

    ' Highlight Bend values (Column L) that are different from "F", "" or "-"
    SetConditionFormat_A Range("L2:L" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=AND(L2<>""F"", L2<>"""", L2<>""-"")")

    ' Highlight Material (Column I) marked as "Generic"
    SetConditionFormat_A Range("I2:I" & lastRow).FormatConditions.Add( _
        Type:=xlExpression, _
        Formula1:="=I2=""Generic""")

    ' Return focus to A2 (because your spreadsheet has abandonment issues)
    Range("A2").Select
End Sub

Sub SetConditionFormat_A(cond As FormatCondition) ' Standard Error (Red)
    With cond
        .SetFirstPriority
        With .Font
            .Color = -16383844
        End With
        With .Interior
            .Color = 13551615
        End With
    End With
End Sub

Sub SetConditionFormat_B(cond As FormatCondition) ' Clearing Interior (Clear)
    With cond
        .SetFirstPriority
        With .Font
            .ColorIndex = xlAutomatic
            .TintAndShade = 0
        End With
        With .Interior
            .PatternColorIndex = xlAutomatic
            .ColorIndex = xlNone
            .TintAndShade = 0
        End With
        .StopIfTrue = False
    End With
End Sub

Sub SetConditionFormat_C(cond As FormatCondition) ' For Duplicate items (Yellow)
    With cond
        .SetFirstPriority
        With .Font
            .Color = -16383844
        End With
        With .Interior
            .Color = 10092543
        End With
    End With
End Sub

Sub SetConditionFormat_D(cond As FormatCondition) ' For Frame Generator Components (Green)
    With cond
        .SetFirstPriority
        With .Font
            .Color = -16383844
        End With
        With .Interior
            .Color = 13434828
        End With
    End With
End Sub

