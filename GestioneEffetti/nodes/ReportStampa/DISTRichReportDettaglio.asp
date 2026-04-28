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
	<link rel="stylesheet" type="text/css" href="/effetti_style_print.css">
	<script src="/lib/lib_script_common.js" DEFER ></script>
	</head>
<body>
<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"
APPCopen
'---------------------------------------- s: DATI DISTINTA --------------------------------
APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv "dTipo","dStato","dOrg","dIdUra","dOrgDest","dIdUraDest", _
         "dAddPred","dDataPred","dDataInvio","dAddRic","dDataRic","dDataArchiv", _
         "dABI","dCAB","dConto", _
         "dNumAlleg","dImportoAlleg","dDivisa", _
         "dTotSpeseBanca","dTotProtesto","dTotCommiss","dTotSpesePosta"
DBopen
dNumAlleg = cint(dNumAlleg)
ddecStato = Decodifica(dStato,"DISTstato")
ddecTipo  = Decodifica(dTipo,"DISTtipo")
dstBanca = GetNomeBanca(dABI,dCAB,"Descrizione banca non disponibile")
DBclose

'-------------------- Loop singolo effetto, ridisegna intestaizone ----------------------
APPCsend "M","GIVEEFFETTIINDISTINTARICH", Anno,Numero
If Not APPCloop.atEnd Then
	riga = 1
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
		
		if riga = iTotRighe then %>
		<div>
<%		else %>
		<div style="page-break-after: always;">
<%		end if %>
		<br/><% call datiDistinta %><br/>
		<table class="riepilogo">		
		<col class="t"><col>
		<tr>
			<td nowrap class="hdr">Effetto (<%=riga%> di <%=dNumAlleg%>)</td>	
			<td nowrap><%=eIdC%>&nbsp;<%=eIdV%></td>
		</tr>
		<tr>		
			<td nowrap class="hdr">Trassato</td>
			<td nowrap><%=eCognomeTrass & " " & eNomeTrass%></td>
		</tr>
		<tr>
			<td nowrap class="hdr">Banca</td>	
			<td nowrap><%=eABI%> / <%=eCAB%>&nbsp;<%=eNomeBanca%></td>
		</tr>
		<tr>
			<td nowrap class="hdr">Rif. banca</td>	
			<td nowrap><%=eRifBanca%></td>
		</tr>
		<tr>
			<td nowrap class="hdr">Importo</td>
			<td colspan="3" nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
		</tr>
		<tr>
			<td nowrap class="hdr">Data scadenza</td>
			<td colspan="3" nowrap><%=eDataScad%></td>
		</tr>
		<tr>
			<td nowrap class="hdr">Data presentazione</td>
			<td colspan="3" nowrap><%=eDataPresen%></td>
		</tr>
		<tr>
			<td nowrap class="hdr">Distinta di presentazione</td>
			<td colspan="3" nowrap><%=eAnnoPres%> / <%=clngzero(eIdDstPres)%></td>
		</tr>
		<tr>
			<td nowrap class="hdr">Totale Allegati</td>
			<td colspan="3" nowrap><%=SistemaCont(eImpAllDstPres,eDivisaImpAll)%>&nbsp;<%=OutDiv(eDivisa)%></td>
		</tr>
		</table>
		</div>
		<% riga = riga + 1
	Loop
End If
%>
<!--#include virtual="/components/toolbox.asp"-->
</body>
</html>

<% sub datiDistinta%>
<table class="riepilogo">
	<col class="t"><col><col class="t"><col><col>
	<th colspan="4"><b>Dati Distinta di Richiamo : <%=Anno%>&nbsp;/&nbsp;<%=Numero%></b></th>
	<tr>
		<td nowrap>Totale Allegati</td>
		<td nowrap><%=SistemaCont(dImportoAlleg,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
		<td nowrap>Data Invio</td>
		<td nowrap><%=SistemaData(dDataInvio)%></td>
	</tr>
	<tr>
		<td nowrap>Banca</td>
		<td colspan="2"><%=dstBanca%></td>
		<td nowrap valign="bottom">(<%=dABI%> / <%=dCAB%>)</td>
	</tr>
</table>
<% end sub %>