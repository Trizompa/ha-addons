Attribute VB_Name = "Bom_02_F_Quantities"
Sub Quantities_BOM_Step_02()

    ' Set reference to the target worksheet
    Dim ws As Worksheet
    Set ws = Worksheets("BOM_Step_02")

    ' Determine the last row based on current data region starting from A1
    Dim lastRow As Long
    lastRow = ws.Range("A1").CurrentRegion.Rows.Count

    ' Declare variables used in loop
    Dim i As Long
    Dim partNum As String, desc As String, ref As String
    Dim bomQty As Double, xlsQty As Double

    ' MP TOTAL QUANTITY
    ' Sum total quantities in column AC grouped by part number (if present)
    For i = 2 To lastRow
        partNum = ws.Range("B" & i).Value

        If partNum = "-" Then
            ws.Range("AD" & i).Value = "" ' Skip invalid part numbers
        Else
            ' Sum values in column AC for all matching part numbers in column B
            ws.Range("AD" & i).Value = Application.WorksheetFunction.SumIf(ws.Range("B:B"), partNum, ws.Range("AC:AC"))
        End If
    Next i

'    ' BOP TOTAL QUANTITY
'    ' Sum total quantities in column AC based on description (AH) and optionally reference (AI)
'    For i = 2 To lastRow
'        partNum = ws.Range("B" & i).Value
'        desc = ws.Range("AH" & i).Value
'        ref = ws.Range("AI" & i).Value
'
'        If partNum = "-" Then
'            If ref = "" Then
'                ' Sum based only on description
'                ws.Range("AE" & i).Value = Application.WorksheetFunction.SumIf(ws.Range("AH:AH"), desc, ws.Range("AC:AC"))
'            Else
'                ' Sum based on both description and reference
'                ws.Range("AE" & i).Value = Application.WorksheetFunction.SumIfs(ws.Range("AC:AC"), ws.Range("AH:AH"), desc, ws.Range("AI:AI"), ref)
'            End If
'        Else
'            ws.Range("AE" & i).Value = "" ' Skip rows with valid part numbers
'        End If
'    Next i

    ' BOP TOTAL QUANTITY Revised
    ' Sum quantities in column AC for rows with partNum "-" based on group key in column AR
    
    For i = 2 To lastRow
        partNum = ws.Range("B" & i).Value
        groupKey = ws.Range("AR" & i).Value
    
        If partNum = "-" Then
            ' Sum values in column AC for all rows where column AR matches the groupKey
            ws.Range("AE" & i).Value = Application.WorksheetFunction.SumIf(ws.Range("AR:AR"), groupKey, ws.Range("AC:AC"))
        Else
            ' If a valid part number exists, leave column AE blank
            ws.Range("AE" & i).Value = ""
        End If
    Next

    ' TOTAL QTY (MP or BOP) + BOM COMPARISON
    For i = 2 To lastRow
        ' Get the final quantity from either AD or AE (non-blank value)
        ws.Range("AF" & i).Formula = "=LOOKUP(2,1/(AD" & i & ":AE" & i & "<>""""),AD" & i & ":AE" & i & ")"

        ' Optional: compare calculated quantity (AF) with BOM quantity (AG)
        bomQty = ws.Range("AG" & i).Value
        xlsQty = ws.Range("AF" & i).Value

        ' Optional: visually highlight if BOM matches calculated quantity
        'If IsNumeric(bomQty) And IsNumeric(xlsQty) And bomQty = xlsQty Then
        '    With ws.Range("AF" & i)
        '        .Interior.Color = 13551615 ' Light fill color
        '        .Font.Color = -16383844    ' Dark green font
        '    End With
        'End If
    Next i

    ' Move cursor to the top of data
    ws.Range("A2").Select

End Sub

