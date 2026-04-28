<%
Dim NSR_DBc
Dim NSR_DBc_s

Sub NSR_DBopen
	'
	' Apre il database soltanto se non e' gia' stato aperto, in modo da aumentare
	' l'efficenza
	'
	If IsEmpty(NSR_DBc) Then
		Set NSR_DBc = Server.CreateObject("ADODB.Connection")
		NSR_DBc.Open "Provider=SQLOLEDB;Data Source=MIMBASV195;Initial Catalog=DBRecupero;User ID=User_DBRecupero;Password=TFidiDBRecupero02;"	
	End If
End Sub

Sub NSR_DBclose
	NSR_DBc.Close
	Set NSR_DBc = Nothing
	NSR_DBc = Empty
End Sub

Function ReadNomeAddettoNSR(idUser)
	if len(trim(idUser)) > 0 then
		sSQL = "SELECT rtrim(Nome) + ' ' + rtrim(Cognome) as FullName FROM [Utente] WHERE [Id_Addetto] = '" & idUser & "'"
		Set rsAddetto = NSR_DBc.Execute(sSQL)
		if not rsAddetto.eof then
			ReadNomeAddettoNSR = rsAddetto("FullName") & " (" & idUser & ")"
		else
			ReadNomeAddettoNSR = " "
		end if
		rsAddetto.Close()
	else
		ReadNomeAddettoNSR = " "
	end if
End Function
%>

