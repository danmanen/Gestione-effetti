<%
'§: id:155 § help:1 § cat:PAGE § ver:1.0
'*******************************************************
'*******************************************************
'  Id_User | FreeNum |
'*******************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% DBopen %>
<% ImportGetPostVars %>

<%
BlanksPerLevel = 3
If FreeNum = "" Then FreeNum = 5

Sub SpitBlanks(level)
	s = String(level*BlanksPerLevel," ")
	Response.Write(s)
End Sub

Sub OutLiberi
	Set i = DBc.Execute("EXEC GetFreeIds " & FreeNum )
	
	Do While Not i.EOF 

		SpitBlanks(1)
		%>[<%=i("id")%>]<br><%
			
		i.MoveNext
	Loop
End Sub
%>

<h3>Id liberi per l'assegnamento</h3>
<form action="liberi.asp" method="POST">
	<input type=hidden name=id_user value=<%=id_user%>>
	Ricerca <input type=text name=FreeNum value=<%=FreeNum%> size=3 maxlength=3> Id liberi&nbsp;&nbsp;
	<input type=submit value="Esegui">
</form>

<pre><% outLiberi %></pre>


<% DBclose %>