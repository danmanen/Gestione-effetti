<%
'§:  id:128 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA             S  06  01  20010904
' GIVEEFFETTIINDISTINTA    M  06  01  20010904
' EXISTUFFICIO             S  06  01  20011002
' GIVEDATIUFFICIO          S  06  01  20011002
'*********************************************************************
' Id_User | Org | IdUra | IdDist |
'*********************************************************************
%>
<% Response.Expires = -1 %>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% 
Server.ScriptTimeOut = gLongTimeout

ImportGetPostVars 
%>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script src="/lib/lib_script_common.js" DEFER ></script>
<body>
<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"

APPCopen
%>
<%'---------------------------------------- s: DATI DISTINTA --------------------------------%>
<%
APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv "dTipo","dStato","dOrg","dIdUra","dOrgDest","dIdUraDest", _
         "dAddPred","dDataPred","dDataInvio","dAddRic","dDataRic","dDataArchiv", _
         "dABI","dCAB","dConto", _
         "dNumAlleg","dImportoAlleg","dDivisa", _
         "dTotSpeseBanca","dTotProtesto","dTotCommiss","dTotSpesePosta"

DBopen
ddecStato = Decodifica(dStato,"DISTstato")
ddecTipo  = Decodifica(dTipo,"DISTtipo")
%>
<h2>Dettaglio Distinta Accompagnamento Archiviata</h2> 
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h4>
<table class="riepilogo">
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<th colspan="6">Dati Distinta</th>
	<tr>
		<td nowrap>Tipo</td>
		<td nowrap><%=ddecTipo%></td>
		<td nowrap>Stato</td>
		<td nowrap><%=ddecStato%></td>
		<td nowrap>Numero Allegati</td>
		<td nowrap class="aR"><%=Int(dNumAlleg)%></td>
	</tr>
	<tr>
		<td nowrap>Predisposta da</td>
		<td nowrap><%=dAddPred%></td>
		<td nowrap>In data</td>
		<td nowrap><%=SistemaData(dDataPred)%></td>
		<td nowrap>Totale Allegati</td>
		<td nowrap><%=SistemaCont(dImportoAlleg,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
	</tr>
	<% If Int(dABI) <> 0 And Int(dCAB) <> 0 Then %>
		<tr>
			<td nowrap>Banca presentazione</td>
			<td nowrap colspan="3">
				<% If Not dEsisteBanca Then %><%=dABI%>&nbsp;<%=dCAB%><% Else %><%=bBancaDesc%><% End If %>
			</td>
		</tr>
	<% End If %>
</table>
<%'---------------------------------------- e: DATI DISTINTA --------------------------------%>

<%'---------------------------------------- s: LISTA EFFETTI --------------------------------%>
<br>
<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="10" id="titles">Effetti in distinta</th>
	</tr>
	<col class="fId"><col class="fTxt"><col class="fCur"><col class="fTxt">
	<col class="fDat"><col class="fDat"><col class="fTxt"><col class="fFlag"><col class="fFlag">
	<tr class="hdr">
		<td nowrap colspan="4">&nbsp;</td>
		<td nowrap colspan="2">Data</td>
		<td nowrap colspan="2">Stato</td>
	</tr>
	<tr class="hdr">
		<td nowrap>Effetto</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Validato da</td>
		<td nowrap>Carico</td>
		<td nowrap>Scadenza</td>
		<td nowrap>Effetto</td>
		<td nowrap>Incasso</td>
	</tr>
</thead>			
<%
APPCsend "M","GIVEEFFETTIINDISTINTA", Anno,Numero
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd 
		APPCrecv "eOrgVal","eIdUraVal","eIdTrass","eCognomeTrass","eNomeTrass",_
			"eOrg","eTPro","eIdC","eIdV","eDivisa","eImporto",_
			"eABI","eCAB","eDataEmiss","eDataScad","eStato","eStatoInc",_
			"eSpeseCommiss","eSpeseInsoluto","eSpeseProtesto",_
			"eSpeseRichiamo" %>
		<tr>
			<td nowrap>
				<a href="/nodes/xt_nodeEnter.asp?TO__=POSIZIONE&<%=PackIdInfoNodes%>&FW__coOrg=<%=eOrg%>&FW__coTPro=<%=eTPro%>&FW__coIdC=<%=eIdC%><%
				        %>&ST__IdDist=<%=IdDist%>"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%></a>&nbsp;
				<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eIdV%></a></td>
			<td nowrap><%=eCognomeTrass & " " & eNomeTrass%></td>
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<td nowrap><%=eOrgVal%>/<%=eIdUraVal%></td>
			<td nowrap><%=SistemaData(eDataEmiss)%></td>
			<td nowrap><%=SistemaData(eDataScad)%></td>
			<td nowrap><%=Decodifica(eStato,"effStato")%></td>
			<td nowrap><%=Decodifica(eStatoInc,"effStatoInc")%></td>
		</tr>
		<%
	Loop
Else
	%><tr><td colspan="10" class="aC">Non sono presenti effetti in questa distinta.</td></tr><%
End If
%>
</table>
<%'---------------------------------------- e: LISTA EFFETTI --------------------------------%>

<% ReturnUrl = "DistAccArchivLista.asp?AnnoIniziale=" & request("AnnoIniziale") & "&" & PackIdInfo %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>








