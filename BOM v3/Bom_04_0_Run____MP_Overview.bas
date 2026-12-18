Attribute VB_Name = "Bom_04_0_Run____MP_Overview"
Sub RunAll_MP_Overview()

    ' Improve performance by disabling screen updating and (optionally) automatic calculation
    Application.ScreenUpdating = False
   
    ' Create a backup of the BOM_Step_01
    Call BackupWorksheet_MP_Overview
    
    ' Format the newly created "BOM_Step_02" sheet
    Call FormatWorksheet_MP_Overview

    ' Add Buttons
    Call Buttons_MP_Overview
       
    ' Re enable screen updating
    Application.ScreenUpdating = True
    
End Sub
