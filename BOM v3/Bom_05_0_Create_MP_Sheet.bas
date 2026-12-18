Attribute VB_Name = "Bom_05_0_Create_MP_Sheet"
Sub CreateWorksheet_MP()
    ' Improve performance by disabling screen updating
    Application.ScreenUpdating = False

    ' Exit if the "MP" sheet already exists
    If SheetExists("MP") Then
        MsgBox "Sheet 'MP' already exists. Please delete or rename it before running the macro.", vbExclamation
        Exit Sub
    End If

    ' Copy the "MP_Overview" sheet to the end and rename it to "MP"
    Sheets("MP_Overview").Copy After:=Sheets(Sheets.Count)
    ActiveSheet.Name = "MP"

    With ActiveSheet
        ' Delete any existing buttons
        .Buttons.Delete

        ' Remove AutoFilters if present
        If .AutoFilterMode Then .AutoFilterMode = False

        ' Delete columns J through S
        .Columns("J:S").Delete Shift:=xlToLeft

        ' Set width for new columns J and K
        .Columns("J").ColumnWidth = 10
        .Columns("K").ColumnWidth = 5

        ' Set up header content in J1 and K1
        With .Range("J1")
            .Value = "Last Existing" & vbCrLf & "MP Sheet:"
            .WrapText = True
            .HorizontalAlignment = xlCenter
            .VerticalAlignment = xlCenter
            .Font.Size = 8
        End With

        With .Range("K1")
            .Value = 0
            .HorizontalAlignment = xlCenter
            .VerticalAlignment = xlCenter
        End With

        ' Style background and borders of J1:K1 header
        With .Range("J1:K1")
            With .Interior
                .Pattern = xlSolid
                .PatternColorIndex = xlAutomatic
                .ThemeColor = xlThemeColorAccent3
                .TintAndShade = 0.8
            End With
            .Borders(xlEdgeTop).LineStyle = xlContinuous
            .Borders(xlEdgeTop).Weight = xlThin
            .Borders(xlEdgeBottom).LineStyle = xlContinuous
            .Borders(xlEdgeBottom).Weight = xlThin
            .Borders(xlEdgeLeft).LineStyle = xlContinuous
            .Borders(xlEdgeLeft).Weight = xlThin
            .Borders(xlEdgeRight).LineStyle = xlContinuous
            .Borders(xlEdgeRight).Weight = xlThin
        End With

        ' Color background of A1:I1
        .Range("A1:I1").Interior.ThemeColor = xlThemeColorLight2
        .Range("A1:I1").Interior.TintAndShade = 0.9

        ' Find last row in column A with data
        Dim lastRow As Long
        lastRow = .Cells(.Rows.Count, "A").End(xlUp).Row

        ' Initialize counters
        Dim startRow As Long: startRow = 2
        Dim pageNumber As Long: pageNumber = 1

        ' Loop through data blocks of 20 rows
        Do While startRow <= lastRow
            Dim endRow As Long: endRow = startRow + 19

            ' Only format if block contains data
            If Application.WorksheetFunction.CountA(.Range("A" & startRow & ":A" & endRow)) > 0 Then
                ' Add thick border to block A:I
                With .Range("A" & startRow & ":I" & endRow)
                    .Borders(xlEdgeTop).LineStyle = xlContinuous
                    .Borders(xlEdgeTop).Weight = xlThick
                    .Borders(xlEdgeBottom).LineStyle = xlContinuous
                    .Borders(xlEdgeBottom).Weight = xlThick
                    .Borders(xlEdgeLeft).LineStyle = xlContinuous
                    .Borders(xlEdgeLeft).Weight = xlThick
                    .Borders(xlEdgeRight).LineStyle = xlContinuous
                    .Borders(xlEdgeRight).Weight = xlThick
                End With

                ' Merge and style J:K block with dynamic formula
                With .Range("J" & startRow & ":K" & endRow)
                    .Merge
                    .HorizontalAlignment = xlCenter
                    .VerticalAlignment = xlCenter
                    .WrapText = True
                    .Font.Size = 15
                    .Formula = "= ""Sheet"" & CHAR(10) & TEXT($K$1 + " & pageNumber & ", ""00"")"
                    .Borders(xlEdgeTop).LineStyle = xlContinuous
                    .Borders(xlEdgeTop).Weight = xlThin
                    .Borders(xlEdgeBottom).LineStyle = xlContinuous
                    .Borders(xlEdgeBottom).Weight = xlThin
                    .Borders(xlEdgeRight).LineStyle = xlContinuous
                    .Borders(xlEdgeRight).Weight = xlThin
                End With

                ' Add "Copy" button below the block
                Dim btn As Button
                Dim btnWidth As Double, btnLeft As Double, btnTop As Double

                btnWidth = .Range("J" & startRow & ":K" & endRow).width - 10
                btnLeft = .Range("J" & startRow & ":K" & endRow).left + 5
                btnTop = .Range("J" & endRow).top + .Range("J" & endRow).height - 25

                Set btn = .Buttons.Add(left:=btnLeft, top:=btnTop, width:=btnWidth, height:=20)
                With btn
                    .caption = "Copy"
                    .OnAction = "CopySheetBlock"
                    .Font.Color = RGB(0, 128, 0)
                    .Font.Size = 11
                    .Font.Bold = True
                    .Name = "btnCopy_" & Format(startRow, "000")
                End With

                pageNumber = pageNumber + 1
            End If

            startRow = startRow + 20
        Loop

        ' Adjust side columns
        .Columns("L").ColumnWidth = 1
        .Columns("M").ColumnWidth = 15

        ' Add "Back" button
        Call AddBackButtonTo_MP_Sheet

        ' Set focus to A2
        .Range("A2").Select
    End With

    ' Re-enable screen updating
    Application.ScreenUpdating = True
End Sub

Function SheetExists(sheetName As String) As Boolean
    ' Check if a worksheet with the given name exists
    On Error Resume Next
    SheetExists = Not Worksheets(sheetName) Is Nothing
    On Error GoTo 0
End Function

Sub CopySheetBlock()
    ' Called by "Copy" button to copy its associated block
    Dim btn As Button
    Dim startRow As Long
    Set btn = ActiveSheet.Buttons(Application.Caller)
    startRow = CLng(Mid(btn.Name, 9))
    ActiveSheet.Range("A" & startRow & ":I" & (startRow + 19)).Copy
End Sub

Sub AddBackButtonTo_MP_Sheet()
    ' Add the "Back" button in cell M1 of MP sheet
    Dim ws As Worksheet: Set ws = Worksheets("MP")
    Dim btnBack As Button
    Dim targetCell As Range: Set targetCell = ws.Range("M1")

    Set btnBack = ws.Buttons.Add( _
        left:=targetCell.left, _
        top:=targetCell.top, _
        width:=targetCell.width, _
        height:=targetCell.height)

    With btnBack
        .caption = "Back"
        .OnAction = "MP_Sheet_ButtonBack"
        .Font.ColorIndex = 3
        .Font.Size = 10
        .Font.Bold = True
        .Name = "btnBack"
    End With
End Sub

Sub MP_Sheet_ButtonBack()
    ' Delete the MP sheet and return to MP_Overview
    Application.DisplayAlerts = False
    Sheets("MP").Delete
    Application.DisplayAlerts = True

    Sheets("MP_Overview").Select
    Range("A2").Select
End Sub



