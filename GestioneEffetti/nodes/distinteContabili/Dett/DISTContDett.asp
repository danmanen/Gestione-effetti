<%
'§:  id:82 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA             S  06  01  20010907
' GIVEEFFETTIINDISTINTA    M  01  01  20010219
' EXISTUFFICIO             S  06  01  20011002
' GIVEDATIUFFICIO          S  06  01  20011002
'*********************************************************************
' Id_User | Org | IdUra | IdDist | Message | OpCount |
'*********************************************************************
' NODE: DIST_CONT_DETT | 
' NOTE_TO : DIST_CONT_EDIT |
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
<!--#include virtual="/components/selbox.asp"-->
<body>
<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"

APPCopen
%>
<%'---------------------------------------- s: DATI DISTINTA --------------------------------%>
<%
APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv "dTipo","dStato","dOrg","dIdUra","dOrgDest","dIdUraDest",_
         "dAddPred","dDataPred","dDataInvio","dAddRic","dDataRic","dDataArch",_
         "dABI","dCAB","dConto",_
         "dNumAllegati","dImportoAlleg","dDivisa",_
         "dTotSpeseBanc","dTotProtesto","dTotCommiss","dTotSpesePostali"

DBopen
ddecStato = Decodifica(dStato,"DISTstato")
ddecTipo  = Decodifica(dTipo,"DISTtipo")

dTotSpese = Int(dTotSpeseBanc) + Int(dTotProtesto) + Int(dTotCommiss) + Int(dTotSpesePostali)
dTotGlobale = Int(dImportoAlleg) + Int(dTotSpese)
%>
<h2>Dettaglio Contabile</h2> 
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h4>

<%
If Message <> "" Then 
	%><!--#include virtual="/components/alert.asp"--><%
	Select Case Message 
	Case "EDITNOSEL": InsertAlert "E' necessario specificare gli effetti per i quali modificare le spese selezionandoli dalla lista","E"
	Case "UPDOK": InsertAlert "Spese modificate con successo su tutti i " & OpCount & " effetti richiesti" ,"O"
	Case "EDITOK": InsertAlert "Contabile modificata con successo", "O"	
	Case "DELNOSEL" : InsertAlert "E' necessario specificare gli effetti che devono essere esclusi dalla contabile selezionandoli dalla lista","E"
	Case "DELOK": InsertAlert "Esclusi con successo da questa contabile tutti gli effetti richiesti (" & OpCount & ")","O"
	Case "INSOK": InsertAlert "Gli effetti richiesti (" & OpCount & ") sono stati inseriti in questa contabile","O"
 	End Select
End If
%>

<form action="/nodes/xt_nodeEnter.asp" method="POST">
<table class="riepilogo">
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<th colspan="6">Dati Contabile</th>
	<tr>
		<td nowrap>Stato</td>
		<td nowrap><%=ddecStato%></td>
		<td nowrap>Allegati</td>
		<td nowrap class="aR"><%=Int(dNumAllegati)%></td>
		<td nowrap>Totale Allegati</td>
		<td nowrap class="aR"><%=SistemaCont(dImportoAlleg,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
	</tr>
	<tr>
		<td nowrap>Data Predisposizione</td>
		<td nowrap colspan="3"><%=SistemaData(dDataPred)%></td>
		<td nowrap>Totale Spese</td>
		<td nowrap class="aR"><%=SistemaCont(dTotSpese,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
	</tr>
	<tr>
		<td nowrap>Predisposta da</td>
		<td nowrap colspan="3"><%=dAddPred%></td>
		<td nowrap>Totale</td>
		<td nowrap class="aR"><%=SistemaCont(dTotGlobale,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
	</tr>
	<tr>
		<td nowrap>Banca presentazione</td>
		<td colspan="4"><%=GetNomeBanca(dABI,dCAB,"Descrizione banca non disponibile")%></td>
		<td nowrap valign="bottom">(<%=dABI%> / <%=dCAB%>)</td>
	</tr>
	<tr>
		<td nowrap>Data Archiviazione</td>
		<td nowrap colspan="5"><%=SistemaData(dDataArch)%></td>
	</tr>
	<% If dStato <> "G" Then %>		
	<tr>
		<td class="buttonbox aC" colspan="6">
			<input type="submit" value="Modifica">
			<input type="hidden" name="TO__" value="DIST_CONT_EDIT">
			<input type="hidden" name="ID__" value="<%=Id_User%>">
			<input type="hidden" name="SF__Org" value="<%=Org%>">
			<input type="hidden" name="SF__IdUra" value="<%=IdUra%>">
			<input type="hidden" name="SF__IdDist" value="<%=IdDist%>">
		</td>
	</tr>
	<% End If %>
</table>
</form>
<%'---------------------------------------- e: DATI DISTINTA --------------------------------%>

<%'---------------------------------------- s: LISTA EFFETTI --------------------------------%>
<% If dStato = "A" Then %>
<form action="DISTContEffDel_xt.asp" method="POST" id="fEff">
<% Else %>
<br>
<% End If %>

<table class="listaSmall">
<thead>
	<tr class="ttl">
		<th colspan="13" id="titles">Effetti nella Contabile</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fTxt"><col class="fCur">
	<col class="fTxt">
	<col class="fDat"><col class="fDat">
	<col class="fTxt"><col class="fTxt"><col class="fTxt">
	<tr class="hdr">
		<td colspan="4">&nbsp;</td>
		<td>Ufficio</td>
		<td colspan="2">Dist Present.</td>
		<td colspan="3">Data</td>
		<td colspan="2">Stato</td>
		<td>Causale</td>
	</tr>
	<tr class="hdr">
		<td nowrap><%=InsertSelBox("listEffetti")%></td>
		<td nowrap>Effetto</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Valid.</td>
		<td nowrap>Id</td>
		<td nowrap>Data</td>
		<td nowrap>Emissione</td>
		<td nowrap>Scadenza</td>
		<td nowrap>Archiv.</td>
		<td nowrap>Effetto</td>
		<td nowrap>Incasso</td>
		<td nowrap>Restituz.</td>
	</tr>
</thead>			
<%
APPCsend "M","GIVEEFFETTIINDISTINTACONT", Anno,Numero
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd 
		APPCrecv "eCognomeTrass","eNomeTrass","eOrg","eTPro","eIdC","eIdV",_
	         "eDivisa","eImporto","eDataCarico","eDataScad",_
		     "eDataPresen","eStatoEff","eStatoInc","eCausaleRest",_
		     "eIdOrg","eIdUra","eNomeUfficio","eAnnoPres",_
		     "eIdDstPres","eDataRicDstPres", "eDataArchiviazione"
		%>
		<tr>
			<td nowrap>
			<% If dStato = "A" Then %><input type="checkbox" name="listEffetti" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>"><% End If %></td>
			<td nowrap>
				<a href="/nodes/xt_nodeEnter.asp?TO__=POSIZIONE&<%=PackIdInfoNodes%>&FW__coOrg=<%=eOrg%>&FW__coTPro=<%=eTPro%>&FW__coIdC=<%=eIdC%><%
	        %>&ST__IdDist=<%=IdDist%>"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%></a>&nbsp;
				<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eIdV%></a>
			</td>
			<td nowrap><%=eCognomeTrass & " " & eNomeTrass%></td>
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<td nowrap><%=eIdOrg & " - " & eIdUra & " - " & eNomeUfficio%></td>
			<td nowrap><%=eAnnoPres & "/" & clngzero(eIdDstPres)%></td>
			<td nowrap><%=SistemaData(eDataRicDstPres)%></td>
			<td nowrap><%=SistemaData(eDataCarico)%></td>
			<td nowrap><%=SistemaData(eDataScad)%></td>
			<td nowrap><%=SistemaData(eDataArchiviazione)%></td>
			<td nowrap><%=Decodifica(eStatoEff,"EFFstato")%></td>
			<td nowrap><%=Decodifica(eStatoInc,"EFFstatoInc")%></td>
			<td nowrap><%=Decodifica(eCausaleRest,"EFFcausaleRest")%></td>
		</tr>
		<%
	Loop
Else
	%><tr><td colspan="12" class="aC">Non sono presenti effetti in questa contabile.</td></tr><%
End If
%>
<% If dStato = "A" And APPCloop.Rows > 0 Then %>
	<tr>
		<td colspan="13" class="buttonbox aL">
			<input type="hidden" name="Id_User" value="<%=Id_User%>">
			<input type="hidden" name="Org" value="<%=Org%>">
			<input type="hidden" name="IdUra" value="<%=IdUra%>">
			<input type="hidden" name="IdDist" value="<%=IdDist%>">
			<% If dStato = "B" Then %><input type="hidden" name="isErr" value="1"><% End If %>
			<input type="submit" value="Escludi"> o <input type="submit" value="Modifica" onclick="a('fEff').action='DistContEffUpd.asp';"> gli effetti selezionati.
		</td>
	</tr>         
<% End If %>
</form>        
<% If dStato <> "G" Then %>
	<tr>
		<td colspan="13" class="buttonbox aL"> 
			<form action="EffCerca.asp?<%=PackIdInfo%>" method="POST">
					<input type="hidden" name="abi" value="<%=dAbi%>">
					<input type="hidden" name="cab" value="<%=dCab%>">
					<input type="hidden" name="IdDist" value="<%=IdDist%>">
					<input type="hidden" name="srcDiv" value="<%=dDivisa%>">
					<input type="submit" value="Ricerca"> effetti da includere.
			</form>                                
		</td>
	</tr>
<% End If %>
</table>
<%'---------------------------------------- e: LISTA EFFETTI --------------------------------%>

<%
DBclose
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>








