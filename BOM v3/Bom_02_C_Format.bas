Attribute VB_Name = "Bom_02_C_Format"
Sub FormatWorksheet_BOM_Step_02()

    ' Remove eventual existing Conditional Formatting and Autofilters from the Sheet
    Cells.FormatConditions.Delete
    If ActiveSheet.AutoFilterMode Then
        ActiveSheet.AutoFilterMode = False
    End If

    ' Delete existing Buttons
    ActiveSheet.Buttons.Delete
    
    ' Define columns using variables
    Dim treeCols As String: treeCols = "E:P"
    Dim multiplierCols As String: multiplierCols = "R:AB"
    Dim rowQtyCol As String: rowQtyCol = "AC"
    Dim mpQtyCol As String: mpQtyCol = "AD"
    Dim bopQtyCol As String: bopQtyCol = "AE"
    Dim totQtyCol As String: totQtyCol = "AF"
    Dim bomQtyCol As String: bomQtyCol = "AG"
    Dim fileLinkCol As String: fileLinkCol = "AQ"

    ' Insert and format New Columns for the Tree Structure
    Columns(treeCols).Insert Shift:=xlToRight, CopyOrigin:=xlFormatFromLeftOrAbove
    FormatColumn Columns(treeCols), 7, 9, Empty
    With Range("E1:P1")
        .Merge
        .Font.Size = 11
        .Interior.Color = 13434879
        .Value = "Tree Structure"
        .HorizontalAlignment = xlCenter
    End With

    ' Insert and format New Columns for the Multiplier
    Columns(multiplierCols).Insert Shift:=xlToRight, CopyOrigin:=xlFormatFromLeftOrAbove
    FormatColumn Columns(multiplierCols), 8, 2.5, Empty
    With Range("R1:AB1")
        .Merge
        .Font.Size = 11
        .Interior.Color = 16777164
        .Value = "Multiplier"
        .HorizontalAlignment = xlCenter
    End With

    ' Insert and format New Column for the "Row Quantity"
    Columns(rowQtyCol).Insert Shift:=xlToRight, CopyOrigin:=xlFormatFromLeftOrAbove
    FormatColumn Columns(rowQtyCol), 8, 6, Empty
    With Range("AC1")
        .Value = "Row" & Chr(10) & "Q.ty"
        .Interior.Color = 16776960
        .HorizontalAlignment = xlCenter
    End With

    ' Insert and format New Column for the "MP Quantity"
    Columns(mpQtyCol).Insert Shift:=xlToRight, CopyOrigin:=xlFormatFromLeftOrAbove
    FormatColumn Columns(mpQtyCol), 8, 6, Empty
    With Range("AD1")
        .Value = "MP" & Chr(10) & "Q.ty"
        .Interior.Color = 16764108
        .HorizontalAlignment = xlCenter
    End With

    ' Insert and format New Column for the "BOP Quantity"
    Columns(bopQtyCol).Insert Shift:=xlToRight, CopyOrigin:=xlFormatFromLeftOrAbove
    FormatColumn Columns(bopQtyCol), 8, 6, Empty
    With Range("AE1")
        .Value = "BOP" & Chr(10) & "Q.ty"
        .Interior.Color = 16764108
        .HorizontalAlignment = xlCenter
    End With

    ' Insert and format New Column for the "Tot Quantity"
    Columns(totQtyCol).Insert Shift:=xlToRight, CopyOrigin:=xlFormatFromLeftOrAbove
    FormatColumn Columns(totQtyCol), 9, 9, Empty
    With Range("AF1")
        .Value = "Tot" & Chr(10) & "Q.ty"
        .Interior.Color = 10079487
        .HorizontalAlignment = xlCenter
    End With

    ' Rename and Format the Column for the "BOM Calculator" Total Quantity
    FormatColumn Columns(bomQtyCol), 8, 9, Empty
    With Range("AG1")
        .Value = "Q.ty BOM" & Chr(10) & "Calculator"
        .HorizontalAlignment = xlCenter
    End With

    ' Rename and Format the Column for the "File Link"
    FormatColumn Columns(fileLinkCol), 11, 13.5, Empty
    With Range("AQ1")
        .Value = "File Link"
        .HorizontalAlignment = xlCenter
    End With
    
    ' Delete columns AS, AT and AU
    Columns("AS:AU").Delete Shift:=xlToLeft

    Application.Wait (Now + TimeValue("0:00:01"))

End Sub

Sub FormatColumn(col As Range, fontSize As Integer, width As Double, bgColor As Variant)
    With col
        .ColumnWidth = width
        .HorizontalAlignment = xlCenter
        .VerticalAlignment = xlCenter
        .Font.Size = fontSize
        If Not IsEmpty(bgColor) Then .Interior.Color = bgColor
    End With
End Sub
