Attribute VB_Name = "Bom_06_1_Backup"
Sub BackupWorksheet_BOP_Overview()

    ' Stop if the backup sheet already exists
    If SheetExists("BOP_Overview") Then
        MsgBox "Sheet 'MP_Overview' already exists. Please delete or rename it before running the backup.", vbExclamation
        Exit Sub
    End If

    ' Copy the BOM_Step_03 sheet to the end of the workbook
    Sheets("BOM_Step_03").Copy After:=Sheets(Sheets.Count)

    ' Rename the new copy to "MP_Overview"
    Sheets(Sheets.Count).Name = "BOP_Overview"

    ' Get reference to the newly copied sheet
    Dim ws As Worksheet
    Set ws = Sheets("BOP_Overview")

    ' Remove any filters from the first row
    If ws.AutoFilterMode Then ws.AutoFilterMode = False

    ' Hide the original BOM_Step_03 sheet
    'Sheets("BOM_Step_03").Visible = xlSheetHidden

    ' Optional: short pause to ensure operations complete
    Application.Wait Now + TimeValue("0:00:01")

End Sub

Function SheetExists(sheetName As String) As Boolean
    On Error Resume Next
    SheetExists = Not Worksheets(sheetName) Is Nothing
    On Error GoTo 0
End Function
