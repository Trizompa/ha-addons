Attribute VB_Name = "Bom_02_E_Multiplier"
Sub Multiplier_BOM_Step_02()

    ' Ensure screen and calculation are active (especially after previous macros may have disabled them)
    'Application.ScreenUpdating = True
    Application.Calculation = xlCalculationAutomatic

    ' Define the worksheet used for BOM processing
    Dim ws As Worksheet
    Set ws = Worksheets("BOM_Step_02")

    ' Define color codes for each BOM level (used for visual hierarchy)
    Dim Colors() As Variant
    Colors = Array(65535, 49407, 5296274, 15773696, 16751103, 16772300, _
                   13421823, 10079487, 13434828, 13434879, 13421619)

    ' Get the number of rows in the BOM table
    Dim RowsCount As Long
    RowsCount = ws.Range("A1").CurrentRegion.Rows.Count

    ' Define column indexes: Q = 17
    Dim HighlightStartCol As Long: HighlightStartCol = 17
    Dim HighlightEndCol As Long
    Dim ResultCol As Long

    Dim BOMLevel As Long, i As Long, x As Long
    Dim ComponentType As String
    Dim ItemNumber As String, ItemNumber_x As String
    Dim RowQty As Long, RowQty_x As Long
    Dim Dots As Long, Dots_x As Long
    Dim CharSplit As Variant, CharSplit_x As Variant
    Dim ItemLen As Long, ItemPartial_x As String

    ' Loop through each BOM level (based on dot count in item number)
    For BOMLevel = 0 To UBound(Colors)

        ' Loop through all rows in BOM
        For i = 2 To RowsCount
            ComponentType = ws.Range("A" & i).Value
            ItemNumber = ws.Range("D" & i).Value
            RowQty = ws.Range("AC" & i).Value

            CharSplit = Split(ItemNumber, ".")
            Dots = UBound(CharSplit)
            ItemLen = Len(ItemNumber)

            HighlightEndCol = HighlightStartCol + BOMLevel
            ResultCol = HighlightStartCol + 1 + BOMLevel

            ' Process only assemblies at the current BOM level with quantity > 1
            If ComponentType = "Assembly" And Dots = BOMLevel And RowQty > 1 Then

                ' Look ahead for children components (next level, level +1)
                For x = 1 To RowsCount - i
                    ItemNumber_x = ws.Range("D" & (i + x)).Value
                    CharSplit_x = Split(ItemNumber_x, ".")
                    Dots_x = UBound(CharSplit_x)

                    ' If same level, stop looking (we've exited this subtree)
                    If Dots_x = Dots Then Exit For

                    ' If direct child
                    If Dots_x = Dots + 1 Then
                        ItemPartial_x = left(ItemNumber_x, ItemLen)

                        If ItemPartial_x = ItemNumber Then
                            RowQty_x = ws.Range("AC" & (i + x)).Value

                            ' Insert hardcoded multiplication formula like =4*3
                            ws.Cells(i + x, ResultCol).Formula = "=" & RowQty_x & "*" & RowQty

                            ' Apply color shading to represent hierarchy
                            With ws.Range(ws.Cells(i + x, HighlightStartCol), ws.Cells(i + x, HighlightEndCol))
                                .Interior.Color = Colors(BOMLevel)
                                .Interior.Pattern = xlGray25
                            End With
                        End If
                    End If
                Next x

            End If
        Next i

    Next BOMLevel

End Sub



