VERSION 5.00
Begin {C62A69F0-16DC-11CE-9E98-00AA00574A4F} Form_01 
   Caption         =   "Sheet Options"
   ClientHeight    =   1815
   ClientLeft      =   120
   ClientTop       =   465
   ClientWidth     =   4560
   OleObjectBlob   =   "Form_01.frx":0000
   StartUpPosition =   1  'CenterOwner
End
Attribute VB_Name = "Form_01"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False

Private Sub UserForm_Initialize()

    With Me
        .StartUpPosition = 0
        .left = Application.left + (0.5 * Application.width) - (0.5 * .width)
        .top = Application.top + (0.5 * Application.height) - (0.5 * .height)
        .ApplyButton.Enabled = False
    End With

End Sub

Private Sub ApplyButton_Click()

    Me.Hide

    If Me.CheckBoxRollback.Value = True Then
        Application.DisplayAlerts = False

        Sheets("BOM").Visible = True
        Sheets("BOM_Step_01").Delete

        Application.DisplayAlerts = True

        Sheets("BOM").Activate
        Sheets("BOM").Range("A2").Select
    End If

    Unload Me

End Sub

Private Sub CheckBoxRollback_Click()

    Me.ApplyButton.Enabled = Me.CheckBoxRollback.Value
    
End Sub

Private Sub CancelButton_Click()

    Unload Me
    
End Sub

