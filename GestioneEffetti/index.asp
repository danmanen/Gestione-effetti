<%
'§:  id:166 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
'*********************************************************************
' Id_User | 
'*********************************************************************
' NODE_TO: DIST_LIST |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<%
'ImportGetPostVars
Id_User = 32
Org = 101
IdUra = 138
%>
<h1>Sistema Effetti</h1>
<h3>Home Page Temporeanea</h3>
<ul>
	<li><a href="/nodes/xt_nodeEnter.asp?ID__=<%=Id_User%>&TO__=DIST_ACC_GEST&FW__Org=<%=Org%>&FW__IdUra=<%=IdUra%>">Gestione distinte di accompagnamento (URA)</a></li>
	<li><a href="/nodes/xt_nodeEnter.asp?ID__=<%=Id_User%>&TO__=DIST_PRES_GEST&FW__Org=<%=Org%>&FW__IdUra=<%=IdUra%>">Gestione distinte di presentazione (INC+ESI+URA)</a></li>
	<li><a href="/nodes/xt_nodeEnter.asp?ID__=<%=Id_User%>&TO__=CONS_PORTAFOGLIO&FW__Org=<%=Org%>&FW__IdUra=<%=IdUra%>">Consultazione portafoglio cliente (INC+URA)</a></li>
</ul>

