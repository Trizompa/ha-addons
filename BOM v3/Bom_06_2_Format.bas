Attribute VB_Name = "Bom_06_2_Format"
Sub FormatWorksheet_BOP_Overview()

    Dim ws As Worksheet
    Dim i As Long
    Dim lastRow As Long
    Dim Thickness As String
    Dim truncatedValue As String
    Dim DotPosition As Integer
    Dim ComponentType As String
    Dim BOPMaterials As Variant
    Dim Reference As String
    Dim Material As String
    Dim j As Integer

    ' Set the worksheet
    Set ws = ActiveWorkbook.Sheets("BOP_Overview")

    ' Delete rows where column A does not contains "-"
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    For i = lastRow To 2 Step -1
        If Trim(ws.Cells(i, "A").Value) <> "-" Then ws.Rows(i).Delete
    Next i

    ' Recalculate lastRow after clean-up
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row

    ' Remove duplicates based on column Q
    ws.Range("A2:Q" & lastRow).RemoveDuplicates Columns:=17, header:=xlNo

    ' Delete Column "Part Number" and add column "Drawing Number"
    ws.Columns("A:A").Delete Shift:=xlToLeft
    ws.Columns("A:A").Insert Shift:=xlToRight
    ws.Columns("A").ColumnWidth = 15
    ws.Range("A1").Value = "Drawing Nr."
    
    'Delete Column "MP Q.ty"
    ws.Columns("C:C").Delete Shift:=xlToLeft
    
    ' Clear the background color of cell C1
    With ws.Range("C1").Interior
        .Pattern = xlNone
        .TintAndShade = 0
        .PatternTintAndShade = 0
    End With
    
    ' Insert two new columns after column C and rename properly
    ws.Columns("D:E").Insert Shift:=xlToRight
    ws.Columns("D").ColumnWidth = 7
    ws.Columns("E").ColumnWidth = 20
    ws.Range("D1").Value = "UOM"
    ws.Range("E1").Value = "Part Number"
    ws.Range("D1:E1").Font.Size = 11

    ' Delete column from H to L
    ws.Columns("H:L").Delete Shift:=xlToLeft
    
    ' Rename column "Vendor" in "Manufacturer"
    ws.Range("H1").Value = "Manufacturer"
    ws.Columns("H").ColumnWidth = 15

    ' Insert new column aftercolumn H and rename it properly
    ws.Columns("I").Insert Shift:=xlToRight
    ws.Range("I1").Value = "Supplier"
    ws.Columns("I").ColumnWidth = 15
    
    ' Insert new column aftercolumn I and rename it properly
    ws.Columns("J").Insert Shift:=xlToRight
    ws.Range("J1").Value = "Date Required"
    ws.Columns("J").ColumnWidth = 14
    
    ' Delete column from K to O
    ws.Columns("K:O").Delete Shift:=xlToLeft
    
    'format columns K and L
    ws.Columns("K").ColumnWidth = 1
    ws.Columns("L").ColumnWidth = 10

    ' Extract "Manufacturer" name from the "Reference" field, and delete it from the "Reference" String
    Dim ReferenceString As String
    Dim Manufacturer() As String
    Dim CharacterToSearch As String
    Dim Count As Long
    Dim ManufacturerClean As String
    Dim StringToClean As String
    Dim CleanReference As String

    For i = 2 To lastRow  ' Assuming row 1 has headers
        ReferenceString = ws.Range("G" & i).Value
        CharacterToSearch = Chr(34) ' This is the " character
        Count = (Len(ReferenceString) - Len(Replace(ReferenceString, CharacterToSearch, ""))) / Len(CharacterToSearch)

        If Count >= 2 Then
            Manufacturer = Split(ReferenceString, """")
            ManufacturerClean = Manufacturer(1)
            ws.Range("H" & i).Value = UCase(ManufacturerClean)

            StringToClean = Chr(34) & ManufacturerClean & Chr(34) & " - "
            CleanReference = Replace(ReferenceString, StringToClean, "")
            ws.Range("G" & i).Value = CleanReference
        End If
    Next i

    ' Columns Sorting by Description first and after by Manufacturer
    RowsCountForSorting = Worksheets("BOP_Overview").Range("A1").CurrentRegion.Rows.Count
    Range("A1:J" & RowsCountForSorting).Sort Key1:=Range("F1"), Order1:=xlAscending, header:=xlYes
    Range("A1:J" & RowsCountForSorting).Sort Key1:=Range("H1"), Order1:=xlAscending, header:=xlYes
    
     ' Return focus to cell A2
    ws.Range("A2").Select

End Sub


