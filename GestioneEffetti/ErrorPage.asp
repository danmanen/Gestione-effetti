 <%
'§:  id:164 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
'*********************************************************************
' Id_User | Rc1 | Rc2 | Url | RetCode |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars
%>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<body>

<table width="100%">
	<tr>
		<td bgcolor="#FF7F01">
			<font color="white"><H1 align=center>Errore !</H1></font>
		</td>
	</tr>
</table>
<b>
Si e' verificato un errore interno del sistema.<BR>
Si prega di prendere nota delle informazioni riportate di seguito e di contattare l'Help Desk.
</b>
<p>
<hr noshade color="white">
<table width="100%">
	<tr>
		<td bgcolor="#FF7F01">
			<font color="white">
			Pagina in errore: <%=Url%><br>
			<%
			If RetCode = "" Then 
				%>
				RC1 = <%=Rc1%><br>
				RC2 = <%=Rc2%><br>
				<%
				sMessage = "Errore di comunicazione"
			Else
				%>Return Code = <%=RetCode%><br><%
			End If 
			%>
			Messaggio = <%=sMessage%><br>
			Timestamp = <%=CStr(Now())%><br>
			</font>
		</td>
	</tr>
</table>


</body>
</html>