VERSION 5.00
Begin {C62A69F0-16DC-11CE-9E98-00AA00574A4F} Form_04_MP_Overview 
   Caption         =   "Sheet View Option"
   ClientHeight    =   7920
   ClientLeft      =   120
   ClientTop       =   465
   ClientWidth     =   4560
   OleObjectBlob   =   "Form_04_MP_Overview.frx":0000
   StartUpPosition =   1  'CenterOwner
End
Attribute VB_Name = "Form_04_MP_Overview"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False

Private Sub UserForm_Initialize()
    ' Center the form in the Excel application window
    With Me
        .StartUpPosition = 0
        .left = Application.left + (0.5 * Application.width) - (0.5 * .width)
        .top = Application.top + (0.5 * Application.height) - (0.5 * .height)
    End With

    ' Disable the Apply button by default
    ApplyButton.Enabled = False
End Sub

Private Sub CheckBoxRollback_Click()
    ' Toggle all OptionButtons depending on the Rollback checkbox
    Dim ctrlName As Variant
    Dim enableState As Boolean
    Dim applyEnabled As Boolean

    enableState = Not CheckBoxRollback.Value       ' True = options enabled
    applyEnabled = Not enableState                 ' Rollback active = Apply enabled

    For Each ctrlName In Array( _
        "Option_Manufactured_Parts", "Option_SheetMetal_Parts", "Option_Folded_Parts", _
        "Option_Flat_Parts", "Option_Ordered_Tru_BOP", "Option_PART_Only", _
        "Option_Assemblies", "Option_Fabrications", "Option_ASSEMBLY_Only", "Option_Complete_MP")

        With Controls(ctrlName)
            .Value = False
            .Enabled = enableState
        End With
    Next ctrlName

    ApplyButton.Enabled = applyEnabled
End Sub

Private Sub ApplyButton_Click()
    ' Handle Apply logic: either Rollback or execute selected macro
    Me.Hide
    
    ' Riposiziona il focus su A2 del foglio attivo
    Range("A2").Select

    If CheckBoxRollback.Value = True Then
        Application.DisplayAlerts = False

        ' Rollback logic: delete BOM step sheets and restore Step_01
        Sheets("BOM_Step_01").Visible = True
        Sheets("BOP_Overview").Delete
        Sheets("MP_Overview").Delete
        Sheets("BOM_Step_03").Delete
        Sheets("BOM_Step_02").Delete
        Sheets("BOM_Step_01").Select
        Sheets("BOM_Step_01").Range("A2").Select

        Application.DisplayAlerts = True
    End If

    ' Macro execution based on selected option (currently commented)
    If Option_Manufactured_Parts.Value = True Then
        Sheet_Only_Manufactured_Parts
    ElseIf Option_SheetMetal_Parts.Value = True Then
        Sheet_Only_Sheetmetal_Parts
    ElseIf Option_Folded_Parts.Value = True Then
        Sheet_Only_Folded_Parts
    ElseIf Option_Flat_Parts.Value = True Then
        Sheet_Only_Flat_Parts
    ElseIf Option_Ordered_Tru_BOP.Value = True Then
        Sheet_Only_Thru_BOP_Parts
    ElseIf Option_PART_Only.Value = True Then
        Sheet_Component_Type_Part
    ElseIf Option_Assemblies.Value = True Then
        Sheet_Only_Assembly
    ElseIf Option_Fabrications.Value = True Then
        Sheet_Only_Fabrication
    ElseIf Option_Assemblies.Value = True Then
        Sheet_Only_Assembly
    ElseIf Option_ASSEMBLY_Only.Value = True Then
        Sheet_Component_Type_Assembly
    ElseIf Option_Complete_MP.Value = True Then
        Sheet_Full_MP
    End If

    Unload Me
End Sub

Private Sub CancelButton_Click()
    ' Close the form without doing anything
    Unload Me
End Sub

' Enable ApplyButton when any option is selected
Private Sub Option_Manufactured_Parts_Click(): EnableApply: End Sub
Private Sub Option_SheetMetal_Parts_Click(): EnableApply: End Sub
Private Sub Option_Folded_Parts_Click(): EnableApply: End Sub
Private Sub Option_Flat_Parts_Click(): EnableApply: End Sub
Private Sub Option_Ordered_Tru_BOP_Click(): EnableApply: End Sub
Private Sub Option_PART_Only_Click(): EnableApply: End Sub
Private Sub Option_Fabrications_Click(): EnableApply: End Sub
Private Sub Option_Assemblies_Click(): EnableApply: End Sub
Private Sub Option_ASSEMBLY_Only_Click(): EnableApply: End Sub
Private Sub Option_Complete_MP_Click(): EnableApply: End Sub

Private Sub EnableApply()
    ' This helper enables the Apply button when any option is clicked
    ApplyButton.Enabled = True
End Sub


