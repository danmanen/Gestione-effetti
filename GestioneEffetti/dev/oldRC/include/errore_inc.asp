<%
'§:  id:181 § cat:CODE § help:0 § ver:1.1 
%>
<p><br>
<h2 align=center><font color=white>
<a href=default.asp>
<%
ErrC = request.querystring("ErrC")

Select Case ErrC
	Case "-013"
		%>
		Error Code: -013<br>Chiave Inesistente, record non trovato
		<%
	Case "-014"
		%>
		Error Code: -014<br>Chiave duplicata
		<%
	Case "-015"
		%>
		Error Code: -015<br>Funzione non trovata
		<%
End Select
%>	
</a></font></h2>
<p><br>
