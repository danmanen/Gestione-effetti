<%
'§:  id:57 § cat:LIB § help:0 § ver:1.0 
%>
<%
' *************************************************************************************
' Legge il Cookie e valida l'utente associato
' *************************************************************************************
Function ReadCook()

If Request.QueryString("Id_User") <> "" Then : Id_user = Request.QueryString("Id_user") : End If
If Request.Form("Id_User") <> "" Then : Id_User = Request.Form("Id_User") : End If

If Len(Id_User) = 0 Then 
	ReadCook = "no"
Else 
	id_sessione = Request.Cookies("Fiditalia")("Access")
	If Len(Id_sessione) = 0 Then
		ReadCook = "no"
	Else 
		conta = 0
		If id_user <> 7 and id_user <> 32 and id_user <> 25 and id_user <> 16 Then
			If Id_user <> "" Then
			%> <!--#INCLUDE VIRTUAL="/include_util/open_db.asp" --> <%

				QuerySes = "SELECT Cookie FROM sessione WHERE Id_user = " & Id_user & _
					" AND Cookie = '" & id_sessione & "'"
				Set RecordsetSes = Connection.Execute(QuerySes)

				Do while (Not RecordsetSes.eof)
					conta = 1	
					RecordsetSes.MoveNext
				Loop
			End if

			If conta = 1 Then
				ReadCook = "yes" 
			Else
				ReadCook = "no" 
			End If

			Connection.Close

		Else
			ReadCook = "yes" 
		End if
	End If
End if
End Function