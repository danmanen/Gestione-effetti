 <%
'§:  id:71 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' RICERCATRASSATO         S  01  01  20010626
' RICERCATRASGEN          S  01  01  20010626
'*********************************************************************
' Id_User | Org | IdUra | sQuery | Pos |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC_test.asp"-->
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>

<body>

<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<%
Select Case pos
Case "I" : sSQLQuery = sQuery & "%"
Case "C" : sSQLQuery = "%" & sQuery & "%"
Case "F" : sSQLQuery = "%" & sQuery
End Select 

isInc = (getUfficio(Org,IdUra)="INC")

APPCopen 
If isInc Then 
	APPCsend "M","RICERCATRASGEN" , sSQLQuery               'INC
Else 
	APPCsend "M","RICERCATRASSATO", sSQLQuery, Org, IdUra   'ESI + URA
End If 
If APPCloop.atEnd Then 
	APPCclose
	%>
	<script>location.href="ricerca.asp?Id_User=<%=Id_User%>&Org=<%=Org%>&IdUra=<%=IdUra%><%
	                     %>&oldSQuery=<%=sQuery%>&oldPos=<%=Pos%>&sType=0&sResult=1";</script>
	<%
Else 	
	%>
	<h2>Ricerca Trassati</h2>	

	<table class="lista">
	<thead>
		<tr class="ttl">
			<th colspan="2">Risultati della ricerca</th>
		</tr>
		<col class="fTxt"><col class="fTxt">
		<tr class="hdr">
			<td nowrap>Nome</td>
			<td nowrap>Residenza</td>
		</tr>
	</thead>			
	<%
	Do While Not APPCloop.atEnd
		If isInc Then 
			APPCrecv "tOrg","tId","tNome","tVia","tCap","tLoc","tCom","tProv"
		Else
			APPCrecv "tId","tNome","tVia","tCap","tLoc","tCom","tProv"
			tOrg = Org
		End If			
		%>
		<tr> 
			<td><a href="trassatoEffetti.asp?<%=PackIdInfo%>&IdTrass=<%=tId%>&OrgTrass=<%=tOrg%>"><%=tNome%></a></td>
			<td><%=tVia%>,&nbsp;<%=tCap%>&nbsp;<%=tLoc%>&nbsp;(<%=tCom%>),&nbsp;<%=tProv%></td>
		</tr>		
		<%
	Loop 
	%>
	</table>
	<%
	APPCclose
End If
%>

<% ReturnUrl = "ricerca.asp?" & PackIdInfo & "&oldSQuery=" & sQuery & "&oldPos=" & Pos & "&sType=0" %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>


