Attribute VB_Name = "Bom_02_D_TreeStructure"
Sub TreeStructure_BOM_Step_02()

    ' Main procedure for processing tree structure and highlighting assemblies
    Dim ws As Worksheet
    Set ws = Worksheets("BOM_Step_02")

    ApplyTreeStructure ws
    HighlightAssemblies ws
    
End Sub

Private Sub ApplyTreeStructure(ws As Worksheet)

    ' Maps component structure levels based on dot count in column D
    Dim ControlStringChar As Variant
    Dim DotsCount As Long
    Dim RowsCountForTree As Long
    Dim i As Long
    Dim ComponentType As String
    Dim Item As String
    Dim treeColors As Variant

    ' Define colors for each tree level
    treeColors = Array(65535, 49407, 5296274, 15773696, 16751103, 16772300, _
                       13421823, 10079487, 13434828, 13434879, 13421619)

    ' Get total number of rows to process
    RowsCountForTree = ws.Range("A1").CurrentRegion.Rows.Count

    For i = 2 To RowsCountForTree
        ComponentType = ws.Range("A" & i).Value
        Item = ws.Range("D" & i).Value
        ControlStringChar = Split(Item, ".")
        DotsCount = UBound(ControlStringChar)

        ' Insert value in tree column based on number of dots
        If DotsCount <= 10 Then
            ws.Cells(i, 5 + DotsCount).Value = ws.Cells(i, 2).Value
            If ComponentType = "Assembly" Then
                ws.Cells(i, 5 + DotsCount).Interior.Color = treeColors(DotsCount)
            End If
        Else
            ' If too many dots, place value in column P (fallback)
            ws.Cells(i, 16).Value = ws.Cells(i, 2).Value
        End If
    Next i
    
End Sub

Private Sub HighlightAssemblies(ws As Worksheet)

    ' Highlights assemblies with quantity > 1 and adds total quantity formula
    Dim RowsCountForTree As Long
    Dim N As Long
    Dim ComponentType As String
    Dim ItemQty As Long

    RowsCountForTree = ws.Range("A1").CurrentRegion.Rows.Count

    For N = 2 To RowsCountForTree
        ComponentType = ws.Range("A" & N).Value
        ItemQty = ws.Range("Q" & N).Value

        ' Highlight assembly quantities > 1 in bold blue
        If ComponentType = "Assembly" And ItemQty > 1 Then
            With ws.Range("Q" & N).Font
                .Color = -16776961
                .Bold = True
            End With
        End If

        ' Calculate total quantity from Q to AB using last non-empty value
        ws.Range("AC" & N).Formula = "=LOOKUP(2,1/(Q" & N & ":AB" & N & "<>""""),Q" & N & ":AB" & N & ")"
    Next N
    
End Sub


