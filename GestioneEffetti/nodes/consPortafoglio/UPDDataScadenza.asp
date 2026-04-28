<%
'§:  id:269 § cat:PAGE § help:1 § ver:1.5 
'*********************************************************************
' EXISTCONTRATTO             S  06  01  20010912
' GIVECONTRATTO              S  06  01  20010912
' GIVEDATICONTRATTO          S  06  01  20010912
' GIVEEFFETTICONTRATTO       M  06  01  20010912
' GIVEUFFICI                 M  06  01  20010914
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdc | 
' Message | OpCount | TotCount |
'*********************************************************************
' NODE : POSIZIONE |
' NODE_TO : EFF_SET_RESO | EFF_SET_STORNATO | EFF_STORNO_CONTRATTO | 
'           CONT_TITOLARITA | CODA | CODA_DEL_EFF | EFF_SET_BANCA |
'           EFF_CLEAR_STORNATO | 
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>

<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script src="/lib/lib_script_common.js" DEFER ></script>
<!--#include virtual="/components/selbox.asp"-->

<%
APPCopen

APPCsend "S","GIVECONTRATTO", coOrg, coTPro, coIdC
APPCrecv "ccliId","ccliNome","cOrg","cIdUra","cisPro"

eUffRespNome = GetNomeUfficio(cOrg,cIdUra,"Descrizione ufficio non disponibile (" & cOrg & " / " & cIdUra & ")")

If getUfficio(Org,IdUra) <> "INC" And (Int(cOrg) <> Int(Org) Or Int(cIdUra) <> Int(IdUra)) Then 
	APPCclose
	%><script>location.href="/nodes/xt_nodeExit.asp?Id_User=<%=Id_User%>&RE__searchResult=<%=12%>"</script><%
	Response.End  	                                  
Else
	%>
	<h2>Data Scadenza</h2>
	<h4><%=coOrg%>&nbsp;<%=coTPro%>&nbsp;<%=coIdC%>&nbsp;<%=ccliNome%></h4>
	<!--#include virtual="/components/alert.asp"-->
	<%

APPCsend "S","GIVEEFFETTO", eOrg,eTPro,eIdC,eIdV

'Response.Write("GIVEEFFETTO$" & eOrg & "$" & eTPro & "$" & eIdC & "$" & eIdV & "$")

APPCrecv null,null,null,null,null,null,null,null,null,null,"edataScad"

%>
<br>
<form name="trassato" action="UPDDataScadenza_xt.asp" class="autoform">
<input type="hidden" name="coOrg" value="<%=coOrg%>">
<input type="hidden" name="coTPro" value="<%=coTPro%>">
<input type="hidden" name="coIdC" value="<%=coIdC%>">
<input type="hidden" name="eIdV" value="<%=eIdV%>">
<input type="hidden" name="Id_User" value="<%=Id_User%>">
<input type="hidden" name="IdUra" value="<%=IdUra%>">


<table class="riepilogo">
	<col class="t"><col><col class="t"><col class="t"><col><col>
	<th colspan="6">Data Scadenza</th>
	<tr>
		<td nowrap class="t">Data Scadenza</td>
		<td nowrap colspan="5"><input text  class="in" val="dat" name="DataScad" value="<%=sistemaData(edataScad)%>" size="10"> </td>
	</tr>
</table>

<br>
<table>
	<tr align="center">
		<td><input type="submit" value="MODIFICA DATA SCADENZA"></td>
	</tr>
</table>
<%
APPCclose
%>
<!--#include virtual="/components/toolbox.asp"-->
</body>
</html>

<%
end if
%>