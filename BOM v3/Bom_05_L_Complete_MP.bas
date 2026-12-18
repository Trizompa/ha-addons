Attribute VB_Name = "Bom_05_L_Complete_MP"
Sub Sheet_Full_MP()

    ' Improve performance by disabling screen updating
    Application.ScreenUpdating = False

    ' Exit if the "Complete MP" sheet already exists
    If SheetExists("Complete MP") Then
        MsgBox "Sheet 'Complete MP' already exists. Please delete or rename it before running the macro.", vbExclamation
        Exit Sub
    End If

    ' Copy the "MP_Overview" sheet to the end and rename it to "Complete MP"
    Sheets("MP_Overview").Copy After:=Sheets(Sheets.Count)
    ActiveSheet.Name = "Complete MP"

    With ActiveSheet
        ' Delete any existing buttons
        .Buttons.Delete

        ' Remove AutoFilters if present
        If .AutoFilterMode Then .AutoFilterMode = False

        ' Delete columns J through K
        .Columns("J:K").Delete Shift:=xlToLeft

        ' Set width for column P
        .Columns("P").ColumnWidth = 30

        ' Add custom buttons to cell P1
        Call AddButtonsTo_Full_MP

        ' Add autofilters from column A to N
        .Range("A1:N1").AutoFilter

        ' Set focus to cell A2
        .Range("A2").Select
    End With

    ' Re-enable screen updating
    Application.ScreenUpdating = True
End Sub

Sub AddButtonsTo_Full_MP()

    Dim ws As Worksheet
    Dim ButtonOpen As Button
    Dim ButtonBack As Button
    Dim cellP1 As Range
    Dim totalWidth As Double

    Set ws = Worksheets("Complete MP")
    Set cellP1 = ws.Range("P1")
    totalWidth = cellP1.width

    ' Delete any existing buttons
    ws.Buttons.Delete

    ' Create "Open All Files" button
    Set ButtonOpen = ws.Buttons.Add( _
        left:=cellP1.left, _
        top:=cellP1.top, _
        width:=(22 / 30) * totalWidth, _
        height:=cellP1.height)

    With ButtonOpen
        .OnAction = "Full_MP_Buttons_OpenFiles"
        .caption = "Open All Files"
        .Font.ColorIndex = 50
        .Font.Size = 11
        .Font.Bold = True
        .Name = "btnOpenFiles"
    End With

    ' Create "Back" button
    Set ButtonBack = ws.Buttons.Add( _
        left:=cellP1.left + (22 / 30) * totalWidth, _
        top:=cellP1.top, _
        width:=(8 / 30) * totalWidth, _
        height:=cellP1.height)

    With ButtonBack
        .OnAction = "Full_MP_Buttons_ButtonBack"
        .caption = "Back"
        .Font.ColorIndex = 3
        .Font.Size = 12
        .Font.Bold = True
        .Name = "btnBack"
    End With

End Sub

Function SheetExists(sheetName As String) As Boolean
    On Error Resume Next
    SheetExists = Not Worksheets(sheetName) Is Nothing
    On Error GoTo 0
End Function

Sub Full_MP_Buttons_ButtonBack()
    Application.DisplayAlerts = False
    ActiveSheet.Delete
    Application.DisplayAlerts = True

    Sheets("MP_Overview").Select
    Range("A2").Select
End Sub

Sub Full_MP_Buttons_OpenFiles()

    Dim ws As Worksheet
    Dim i As Long, lastRow As Long

    Set ws = Worksheets("Complete MP")
    lastRow = ws.Cells(ws.Rows.Count, "N").End(xlUp).Row

    For i = 2 To lastRow
        Call CreateObject("Shell.Application").ShellExecute(ws.Range("N" & i).Value)
        Application.Wait Now + TimeValue("0:00:01")
    Next i

End Sub


