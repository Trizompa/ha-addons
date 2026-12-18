Attribute VB_Name = "Bom_01_A_Backup"
Sub BackupWorksheet_BOM_Step_01()

    ' Stop if the backup sheet already exists
    If SheetExists("BOM_Step_01") Then
        MsgBox "Sheet 'BOM_Step_01' already exists. Please delete or rename it before running the backup.", vbExclamation
        Exit Sub
    End If

    ' Copy the BOM sheet to the end of the workbook
    Sheets("BOM").Copy After:=Sheets(Sheets.Count)

    ' Rename the new copy to "BOM_Step_01"
    Sheets(Sheets.Count).Name = "BOM_Step_01"

    ' Hide the original BOM sheet
    Sheets("BOM").Visible = xlSheetHidden

    ' Optional: short pause to ensure operations complete
    Application.Wait Now + TimeValue("0:00:01")

End Sub

Function SheetExists(sheetName As String) As Boolean

    On Error Resume Next
    SheetExists = Not Worksheets(sheetName) Is Nothing
    On Error GoTo 0
    
End Function
