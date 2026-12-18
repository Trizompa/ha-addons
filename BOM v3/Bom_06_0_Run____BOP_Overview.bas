Attribute VB_Name = "Bom_06_0_Run____BOP_Overview"
Sub RunAll_BOP_Overview()

    ' Improve performance by disabling screen updating and (optionally) automatic calculation
    Application.ScreenUpdating = False
   
    ' Create a backup of the BOM_Step_01
    Call BackupWorksheet_BOP_Overview
    
    ' Format the newly created "BOM_Step_02" sheet
    Call FormatWorksheet_BOP_Overview

    ' Add Buttons
    Call Buttons_BOP_Overview
       
    ' Re enable screen updating
    Application.ScreenUpdating = True
    
End Sub
