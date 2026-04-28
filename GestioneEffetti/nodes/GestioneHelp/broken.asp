<%
'§: id:152 § help:1 § cat:PAGE § ver:1.0
'*******************************************************
'*******************************************************
'  Id_User |
'*******************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% DBopen %>
<% ImportGetPostVars %>

<%
BlanksPerLevel = 3

Sub SpitBlanks(level)
	s = String(level*BlanksPerLevel," ")
	Response.Write(s)
End Sub

Sub OutBroken
	Set i = DBc.Execute("GetBadPages",,adCmdStoredProc)
	
	'Il recordset non e' in grado di fornire il numero di record
	'(CountRecords = -1), quindi questo e' l'unico modo per contarli
	Do While Not i.EOF 

		SpitBlanks(1)
		%><%=i("parent")%>\<%=i("name")%><br><%
		
		i.MoveNext
	Loop

End Sub
%>

<h3>Pagine con header non valido o mancante</h3>
<pre><% outBroken %></pre>

<% DBclose %>