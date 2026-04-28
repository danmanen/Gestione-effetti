<%@ language="VBScript" %>
<STYLE>
A {
	color : White;
}

A:hover {
	color : Yellow;
}

BODY {
	background-color : #0033CC;
	font-family : Arial, Helvetica, sans-serif;
	color : White;
	font : 10pt;
}
TABLE {
	border : 1px outset White;
	padding : 5px;
}
TD {
	padding : 5px;
}
</STYLE>
<!--#include VIRTUAL="/lib_Globals.asp"-->
<!--#include VIRTUAL="/lib_DB.asp"-->
<!--#include VIRTUAL="/lib_APPC.asp"-->

<%
'DBopen

'Set rs = DBc.Execute("SELECT * FROM utente")
'Do While Not rs.EOF
'	Response.Write (rs("nome") & " - " & rs("email") & "<br>")
'	rs.MoveNext
'Loop
'
'DBclose

APPCOpen
APPCSend "S","GIVERAGIONESOCIALE",30
APPCRecv "nome"
APPCClose

Response.Write(nome & " <br><br>")

%><TABLE><%

APPCOpen
APPCSend "M","GIVEENTIESTERNI"
Do While Not APPCLoop.atEnd 
	APPCRecv "IdE","RagSoc"
	%><TR><TD>[<%=IdE%>]</TD><TD>[<%=RagSoc%>]</TD><br><%
Loop
APPCClose

%></TABLE><%


%>