Attribute VB_Name = "Bom_03_0_Run____BOM_Step_03"
Sub RunAll_BOM_Step_03()

    ' Improve performance by disabling screen updating and (optionally) automatic calculation
    Application.ScreenUpdating = False
   
    ' Create a backup of the BOM_Step_01
    Call BackupWorksheet_BOM_Step_03
    
    ' Format the newly created "BOM_Step_02" sheet
    Call FormatWorksheet_BOM_Step_03

    ' Run RunAll_MP_Overview
    Call RunAll_MP_Overview
    
    ' Run RunAll_MP_Overview
    Call RunAll_BOP_Overview
    
    ' Hide the original BOM_Step_03 sheet
    Sheets("BOM_Step_03").Visible = xlSheetHidden
    
    ' Activate MP_Overview and select cell A2
    Sheets("MP_Overview").Activate
    Sheets("MP_Overview").Range("A2").Select
    
    ' Re enable screen updating
    Application.ScreenUpdating = True
    
End Sub
