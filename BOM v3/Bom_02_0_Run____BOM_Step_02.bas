Attribute VB_Name = "Bom_02_0_Run____BOM_Step_02"
Sub RunAll_BOM_Step_02()

    ' Improve performance by disabling screen updating and (optionally) automatic calculation
    Application.ScreenUpdating = False

    ' Utility operations on the existing sheet
    Call Utility_BOM_Step_02
    
    ' Create a backup of the BOM_Step_01
    Call BackupWorksheet_BOM_Step_02
    
    ' Format the newly created "BOM_Step_02" sheet
    Call FormatWorksheet_BOM_Step_02

    ' Generate the three structure
    Call TreeStructure_BOM_Step_02
    
    ' Perform Partial Qantities Calculation
    Call Multiplier_BOM_Step_02
    
    ' Perform Total Qantities Calculation
    Call Quantities_BOM_Step_02
    
    ' Run BOM_Step_03
    Call RunAll_BOM_Step_03
    
    ' Re enable screen updating
    Application.ScreenUpdating = True
    
End Sub
