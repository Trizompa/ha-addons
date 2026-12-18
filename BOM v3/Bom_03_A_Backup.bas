Attribute VB_Name = "Bom_03_A_Backup"
Sub BackupWorksheet_BOM_Step_03()
    ' Stop if the backup sheet already exists
    If SheetExists("BOM_Step_03") Then
        MsgBox "Sheet 'BOM_Step_03' already exists. Please delete or rename it before running the backup.", vbExclamation
        Exit Sub
    End If

    ' Create a new worksheet after the last sheet and rename it
    Dim newSheet As Worksheet
    Set newSheet = Sheets.Add(After:=Sheets(Sheets.Count))
    newSheet.Name = "BOM_Step_03"

    ' Copy all content from BOM_Step_02
    Sheets("BOM_Step_02").Cells.Copy

    ' Paste only values and formatting into BOM_Step_03
    With newSheet
        .Cells.PasteSpecial Paste:=xlPasteValues
        .Cells.PasteSpecial Paste:=xlPasteFormats
    End With

    ' Hide the original BOM sheet
    Sheets("BOM_Step_02").Visible = xlSheetHidden

    ' Optional: short pause to ensure operations complete
    Application.Wait Now + TimeValue("0:00:01")

    Application.CutCopyMode = False
End Sub

' Helper function to check if a sheet exists
Function SheetExists(sheetName As String) As Boolean
    Dim ws As Worksheet
    On Error Resume Next
    Set ws = ThisWorkbook.Sheets(sheetName)
    SheetExists = Not ws Is Nothing
    On Error GoTo 0
End Function



