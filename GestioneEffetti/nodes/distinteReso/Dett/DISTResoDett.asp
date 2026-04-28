<%
'§:  id:106 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA             S  06  01  20010920
' GIVEEFFETTIINDISTINTA    M  06  01  20010920
' EXISTUFFICIO             S  06  01  20010920
' GIVEUFFICIO              S  06  01  20010920 
' GIVESPORTELLOBCA	       S  06  01  20011022
' EXISTABICAB              S  06  01  20011022
'*********************************************************************
' Id_User | Org | IdUra | IdDist |
'*********************************************************************
' NODE: DIST_RESO_DETT |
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
<!--#include virtual="/components/selbox.asp"-->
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
         "dTotSpeseBanca","dTotProtesto","dTotCommiss","dTotSpesePosta", _
         "dValuta","IdRifBanca","ImpSpesePres","DescrizioneCluster"

DBopen
ddecStato = Decodifica(dStato,"DISTstato")
ddecTipo  = Decodifica(dTipo,"DISTtipo")
DBclose

dDescUfficio = GetNomeUfficio(dOrgDest,dIdUraDest,"Descrizione ufficio non disponibile")
dDescBanca = GetNomeBanca(dABI,dCAB,"Descrizione banca non disponibile")

%>
<h2>Dettaglio Distinta di Reso</h2> 
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h4>
<table class="riepilogo">
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<th colspan="6">Dati Distinta</th>
	<tr>
		<td nowrap>Totale Allegati</td>
		<td nowrap><%=SistemaCont(dImportoAlleg,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
		<td nowrap>Predisposta da</td>
		<td nowrap><%=dAddPred%></td>
		<td nowrap>In Data</td>
		<td nowrap><%=SistemaData(dDataPred)%></td>
	</tr>
	<tr>
		<td nowrap>Destinato a</td>
		<td nowrap><%=dDescUfficio%></td>
		<td nowrap>Nr. effetti:</td>
		<td nowrap><span id="nreffetti" /></td>
		<%if trim(DescrizioneCluster) <> "" then %>
		<td nowrap style="background-color:Red;color:white">Cluster:</td>
		<td nowrap style="background-color:lightsalmon;"><b><%=trim(DescrizioneCluster)%></b></td>
	    <%end if %>
	</tr>
	
</table>
<%'---------------------------------------- e: DATI DISTINTA --------------------------------%>

<%'---------------------------------------- s: LISTA EFFETTI --------------------------------%>
<% If dStato <> "C" Then %>
<form action="DISTResoEffDel_xt.asp" method="POST" id="fEff">
<% Else %>
<br>
<% End If %>

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="11" id="titles">Effetti in distinta</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fTxt"><col class="fCur"><col class="fTxt">
	<col class="fDat"><col class="fDat"><col class="fTxt">
	<tr class="hdr">
		<td nowrap><% InsertSelBox("IdEff") %></td>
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
	count = 0
	Do While Not APPCloop.atEnd 
		APPCrecv "eOrgVal","eIdUraVal","eNomeUfficio", "eIdTrass","eCognomeTrass","eNomeTrass",_
			"eOrg","eTPro","eIdC","eIdV","eDivisa","eImporto","eDataEmiss","eDataScad"
		%>
		<tr>
			<td nowrap><% If dStato = "A" Then %><input type="checkbox" id="IdEff" name="IdEff" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>"><% End If %></td>
			<td nowrap>
				<a href="/nodes/xt_nodeEnter.asp?TO__=POSIZIONE&<%=PackIdInfoNodes%>&FW__coOrg=<%=eOrg%>&FW__coTPro=<%=eTPro%>&FW__coIdC=<%=eIdC%><%
				        %>&ST__IdDist=<%=IdDist%>"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%></a>&nbsp;
				<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eIdV%></a>
			</td>
			<td nowrap><%=eCognomeTrass & " " & eNomeTrass%></td>
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<td nowrap><%=eOrgVal%>/<%=eIdUraVal%></td>
			<td nowrap><%=SistemaData(eDataEmiss)%></td>
			<td nowrap><%=SistemaData(eDataScad)%></td>
		</tr>
		<% count = count + 1
	Loop
	call printCount(count)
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
						<form action="EffCodaResoLista.asp" method="POST">
								<input type="hidden" name="Id_User" value="<%=Id_User%>">
								<input type="hidden" name="Org" value="<%=Org%>">
								<input type="hidden" name="IdUra" value="<%=IdUra%>">
								<input type="hidden" name="IdDist" value="<%=IdDist%>">
								<input type="hidden" name="SelectMode" value="LIST">
								<input type="hidden" name="Cluster" value="<%=DescrizioneCluster%>">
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

<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>
<% sub printCount(s) %>
<script> document.getElementById('nreffetti').innerText = '<%=s%>';</script>
<% end sub %>
