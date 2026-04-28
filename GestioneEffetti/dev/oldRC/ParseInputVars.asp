<%
'§:  id:188 § cat:CODE § help:0 § ver:1.1 
%>
<%

' -------------------------- CreateGetPostVars ------------------------------
' crea per ogni variabile nelle collection Form (POST) e QueryString (GET)
' una variabile con lo stesso nome e valore nel namespace globale.
'
' inoltre sostituisce i <CR><LF> (0x13,0x10) nelle variabili con una stringa 
' contenente ".." .
' Questo perche' l'AS400 considera <CR><LF> come un codice
' controllo o qualcosa del genre e tende a crashare brutalmente.

Sub CreateGetPostVars
	NL = "" & Chr(13) & "" & Chr(10)
	cNL = ".."
	For Each Key In Request.QueryString
		Execute " " & Key & "=""" & Replace (Request.QueryString(Key),NL,cNL) & """" 
	Next
	For Each Key In Request.Form
		Execute " " & Key & "=""" & Replace (Request.Form(Key),NL,cNL) & """" 
	Next
End Sub