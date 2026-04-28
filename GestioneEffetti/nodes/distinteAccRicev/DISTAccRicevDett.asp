<%
'§:  id:80 § cat:PAGE § help:1 § ver:1.0 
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
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>

<script src="/lib/lib_script_common.js" DEFER ></script>

<body>
<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"

APPCopen
DBopen

APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv "dTipo","dStato","dOrg","dIdUra","dOrgDest","dIdUraDest", _
         "dAddPred","dDataPred","dDataInvio","dAddRic","dDataRic","dDataArchiv", _
         "dABI","dCAB","dConto", _
         "dNumAlleg","dImportoAlleg","dDivisa", _
         "dTotSpeseBanca","dTotProtesto","dTotCommiss","dTotSpesePosta"

ddecStato = Decodifica(dStato,"DISTstato")
ddecTipo  = Decodifica(dTipo,"DISTtipo")
%>
<h2>Dettaglio Distinta Accompagnamento Ricevuta</h2> 
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h4>
<table class="riepilogo">
	<th colspan="8">Dati Distinta</th>
	<col class="t"><col><col class="t"><col><col class="t"><col><col class="t"><col>
	<tr>
		<td nowrap>Allegati</td>
		<td nowrap><%=SistemaCont(dImportoAlleg,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
		<td nowrap>Predisposta da</td>
		<td nowrap><%=dAddPred%></td>
		<td nowrap>In Data</td>
		<td nowrap><%=SistemaData(dDataPred)%></td>
		<td nowrap>Numero Allegati</td>
		<td nowrap><%=Int(dNumAlleg)%></td>
	</tr>
</table>

<br>

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="8" id="titles">Effetti in distinta</th>
	</tr>
	<col class="fId"><col class="fTxt"><col class="fCur"><col class="fTxt">
	<col class="fDat"><col class="fDat"><col class="fFlag"><col class="fFlag">
	<tr class="hdr">
		<td colspan="4">&nbsp;</td>
		<td colspan="2">Data</td>
		<td colspan="2">Stato</td>
	</tr>
	<tr class="hdr">
		<td nowrap>Effetto</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Validato da</td>
		<td nowrap>Carico</td>
		<td nowrap>Scad.</td>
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
			 "eSpeseRichiamo","eNomeUfficoVal" %>
		<tr>
			<td nowrap>
				<a href="/nodes/xt_nodeEnter.asp?TO__=POSIZIONE&<%=PackIdInfoNodes%>&FW__coOrg=<%=eOrg%>&FW__coTPro=<%=eTPro%>&FW__coIdC=<%=eIdC%><%
        	%>&ST__IdDist=<%=IdDist%>"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%></a>&nbsp;
				<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eIdV%></a>
			</td>
			<td nowrap><a href="/nodes/xt_nodeEnter.asp?ID__=<%=Id_User%>&TO__=UPD_TRASSATO&SF__IdDist=<%=IdDist%>&SF__coOrg=<%=eOrg%>&SF__coTPro=<%=eTPro%>&SF__coIdC=<%=eIdC%>&SF__Org=<%=Org%>&SF__IdUra=<%=IdUra%>&SF__eIdV=<%=eIdV%>&SF__eOrg=<%=eOrg%>&SF__eIdC=<%=eIdC%>&SF__eTPro=<%=eTPro%>"><%if StrComp(eCognomeTrass,"",0) then %><%=eCognomeTrass & " " & eNomeTrass%><% else %>-- nome non specificato --<% end if%></a></td>
		
			<!--<td nowrap><a href="#"><%=eNomeTrass%><a></td>-->
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<td nowrap><%=eNomeUfficoVal%></td>
			<td nowrap><%=SistemaData(eDataEmiss)%></td>
			
			<% if (not (eStato = "A" or eStato = "C" or eStato = "B")) then %>
				<td nowrap><%=SistemaData(edataScad)%></td>
			<% else %>				<td nowrap><a href="/nodes/xt_nodeEnter.asp?ID__=<%=Id_User%>&SF__IdDist=<%=IdDist%>&TO__=UPD_DATA_SCAD_EFF&SF__coOrg=<%=eOrg%>&SF__coTPro=<%=eTPro%>&SF__coIdC=<%=eIdC%>&SF__Org=<%=Org%>&SF__IdUra=<%=IdUra%>&SF__eIdV=<%=eIdV%>&SF__eOrg=<%=eOrg%>&SF__eIdC=<%=eIdC%>&SF__eTPro=<%=eTPro%>&SF__edataScad=<%=eDataScad%>"><%=SistemaData(eDataScad)%></a></td>
			<% end if %>
						
			<td nowrap><%=Decodifica(eStato,"effStato")%></td>
			<td nowrap><%=Decodifica(eStatoInc,"effStatoInc")%></td>
		</tr>
		<%
	Loop
Else
	%><tr><td colspan="8" class="aC">Non sono presenti effetti in questa distinta.</td></tr><%
End If

DBclose

%>
</table>
<%
ReturnUrl = "DISTAccRicevLista.asp?" & PackIdInfo
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>








