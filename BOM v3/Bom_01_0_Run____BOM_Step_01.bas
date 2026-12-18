Attribute VB_Name = "Bom_01_0_Run____BOM_Step_01"
Sub RunAll_BOM_Step_01()

    ' Improve performance by disabling screen updating and (optionally) automatic calculation
    Application.ScreenUpdating = False

    ' Create a backup of the BOM sheet
    Call BackupWorksheet_BOM_Step_01
    
    ' Format the newly created "BOM_Step_01" sheet
    Call FormatWorksheet_BOM_Step_01

    ' Perform data consistency checks
    Call DataConsistancyCheck_BOM_Step_01
    
    ' Add Buttons
    Call Buttons_BOM_Step_01
    
    ' Re enable screen updating
    Application.ScreenUpdating = True
    
End Sub
