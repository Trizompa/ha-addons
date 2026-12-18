Attribute VB_Name = "Bom_01_B_Format"
Sub FormatWorksheet_BOM_Step_01()

    Dim col As Integer
    Dim lastCol As Integer: lastCol = 16 ' Column P is the last to format (A = 1 to P = 16)

    ' Apply "Text to Columns" with Tab delimiter to all columns except column D (which stays numeric)
    For col = 1 To lastCol
        If col <> 4 Then
            Columns(col).TextToColumns Destination:=Cells(1, col), _
                DataType:=xlDelimited, TextQualifier:=xlNone, Tab:=True, _
                ConsecutiveDelimiter:=False, Semicolon:=False, Comma:=False, _
                Space:=False, Other:=False, FieldInfo:=Array(1, 1), _
                TrailingMinusNumbers:=True
        End If
    Next col

    ' Autofit all columns and center-align all cell content
    With Cells
        .EntireColumn.AutoFit
        .HorizontalAlignment = xlCenter
        .VerticalAlignment = xlCenter
    End With

    ' Align column D to the left (typically for numeric or ID values)
    Columns("D:D").HorizontalAlignment = xlLeft

    ' Align column P to the left (usually used for file paths or descriptions)
    Columns("P:P").HorizontalAlignment = xlLeft

    ' Format the first row (header): set height and vertical alignment
    With Rows(1)
        .RowHeight = 25
        .VerticalAlignment = xlCenter
    End With

    ' Set custom widths for specific columns
    Columns("R:R").ColumnWidth = 1   ' Spacer column or visual separator
    Columns("S:S").ColumnWidth = 20  ' Possibly for filenames or descriptions
    'Columns("T:T").ColumnWidth = 1   ' Small values or flags

    ' Move column P to column R, then hide original columns P and Q
    Columns("P:P").Cut
    Columns("R:R").Insert Shift:=xlToRight
    Columns("P:Q").Hidden = True

    ' Apply AutoFilter to header row and freeze panes below A2
    With ActiveWindow
        .FreezePanes = False
        Range("A2").Select
        .FreezePanes = True
    End With

    ' Add AutoFilter on columns A to O
    Range("A1:O1").AutoFilter

    ' Move cursor to A2 after formatting
    Range("A2").Select

End Sub


