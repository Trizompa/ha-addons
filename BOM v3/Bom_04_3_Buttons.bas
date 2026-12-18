Attribute VB_Name = "Bom_04_3_Buttons"
Sub Buttons_MP_Overview()

    Dim ws As Worksheet
    Dim btnMP As Button
    Dim btnOption As Button
    Dim anchorCell As Range

    Set ws = ActiveSheet
    ws.Buttons.Delete

    ' Anchor to cell Q1
    Set anchorCell = ws.Range("R1")

    ' Button dimensions
    Dim btnHeight As Double: btnHeight = 25
    Dim btnOptionWidth As Double: btnOptionWidth = btnHeight ' square button
    Dim btnMPWidth As Double: btnMPWidth = anchorCell.width - btnOptionWidth

    Dim startLeft As Double: startLeft = anchorCell.left
    Dim startTop As Double: startTop = anchorCell.top

    ' Create "MP Sheet" button (left side of Q1)
    Set btnMP = ws.Buttons.Add(startLeft, startTop, btnMPWidth, btnHeight)
    With btnMP
        .OnAction = "CreateWorksheet_MP"
        .caption = "MP Sheet"
        .Font.Color = RGB(0, 128, 0)
        .Font.Size = 12
        .Font.Bold = True
        .Name = "btnMP"
        .Placement = xlMoveAndSize
    End With

    ' Create "..." button (right side of Q1, square)
    Set btnOption = ws.Buttons.Add(startLeft + btnMPWidth, startTop, btnOptionWidth, btnHeight)
    With btnOption
        .OnAction = "MP_Overview_ButtonOption"
        .caption = "..."
        .Font.Color = RGB(128, 0, 128)
        .Font.Size = 12
        .Font.Bold = True
        .Name = "btnOption"
        .Placement = xlMoveAndSize
    End With

End Sub

'Sub MP_Overview_ButtonBack()
'
'    Application.DisplayAlerts = False 'switching off the alert button
'
'    Sheets("BOM_Step_03").Visible = True
'    Sheets("MP_Overview").Select
'    ActiveWindow.SelectedSheets.Delete
'
'    Application.DisplayAlerts = True 'switching on the alert button
'
'    Sheets("BOM_Step_03").Select
'    Range("A2").Select
'
'End Sub

Sub MP_All_OpenFiles()

    RowsCountForOpenAllLinks = Worksheets("MP_Overview").Range("A1").CurrentRegion.Rows.Count
    
    For i = 2 To RowsCountForOpenAllLinks
    
        fileLink = Range("N" & i).Value
    
        Call CreateObject("Shell.Application").ShellExecute(fileLink)
    
        Application.Wait (Now + TimeValue("0:000:01"))
    
    Next

End Sub

Sub MP_Overview_ButtonOption()

    Form_04_MP_Overview.Show

End Sub

