VERSION 5.00
Object = "{F9043C88-F6F2-101A-A3C9-08002B2F49FB}#1.2#0"; "comdlg32.ocx"
Begin VB.Form Form1 
   Caption         =   "Numerator v1.2"
   ClientHeight    =   2925
   ClientLeft      =   60
   ClientTop       =   450
   ClientWidth     =   3915
   LinkTopic       =   "Form1"
   ScaleHeight     =   2925
   ScaleWidth      =   3915
   StartUpPosition =   3  'Windows Default
   Begin VB.CheckBox Check1 
      Caption         =   "Check1"
      Height          =   255
      Left            =   480
      TabIndex        =   7
      Top             =   1800
      Value           =   1  'Checked
      Width           =   255
   End
   Begin MSComDlg.CommonDialog CommonDialog1 
      Left            =   3120
      Top             =   1800
      _ExtentX        =   847
      _ExtentY        =   847
      _Version        =   393216
   End
   Begin VB.CommandButton Command1 
      Caption         =   "Generar fichero de numerado"
      Height          =   375
      Left            =   120
      TabIndex        =   6
      Top             =   2280
      Width           =   3375
   End
   Begin VB.TextBox Text1 
      Height          =   285
      Index           =   2
      Left            =   1320
      TabIndex        =   2
      Top             =   1320
      Width           =   2175
   End
   Begin VB.TextBox Text1 
      Height          =   285
      Index           =   1
      Left            =   1320
      TabIndex        =   1
      Top             =   840
      Width           =   2175
   End
   Begin VB.TextBox Text1 
      Height          =   285
      Index           =   0
      Left            =   1320
      TabIndex        =   0
      Top             =   360
      Width           =   2175
   End
   Begin VB.Label Label2 
      Caption         =   "Rellenar con ceros"
      Height          =   255
      Left            =   720
      TabIndex        =   8
      Top             =   1800
      Width           =   2295
   End
   Begin VB.Label Label1 
      Alignment       =   1  'Right Justify
      Caption         =   "Numeradores:;"
      Height          =   375
      Index           =   2
      Left            =   120
      TabIndex        =   5
      Top             =   1320
      Width           =   1095
   End
   Begin VB.Label Label1 
      Alignment       =   1  'Right Justify
      Caption         =   "N.º Final:"
      Height          =   375
      Index           =   1
      Left            =   120
      TabIndex        =   4
      Top             =   840
      Width           =   1095
   End
   Begin VB.Label Label1 
      Alignment       =   1  'Right Justify
      Caption         =   "N.º Inicial:"
      Height          =   375
      Index           =   0
      Left            =   120
      TabIndex        =   3
      Top             =   360
      Width           =   1095
   End
End
Attribute VB_Name = "Form1"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False
Private Sub Command1_Click()
Dim inicial As Single, final As Single, maquinas As Single, final2 As Single
Dim variacion As Single
Dim i As Integer, j As Integer, k As Integer
Dim Fnum As Integer, maxcar As Byte, valor As Byte
Dim cadena As String, fichero As String, cadena2 As String

  inicial = Val(Text1(0).Text)
  final = Val(Text1(1).Text)
  maquinas = Val(Text1(2).Text)
  maxcar = Len(Text1(1).Text)
  
  final = final + 1
  
  If (final - inicial) Mod maquinas <> 0 Then
     final2 = (Int((final - inicial) / maquinas) + 1) * maquinas
     MsgBox ("Con los numeradores introducidos no se puede numerar hasta " & final & ". El númerado posible es: " & final2)
     final = final2
  End If
  
  Do
    valor = vbYes
    fichero = ""
    CommonDialog1.Filter = "*.txt"
    CommonDialog1.ShowSave
    fichero = CommonDialog1.FileName & ".txt"
    If Len(Dir$(fichero)) > 0 Then valor = MsgBox("El fichero ya existe, ¿desea sobreescribirlo?", vbYesNo, "Atención")
  Loop Until valor = vbYes
  
  If fichero = ".txt" Then Exit Sub
  
  Fnum = FreeFile
  Open fichero For Output As #Fnum
  
  variacion = ((final - inicial) / maquinas)
  
  cadena = ""
  For j = 0 To maquinas - 1
     cadena = cadena & "Fnum" & j
     If j < maquinas - 1 Then cadena = cadena & ","
  Next j
      Print #Fnum, cadena
  
  For i = 0 To variacion - 1
    cadena = ""
    For j = 0 To maquinas - 1
      cadena2 = Str(inicial + j * variacion + i)
      If Check1.Value = Checked Then
         For k = Len(cadena2) To maxcar
            cadena = cadena & "0"
         Next k
      End If
      
      cadena = cadena & Right$(cadena2, Len(cadena2) - 1)
      If j < maquinas - 1 Then cadena = cadena & ","
    Next j
      Print #Fnum, cadena
  Next i
  
  Close #Fnum
  
  MsgBox "Fichero generado correctamente", , "O.k."
  Unload Me
  
End Sub
