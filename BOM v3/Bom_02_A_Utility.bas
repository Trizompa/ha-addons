Attribute VB_Name = "Bom_02_A_Utility"
Sub Utility_BOM_Step_02()

    ' Improve performance by disabling screen updating and (optionally) automatic calculation
    'Application.ScreenUpdating = False
    ' Application.Calculation = xlCalculationManual ' <- optional, use with caution

    ' Remove any active autofilters on the sheet
    If ActiveSheet.AutoFilterMode Then
        ActiveSheet.AutoFilterMode = False
    End If
    
    ' Add AutoFilter on columns A to O
    Range("A1:O1").AutoFilter
    
    ' Autofit the "Part Number" column (column B)
    With ActiveSheet.Columns("B:B")
        .EntireColumn.AutoFit
    End With

    ' Select cell A2 (optional, for user focus only)
    ActiveSheet.Range("A2").Select
    
    Call Buttons_BOM_Step_01

End Sub

