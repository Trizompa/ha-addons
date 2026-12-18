Attribute VB_Name = "Bom_03_B_Format"
Sub FormatWorksheet_BOM_Step_03()

    Set ws = ActiveWorkbook.Sheets("BOM_Step_03")

    ' Delete and Relocate Columns
    ws.Columns("D:AC").Delete Shift:=xlToLeft
    ws.Columns("F:G").Delete Shift:=xlToLeft

    ' Move columns to new positions
    ws.Columns("A:A").Cut
    ws.Columns("R:R").Insert Shift:=xlToRight

    ws.Columns("L:L").Cut
    ws.Columns("R:R").Insert Shift:=xlToRight

    ws.Columns("M:N").Cut
    ws.Columns("R:R").Insert Shift:=xlToRight

    ' Determine the number of rows based on the current region
    Dim lastRow As Long
    lastRow = ws.Range("A1").CurrentRegion.Rows.Count

    ' Hide the "File Path" column (Column Q)
    ws.Columns("Q:Q").Hidden = True

    ' Set column widths and styles
    ws.Columns("C:D").Font.Size = 11
    ws.Range("C1:D1").Font.Size = 8

    ws.Range("M1:M" & lastRow).ColumnWidth = 3
    ws.Range("M1:M" & lastRow).Interior.Color = 5296274 ' Custom color for separator

    ws.Columns("I:K").ColumnWidth = 5
    ws.Columns("R:R").ColumnWidth = 3
    ws.Columns("S:S").ColumnWidth = 20
    ws.Columns("T:T").ColumnWidth = 5
    ws.Columns("U:XFD").ColumnWidth = 2 ' Set width for all remaining columns

    ' Sort by Part Number (Column A)
    ws.Range("A1:R" & lastRow).Sort Key1:=ws.Range("A1"), Order1:=xlAscending, header:=xlYes

    ' Move all BOP items ("-") at the end of the list
    Dim pasteRow As Long
    Dim i As Long
    Dim rowsToMove As Range

    For i = 1 To lastRow
        If ws.Cells(i, "A").Value = "-" Then
            If rowsToMove Is Nothing Then
                Set rowsToMove = ws.Rows(i)
            Else
                Set rowsToMove = Union(rowsToMove, ws.Rows(i))
            End If
        End If
    Next i

    If Not rowsToMove Is Nothing Then
        pasteRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row + 1
        rowsToMove.Cut
        ws.Rows(pasteRow).Insert Shift:=xlDown
    End If
    
    ' Create Hiperlink on Column P
    Dim RowsCountForLinks As Long
    RowsCountForLinks = ws.Range("A1").CurrentRegion.Rows.Count

    Dim x As Long
    For x = 2 To RowsCountForLinks
        If ws.Cells(x, "Q").Value <> "" And Not IsError(ws.Cells(x, "Q").Value) Then
            ws.Hyperlinks.Add Anchor:=ws.Cells(x, "P"), _
                              Address:=ws.Cells(x, "Q").Value, _
                              TextToDisplay:="Open"
        End If
    Next x

    ' Clear clipboard to avoid leftover selection borders
    Application.CutCopyMode = False
    
    ' Apply AutoFilter and Freeze Panes
    ws.Range("A1:O1").AutoFilter
    ws.Rows("2:2").Select
    ActiveWindow.FreezePanes = True
        
    ' Delete columns R, S and T
    Columns("R:T").Delete Shift:=xlToLeft
        
    ' Move cursor to A2 after formatting
    Range("A2").Select

    ' Optional: delete the last blank row
    ' ws.Rows(lastRow + 1).Delete

End Sub


