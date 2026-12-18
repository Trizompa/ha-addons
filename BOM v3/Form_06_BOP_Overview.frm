VERSION 5.00
Begin {C62A69F0-16DC-11CE-9E98-00AA00574A4F} Form_06_BOP_Overview 
   Caption         =   "UserForm1"
   ClientHeight    =   1815
   ClientLeft      =   120
   ClientTop       =   465
   ClientWidth     =   4560
   OleObjectBlob   =   "Form_06_BOP_Overview.frx":0000
   StartUpPosition =   1  'CenterOwner
End
Attribute VB_Name = "Form_06_BOP_Overview"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False

Private Sub UserForm_Initialize()

    With Me
        .StartUpPosition = 0
        .left = Application.left + (0.5 * Application.width) - (0.5 * .width)
        .top = Application.top + (0.5 * Application.height) - (0.5 * .height)
    End With
    
    Form_06_BOP_Overview.ApplyButton.Enabled = False

End Sub
Private Sub ApplyButton_Click()

Form_06_BOP_Overview.Hide

If Form_06_BOP_Overview.CheckBoxRollback.Value = True Then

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
    
End If

Unload Form_06_BOP_Overview

End Sub

Private Sub CheckBoxRollback_Click()

    If Form_06_BOP_Overview.CheckBoxRollback.Value = True Then
        Form_06_BOP_Overview.ApplyButton.Enabled = True
    Else
        Form_06_BOP_Overview.ApplyButton.Enabled = False
    End If
    
End Sub
Private Sub CancelButton_Click()

Unload Form_06_BOP_Overview

End Sub

