Attribute VB_Name = "Bom_06_3_Buttons"
Sub Buttons_BOP_Overview()

    Dim ws As Worksheet
    Dim btnOption As Button
    Dim anchorCell As Range

    Set ws = ActiveSheet
    ws.Buttons.Delete

    ' Anchor to cell L1
    Set anchorCell = ws.Range("L1")

    ' Button dimensions
    Dim btnHeight As Double: btnHeight = 25
    Dim btnWidth As Double: btnWidth = anchorCell.width

    Dim startLeft As Double: startLeft = anchorCell.left
    Dim startTop As Double: startTop = anchorCell.top

    ' Create "..." button in L1
    Set btnOption = ws.Buttons.Add(startLeft, startTop, btnWidth, btnHeight)
    With btnOption
        .OnAction = "BOP_Overview_ButtonOption"
        .caption = "..."
        .Font.Color = RGB(128, 0, 128)
        .Font.Size = 12
        .Font.Bold = True
        .Name = "btnOption"
        .Placement = xlMoveAndSize
    End With

End Sub

Sub BOP_Overview_ButtonOption()

    Form_06_BOP_Overview.Show

End Sub

