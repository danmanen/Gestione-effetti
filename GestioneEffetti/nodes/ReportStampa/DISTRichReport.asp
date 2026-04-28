<%
'§:  id:160 § cat:PAGE § help:1 § ver:1.4 
'*********************************************************************
' GIVEDISTINTA             S  06  01  20010920
' GIVEEFFETTIINDISTINTA    M  06  01  20010920
' EXISTUFFICIO             S  06  01  20011002
' GIVEDATIUFFICIO          S  06  01  20011002
'*********************************************************************
' Id_User | Org | IdUra | IdDist |
'*********************************************************************
' NODE: DIST_RICH_REPORT |
'*********************************************************************
%>
<% Response.Expires = -1 %>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<% Server.ScriptTimeOut = gLongTimeout %>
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
		<td nowrap>Data Invio</td>
		<td nowrap colspan="3"><%=SistemaData(dDataInvio)%></td>
	</tr>
	<tr>
		<td nowrap>Banca</td>
		<td colspan="4"><%=GetNomeBanca(dABI,dCAB,"Descrizione banca non disponibile")%></td>
		<td nowrap valign="bottom">(<%=dABI%> / <%=dCAB%>)</td>
	</tr>
</table>
<%'---------------------------------------- e: DATI DISTINTA --------------------------------%>
<br>
<%'---------------------------------------- s: LISTA EFFETTI --------------------------------%>
<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="11" id="titles">Effetti in distinta</th>
	</tr>
	<col class="fId"><col class="fTxt"><col class="fTxt">
	<col class="fCur"><col class="fDat">
	<col class="fDat"><col class="fId"><col class="fCur">
	<tr class="hdr">
		<td nowrap>Effetto</td>
		<td nowrap>Trassato</td>
		<td nowrap>Banca</td>
		<td nowrap>Rif. banca</td>		
		<td nowrap>Importo</td>
		<td nowrap>Data Scad.</td>
		<td nowrap>Data Pres.</td>
		<td nowrap>Distinta</td>
		<td nowrap>Tot Allegati</td>
	</tr>
</thead>			
<%
APPCsend "M","GIVEEFFETTIINDISTINTARICH", Anno,Numero
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd   				 
		APPCrecv "eCognomeTrass","eNomeTrass","eOrg","eTPro","eIdC","eIdV",_
	         "eDivisa","eImporto","eStato","eDataCarico","eDataScad",_
		     "eDataPresen","eIDProgOrig","eABI","eCAB",_
		     "eNomeBanca","eIdOrg","eIdUra","eNomeUfficioVal",_
		     "eAnnoPres","eIdDstPres",_
		     "eDataRicDstPres","eImpAllDstPres","eDivisaImpAll",_
		     "eRifBanca"
				 
		If eDataScad <> 0 Then
			eDataScad = SistemaData(eDataScad)
			eDataScad = Left(eDataScad,5) & "/" & Right(eDataScad,2)
		Else 
			eDataScad = ""
		End If
		If eDataPresen <> 0 Then
			eDataPresen = SistemaData(eDataPresen)
			eDataPresen = Left(eDataPresen,5) & "/" & Right(eDataPresen,2)
		Else 
			eDataPresen = ""
		End If
		%>
		<tr>
			<td nowrap><%=eIdC%>&nbsp;<%=eIdV%></td>
			<td nowrap><%=eCognomeTrass & " " & eNomeTrass%></td>
			<td nowrap><%=eABI%> / <%=eCAB%>&nbsp;<%=eNomeBanca%></td>
			<td nowrap><%=eRifBanca%></td>
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<td nowrap><%=eDataScad%></td>
			<td nowrap><%=eDataPresen%></td>
			<td nowrap><%=eAnnoPres%> / <%=clngzero(eIdDstPres)%></td>
			<td nowrap align="right"><%=SistemaCont(eImpAllDstPres,eDivisaImpAll)%></td>
		</tr>
		<%
	Loop
End If
%>
</table>
<%'---------------------------------------- e: LISTA EFFETTI --------------------------------%>
<br/>
<a href="/nodes/ReportStampa/DISTRichReportDettaglio.asp?Id_User=<%=Id_User%>&Org=<%=Org%>&IdUra=<%=IdUra%>&IdDist=<%=IdDist%>"><b>Stampa in dettaglio ogni singolo effetto</b></a>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>








