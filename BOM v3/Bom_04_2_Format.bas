Attribute VB_Name = "Bom_04_2_Format"
Sub FormatWorksheet_MP_Overview()

    Dim ws As Worksheet
    Dim i As Long
    Dim lastRow As Long
    Dim Thickness As String
    Dim truncatedValue As String
    Dim DotPosition As Integer
    Dim ComponentType As String
    Dim BOPMaterials As Variant
    Dim Reference As String
    Dim Material As String
    Dim j As Integer

    ' Set the worksheet
    Set ws = ActiveWorkbook.Sheets("MP_Overview")

    ' Delete rows where column A contains "-"
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    For i = lastRow To 2 Step -1
        If Trim(ws.Cells(i, "A").Value) = "-" Then ws.Rows(i).Delete
    Next i

    ' Recalculate lastRow after clean-up
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row

    ' Remove duplicates based on column Q
    ws.Range("A2:Q" & lastRow).RemoveDuplicates Columns:=17, header:=xlNo

    ' Delete column D (BOP quantities)
    ws.Columns("D:D").Delete Shift:=xlToLeft

    ' Clear the background color of cell C1
    With ws.Range("C1").Interior
        .Pattern = xlNone
        .TintAndShade = 0
        .PatternTintAndShade = 0
    End With

    ' Truncate values in column G to 1 decimal place (no rounding)
    For i = 2 To lastRow
        If Not IsEmpty(ws.Cells(i, "G").Value) Then
            Thickness = CStr(ws.Cells(i, "G").Value)
            DotPosition = InStr(Thickness, ".")
            If DotPosition > 0 Then
                truncatedValue = left(Thickness, DotPosition) & Mid(Thickness, DotPosition + 1, 1)
                ws.Cells(i, "G").Value = truncatedValue
            End If
        End If
    Next i

    ' Clear "Material" field (column F) if Component Type (column M) is "Assembly"
    For i = 2 To lastRow
        ComponentType = ws.Range("M" & i).Value
        If ComponentType = "Assembly" Then
            ws.Range("F" & i).Value = ""
        End If
    Next i
    
    ' Clear field in column I if it contains "-"
    For i = 2 To lastRow
        If Trim(ws.Range("I" & i).Value) = "-" Then
            ws.Range("I" & i).Value = ""
        End If
    Next i

    ' Check "Ordered Thru BOP" Parts and set IN2PLASTICS in column K
    BOPMaterials = Array("PE1", "PE3", "PE5", "ACET", "RUBB", "EPDM", "PERSP", "POLY", "PVC", "ABS", "NYL", "PA6", "BZP", "PTFE")

    For i = 2 To lastRow
        Material = ws.Range("F" & i).Value
        Reference = ws.Range("E" & i).Value

        For j = LBound(BOPMaterials) To UBound(BOPMaterials)
            If InStr(Material, BOPMaterials(j)) > 0 Then
                If InStr(Reference, "Ordered Thru BOP") = 0 Then
                    If Reference <> "" Then
                        Reference = Reference & " - "
                    End If
                    Reference = Reference & "Ordered Thru BOP"
                    ws.Range("E" & i).Value = Reference
                End If

                ws.Range("K" & i).Value = "IN2PLASTICS"
                Exit For
            End If
        Next j
    Next i
    
    ' Apply AutoFilter on row 1 from column A to N
    If Not ws.AutoFilterMode Then
        ws.Range("A1:N1").AutoFilter
    End If
    
    ' Resize columns Q and R
    ws.Columns("Q").ColumnWidth = 1
    ws.Columns("R").ColumnWidth = 20
    ws.Columns("E").AutoFit
    ws.Columns("K").AutoFit
    
     ' Return focus to cell A2
    ws.Range("A2").Select

End Sub

