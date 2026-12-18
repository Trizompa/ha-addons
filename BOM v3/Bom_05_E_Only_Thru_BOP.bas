Attribute VB_Name = "Bom_05_E_Only_Thru_BOP"
Sub Sheet_Only_Thru_BOP_Parts()

    ' Improve performance by disabling screen updating
    Application.ScreenUpdating = False

    ' Exit if the "Only Thru BOP Parts" sheet already exists
    If SheetExists("Only Thru BOP Parts") Then
        MsgBox "Sheet 'Only Thru BOP Parts' already exists. Please delete or rename it before running the macro.", vbExclamation
        Exit Sub
    End If

    ' Copy the "MP_Overview" sheet to the end and rename it to "Only Thru BOP Parts"
    Sheets("MP_Overview").Copy After:=Sheets(Sheets.Count)
    ActiveSheet.Name = "Only Thru BOP Parts"

    With ActiveSheet
        ' Delete any existing buttons
        .Buttons.Delete

        ' Remove AutoFilters if present
        If .AutoFilterMode Then .AutoFilterMode = False

        ' Delete all rows where column E does NOT contain "Ordered Thru BOP"
        Dim i As Long, cellValue As String
        For i = .UsedRange.Rows.Count To 2 Step -1
            cellValue = Trim(CStr(.Cells(i, "E").Value))
            If InStr(1, cellValue, "Ordered Thru BOP", vbTextCompare) = 0 Then
                .Rows(i).Delete
            End If
        Next i

        ' Delete columns J through K
        .Columns("J:K").Delete Shift:=xlToLeft

        ' Set width for column P
        .Columns("P").ColumnWidth = 30

        ' Add custom buttons to cell P1
        Call AddButtonsTo_Only_Thru_BOP_Parts

        ' Add autofilters from column A to N
        .Range("A1:N1").AutoFilter

        ' Set focus to cell A2
        .Range("A2").Select
    End With

    ' Re-enable screen updating
    Application.ScreenUpdating = True
End Sub

Sub AddButtonsTo_Only_Thru_BOP_Parts()

    Dim ws As Worksheet
    Dim ButtonOpen As Button
    Dim ButtonBack As Button
    Dim cellP1 As Range
    Dim totalWidth As Double

    Set ws = Worksheets("Only Thru BOP Parts")
    Set cellP1 = ws.Range("P1")
    totalWidth = cellP1.width

    ' Delete any existing buttons
    ws.Buttons.Delete

    ' Create "Open All Files" button (22/30 of the P1 cell width)
    Set ButtonOpen = ws.Buttons.Add( _
        left:=cellP1.left, _
        top:=cellP1.top, _
        width:=(22 / 30) * totalWidth, _
        height:=cellP1.height)

    With ButtonOpen
        .OnAction = "Only_Thru_BOP_Parts_Buttons_OpenFiles"
        .caption = "Open All Files"
        .Font.ColorIndex = 50
        .Font.Size = 11
        .Font.Bold = True
        .Name = "btnOpenFiles"
    End With

    ' Create "Back" button (8/30 of the P1 cell width), positioned next to the first
    Set ButtonBack = ws.Buttons.Add( _
        left:=cellP1.left + (22 / 30) * totalWidth, _
        top:=cellP1.top, _
        width:=(8 / 30) * totalWidth, _
        height:=cellP1.height)

    With ButtonBack
        .OnAction = "Only_Thru_BOP_Parts_Buttons_ButtonBack"
        .caption = "Back"
        .Font.ColorIndex = 3
        .Font.Size = 12
        .Font.Bold = True
        .Name = "btnBack"
    End With

End Sub

Function SheetExists(sheetName As String) As Boolean
    ' Check if a worksheet with the given name exists
    On Error Resume Next
    SheetExists = Not Worksheets(sheetName) Is Nothing
    On Error GoTo 0
End Function

Sub Only_Thru_BOP_Parts_Buttons_ButtonBack()
    ' Delete the active sheet and return to MP_Overview
    Application.DisplayAlerts = False
    ActiveSheet.Delete
    Application.DisplayAlerts = True

    Sheets("MP_Overview").Select
    Range("A2").Select
End Sub

Sub Only_Thru_BOP_Parts_Buttons_OpenFiles()

    Dim ws As Worksheet
    Dim i As Long, lastRow As Long

    ' Reference the "Only Thru BOP Parts" worksheet
    Set ws = Worksheets("Only Thru BOP Parts")

    ' Find the last used row in column N
    lastRow = ws.Cells(ws.Rows.Count, "N").End(xlUp).Row

    ' Loop through all rows starting from row 2
    For i = 2 To lastRow
        ' Open the file or URL specified in column N
        Call CreateObject("Shell.Application").ShellExecute(ws.Range("N" & i).Value)

        ' Optional: wait 1 second between executions
        Application.Wait Now + TimeValue("0:00:01")
    Next i

End Sub

