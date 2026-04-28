<%
'§:  id:188 § cat:CODE § help:0 § ver:1.1 
%>
<%
' sostituisce i <CR><LF> nelle variabili con una stringa 
' contenente ".." .
' Questo perche' l'AS400 considera <CR><LF> come un codice
' controllo e tende a crashare brutalmente.

NL = "" & Chr(13) & "" & Chr(10)
cNL = ".."

'Inoltre e' possibile fare in modo che questa routine sostituisca 
'automaticamente (') con ('') in modo che se le variabili dovranno essere 
'utilizzate come stringhe SQL non diano errori.
'Per fare cio' prima di includere questo file e' necessario definire
'PARSE_INPUT_VARS_WITH_SQL_FILTER = 1

Set QS = Request.QueryString
For Each Key In QS 
	PARSE_INPUT_val = QS(Key)
	If PARSE_INPUT_VARS_WITH_SQL_FILTER = 1 Then
		PARSE_INPUT_val = Replace (PARSE_INPUT_val,"'","''")
	End If
	val = Replace(PARSE_INPUT_val,NL,cNL)
	'Response.Write("--" & Key & "--" & PARSE_INPUT_val & "<br>")
	Execute " " & Key & "=""" & PARSE_INPUT_val & """" 
Next
Set FRM = Request.Form
For Each Key In FRM 
	PARSE_INPUT_val = FRM(Key)
	If PARSE_INPUT_VARS_WITH_SQL_FILTER = 1 Then
		PARSE_INPUT_val = Replace (PARSE_INPUT_val,"'","''")
	End If
	PARSE_INPUT_val = Replace(PARSE_INPUT_val,NL,cNL)
	Execute " " & Key & "=""" & PARSE_INPUT_val & """" 
Next
%>