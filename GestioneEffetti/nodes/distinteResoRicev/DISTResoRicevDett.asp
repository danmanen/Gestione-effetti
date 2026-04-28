<%
'§:  id:114 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA             S  06  01  20010920
' GIVEEFFETTIINDISTINTA    M  06  01  20010920
'*********************************************************************
' Id_User | Org | IdUra | IdDist |
'*********************************************************************
%>
<% Response.Expires = -1 %>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>

<script src="/lib/lib_script_common.js" DEFER ></script>

<body>
<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"

APPCopen

APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv "dTipo","dStato","dOrg","dIdUra","dOrgDest","dIdUraDest", _
         "dAddPred","dDataPred","dDataInvio","dAddRic","dDataRic","dDataArchiv", _
         "dABI","dCAB","dConto", _
         "dNumAlleg","dImportoAlleg","dDivisa", _
         "dTotSpeseBanca","dTotProtesto","dTotCommiss","dTotSpesePosta"

DBopen
ddecStato = Decodifica(dStato,"DISTstato")
ddecTipo  = Decodifica(dTipo,"DISTtipo")
DBclose
%>
<h2>Dettaglio Distinta di Reso</h2> 
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h4>
<table class="riepilogo">
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<th colspan="6">Dati Distinta</th>
	<tr>
		<td nowrap>Allegati</td>
		<td nowrap><%=SistemaCont(dImportoAlleg,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
		<td nowrap>Predisposta da</td>
		<td nowrap><%=dAddPred%></td>
		<td nowrap>In Data</td>
		<td nowrap><%=SistemaData(dDataPred)%></td>
	</tr>
</table>

<br>

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="6" id="titles">Effetti in distinta</th>
	</tr>
	<col class="fId"><col class="fTxt"><col class="fCur"><col class="fTxt">
	<col class="fDat"><col class="fDat">
	<tr class="hdr">
		<td nowrap>Effetto</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Validato da</td>
		<td nowrap>Data carico</td>
		<td nowrap>Data scadenza</td>
	</tr>
</thead>			
<%
APPCsend "M","GIVEEFFETTIINDISTINTARESO", Anno,Numero
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd 
		APPCrecv "eOrgVal","eIdUraVal","eNomeUfficio", "eIdTrass","eCognomeTrass","eNomeTrass",_
		     "eOrg","eTPro","eIdC","eIdV","eDivisa","eImporto","eDataEmiss","eDataScad" %>
		<tr>
			<td nowrap>
				<a href="/nodes/xt_nodeEnter.asp?TO__=POSIZIONE&<%=PackIdInfoNodes%>&FW__coOrg=<%=eOrg%>&FW__coTPro=<%=eTPro%>&FW__coIdC=<%=eIdC%><%
        	%>&ST__IdDist=<%=IdDist%>"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%></a>&nbsp;
				<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eIdV%></a>
			</td>
			<td nowrap><%=eCognomeTrass & " " & eNomeTrass%></td>
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<td nowrap><%=eNomeUfficio%></td>
			<td nowrap><%=SistemaData(eDataEmiss)%></td>
			<td nowrap><%=SistemaData(eDataScad)%></td>
		</tr>
		<%
	Loop
Else
	%><tr><td colspan="6" class="aC">Non sono presenti effetti in questa distinta.</td></tr><%
End If
%>
</table>
<%
ReturnUrl = "DISTResoRicevLista.asp?" & PackIdInfo
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>








