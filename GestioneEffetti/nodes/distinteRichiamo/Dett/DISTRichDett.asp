<%
'§:  id:116 § cat:PAGE § help:1 § ver:1.2 
'*********************************************************************
' GIVEDISTINTA             S  06  01  20010920
' GIVEEFFETTIINDISTINTA    M  06  01  20010920
' EXISTUFFICIO             S  06  01  20011002
' GIVEDATIUFFICIO          S  06  01  20011002
'*********************************************************************
' Id_User | Org | IdUra | IdDist |
'*********************************************************************
' NODE: DIST_RICH_DETT |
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
<!--#include virtual="/components/selbox.asp"-->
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
DBclose
%>
<h2>Dettaglio Distinta di Richiamo</h2> 
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h4>
<table class="riepilogo">
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<th colspan="6">Dati Distinta</th>
	<tr>
		<td nowrap>Totale Allegati</td>
		<td nowrap><%=SistemaCont(dImportoAlleg,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
		<td nowrap>Nr. Allegati</td>
		<td nowrap><%=cint(dNumAlleg)%></td>
    </tr>		
    <tr>
		<td nowrap>Predisposta da</td>
		<td nowrap><%=dAddPred%></td>
		<td nowrap>In Data</td>
		<td nowrap><%=SistemaData(dDataPred)%></td>
	</tr>
	<tr>
		<td nowrap>Banca</td>
		<td colspan="2"><%=GetNomeBanca(dABI,dCAB,"Descrizione banca non disponibile")%></td>
		<td nowrap valign="bottom">(<%=dABI%> / <%=dCAB%>)</td>
	</tr>
</table>
<%'---------------------------------------- e: DATI DISTINTA --------------------------------%>

<%'---------------------------------------- s: LISTA EFFETTI --------------------------------%>
<% If dStato <> "C" Then %>
<form action="DISTRichEffDel_xt.asp" method="POST" id="fEff">
<% Else %>
<br>
<% End If %>

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="11" id="titles">Effetti in distinta</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fId"><col class="fTxt"><col class="fCur"><col class="fTxt">
	<col class="fDat"><col class="fDat"><col class="fDat">
	<tr class="hdr">
		<td colspan="6">&nbsp;</td>
		<td colspan="2">Dist Pres</td>
		<td colspan="3">Data</td>
	</tr>
	<tr class="hdr">
		<td nowrap><%=InsertSelBox("IdEff")%></td>
		<td nowrap>Effetto</td>
		<td nowrap>ABI / CAB</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Validato da</td>
		<td nowrap>ID</td>
		<td nowrap>Rif. banca</td>
		<td nowrap>Carico</td>
		<td nowrap>Scadenza</td>
		<td nowrap>Present.</td>
	</tr>
</thead>			
<%
APPCsend "M","GIVEEFFETTIINDISTINTARICH", Anno,Numero
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd 
		APPCrecv "eCognomeTrass","eNomeTrass","eOrg","eTPro","eIdC","eIdV",_
	     "eDivisa","eImporto","edStato","eDataCarico","eDataScad",_
		 "eDataPresen","eIDProgOrig","aABI","eCAB",_
		 "eBanca","eIdOrg","eIdUra","eNomeUfficioVal",_
		 "eAnnoPres","eIdDstPres",_
		 "eDataRicDstPres","eImpAllDstPres","eDivisaImpAll",_
		 "eRifBanca"
		%>
		<tr>
			<td nowrap><% If dStato = "A" Then %><input type="checkbox" name="IdEff" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>"><% End If %></td>
			<td nowrap>
				<a href="/nodes/xt_nodeEnter.asp?TO__=POSIZIONE&<%=PackIdInfoNodes%>&FW__coOrg=<%=eOrg%>&FW__coTPro=<%=eTPro%>&FW__coIdC=<%=eIdC%>&ST__IdDist=<%=IdDist%>"><%=eIdC%></a>&nbsp;
				<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eIdV%></a>
			</td>
			<td nowrap><%=aABI & " / " & eCAB%></td>
			<td nowrap><%=eCognomeTrass & " " & eNomeTrass%></td>
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<td nowrap><%=dNomeUfficioVal%></td>
			<td nowrap><%=eAnnoPres & "/" & eIdDstPres%></td>
			<td nowrap><%=eRifBanca%></td>			
			<td nowrap><%=Left(SistemaData(eDataCarico),6) & Right(SistemaData(eDataCarico),2)%></td>
			<td nowrap><%=Left(SistemaData(eDataScad),6)  & Right(SistemaData(eDataScad),2) %></td>
			<td nowrap><%=Left(SistemaData(eDataPresen),6)   & Right(SistemaData(eDataPresen),2)  %></td>
		</tr>
		<%
	Loop
Else
	%><tr><td colspan="11" class="aC">Non sono presenti effetti in questa distinta.</td></tr><%
End If
%>
	<tr id="buttonrow">
		<td colspan="11" class="buttonbox">
			<table>
				<tr>
					<td class="aR">
<% If dStato = "A" Then %>
						<input type="hidden" name="Id_User" value="<%=Id_User%>">
						<input type="hidden" name="Org" value="<%=Org%>">
						<input type="hidden" name="IdUra" value="<%=IdUra%>">
						<input type="hidden" name="IdDist" value="<%=IdDist%>">
						<input type="submit" value="Escludi">
<% End If %>
						</form>        
					</td>
					<td class="aL">
<% If dStato = "A" Then %>
						<form action="EffCodaRichLista.asp" method="POST">
								<input type="hidden" name="Id_User" value="<%=Id_User%>">
								<input type="hidden" name="Org" value="<%=Org%>">
								<input type="hidden" name="IdUra" value="<%=IdUra%>">
								<input type="hidden" name="IdDist" value="<%=IdDist%>">
								<input type="hidden" name="SelectMode" value="LIST">
								<input type="submit" value="Includi">
						</form>                                
<% End If %>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<%'---------------------------------------- e: LISTA EFFETTI --------------------------------%>
<br/>
<a href="/nodes/ReportStampa/DISTRichReportDettaglio.asp?Id_User=<%=Id_User%>&Org=<%=Org%>&IdUra=<%=IdUra%>&IdDist=<%=IdDist%>"><b>Stampa in dettaglio ogni singolo effetto</b></a>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>








