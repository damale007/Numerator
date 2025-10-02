Option Strict Off
Option Explicit On
Imports VB = Microsoft.VisualBasic
Friend Class Form1
	Inherits System.Windows.Forms.Form
	Private Sub Command1_Click(ByVal eventSender As System.Object, ByVal eventArgs As System.EventArgs) Handles Command1.Click
		Dim maquinas, inicial, final, final2 As Single
		Dim variacion As Single
		Dim j, i, k As Short
		Dim Fnum As Short
		Dim maxcar, valor As Byte
		Dim fichero, cadena, cadena2 As String
		
		inicial = Val(Text1(0).Text)
		final = Val(Text1(1).Text)
		maquinas = Val(Text1(2).Text)
		maxcar = Len(Text1(1).Text)
		
        final = final + 1
        Dim resultado As Integer
		
		'UPGRADE_WARNING: Mod tiene un nuevo comportamiento. Haga clic aquí para obtener más información: 'ms-help://MS.VSCC.v90/dv_commoner/local/redirect.htm?keyword="9B7D5ADD-D8FE-4819-A36C-6DEDAF088CC7"'
		If (final - inicial) Mod maquinas <> 0 Then
            final2 = (Int((final - inicial) / maquinas) + 1) * maquinas + inicial
            resultado = MsgBox("Con los numeradores introducidos no se puede numerar hasta " & final & ". El númerado posible es: " & final2, MsgBoxStyle.OkCancel)
            If resultado = vbCancel Then Exit Sub
			final = final2
		End If
		
		Do 
			valor = MsgBoxResult.Yes
			fichero = ""
			'UPGRADE_WARNING: Filter tiene un nuevo comportamiento. Haga clic aquí para obtener más información: 'ms-help://MS.VSCC.v90/dv_commoner/local/redirect.htm?keyword="9B7D5ADD-D8FE-4819-A36C-6DEDAF088CC7"'
            SaveFileDialog1.Filter = "(*.txt)|*.txt"
            SaveFileDialog1.ShowDialog()
            fichero = SaveFileDialog1.FileName
			'UPGRADE_WARNING: Dir tiene un nuevo comportamiento. Haga clic aquí para obtener más información: 'ms-help://MS.VSCC.v90/dv_commoner/local/redirect.htm?keyword="9B7D5ADD-D8FE-4819-A36C-6DEDAF088CC7"'
			If Len(Dir(fichero)) > 0 Then valor = MsgBox("El fichero ya existe, ¿desea sobreescribirlo?", MsgBoxStyle.YesNo, "Atención")
		Loop Until valor = MsgBoxResult.Yes
		
		If fichero = ".txt" Then Exit Sub
		
		Fnum = FreeFile
		FileOpen(Fnum, fichero, OpenMode.Output)
		
		variacion = ((final - inicial) / maquinas)
		
		cadena = ""
		For j = 0 To maquinas - 1
			cadena = cadena & "Fnum" & j
			If j < maquinas - 1 Then cadena = cadena & ","
		Next j
		PrintLine(Fnum, cadena)

        If ComboBox1.Text = "Números alternativos 1, 50    2, 51    3, 52" Then
            For i = 0 To variacion - 1
                cadena = ""
                For j = 0 To maquinas - 1
                    cadena2 = Str(inicial + j * variacion + i)
                    If Check1.CheckState = System.Windows.Forms.CheckState.Checked Then
                        For k = Len(cadena2) To maxcar
                            cadena = cadena & "0"
                        Next k
                    End If

                    cadena = cadena & VB.Right(cadena2, Len(cadena2) - 1)
                    If j < maquinas - 1 Then cadena = cadena & ","
                Next j
                PrintLine(Fnum, cadena)
            Next i
        Else
            Dim voy As Integer

            voy = inicial
            For j = 0 To variacion - 1
                cadena = ""
                For i = 0 To maquinas - 1
                    cadena2 = Str(voy)
                    voy += 1
                    If Check1.CheckState = System.Windows.Forms.CheckState.Checked Then
                        For k = Len(cadena2) To maxcar
                            cadena = cadena & "0"
                        Next k
                    End If

                    cadena = cadena & VB.Right(cadena2, Len(cadena2) - 1)
                    If i < maquinas - 1 Then cadena = cadena & ","
                Next i
                PrintLine(Fnum, cadena)
            Next j
        End If

        FileClose(Fnum)

        MsgBox("Fichero generado correctamente", , "O.k.")
        Me.Close()

    End Sub

    Private Sub Form1_Load(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles MyBase.Load
        ComboBox1.SelectedIndex = 0
        ComboBox1.Text = "Números alternativos 1, 50    2, 51    3, 52"
    End Sub
End Class