Attribute VB_Name = "Bom_01_D_Buttons"
Sub Buttons_BOM_Step_01()

    Dim ws As Worksheet
    Dim btnNext As Button
    Dim btnOption As Button
    Dim anchorCell As Range

    Set ws = ActiveSheet
    ws.Buttons.Delete

    ' Anchor to cell S1
    Set anchorCell = ws.Range("S1")

    ' Button dimensions
    Dim btnHeight As Double: btnHeight = 25
    Dim btnOptionWidth As Double: btnOptionWidth = btnHeight ' square button
    Dim btnNextWidth As Double: btnNextWidth = anchorCell.width - btnOptionWidth ' remaining width of column S

    Dim startLeft As Double: startLeft = anchorCell.left
    Dim startTop As Double: startTop = anchorCell.top

    ' Create "Next" button (left side of S1)
    Set btnNext = ws.Buttons.Add(startLeft, startTop, btnNextWidth, btnHeight)
    With btnNext
        .OnAction = "RunAll_BOM_Step_02"
        .caption = "Next"
        .Font.Color = RGB(0, 128, 0)
        .Font.Size = 12
        .Font.Bold = True
        .Name = "btnNext"
        .Placement = xlMoveAndSize
    End With

    ' Create "..." button (right side of S1, square)
    Set btnOption = ws.Buttons.Add(startLeft + btnNextWidth, startTop, btnOptionWidth, btnHeight)
    With btnOption
        .OnAction = "ButtonOption_BOM_Step_01"
        .caption = "..."
        .Font.Color = RGB(128, 0, 128)
        .Font.Size = 12
        .Font.Bold = True
        .Name = "btnOption"
        .Placement = xlMoveAndSize
    End With

End Sub

Sub ButtonOption_BOM_Step_01()

Form_01.Show

End Sub





