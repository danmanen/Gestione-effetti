<%
'§:  id:72 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA             S  06  01  20010904
' GIVEEFFETTIINDISTINTA    M  06  01  20010904
' EXISTUFFICIO             S  06  01  20011002
' GIVEDATIUFFICIO          S  06  01  20011002
'*********************************************************************
' Id_User | Org | IdUra | IdDist |
'*********************************************************************
' NODE: DIST_ACC_DETT |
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
<script language="JavaScript">
	function toggleDisplay(){
		var me = document.getElementById('divTipoRicerca');
		if (me.style.display=="block"){
			me.style.display="none";
			me.style.visibility="visible";
			}
		else {
			me.style.display="block";
			me.style.visibility="visible";
			}
		}
		function doIncludi(tAll)
		{
			// iMaxEffDistAcc è settato in "lib_globals.asp"	
			var maxEffetti = <%=iMaxEffDistAcc%>;
			if (tAll < maxEffetti) 
			{
				toggleDisplay();
				location.href='#bottom';
				return true;
			} else
			{	alert("Non è possibile includere nuovi effetti senza prima eslcuderne altri.\nIl limite massimo consentito (" + maxEffetti + ") è già stato raggiunto.");
				return false;
			}
		}
</script>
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
         "dTotSpeseBanca","dTotProtesto","dTotCommiss","dTotSpesePosta"

DBopen
ddecStato = Decodifica(dStato,"DISTstato")
ddecTipo  = Decodifica(dTipo,"DISTtipo")
%>
<h2>Dettaglio Distinta Accompagnamento</h2> 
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
		<td nowrap><%=Int(dNumAlleg)%></td>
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
<% If dStato <> "C" Then %>
<form action="DISTAccEffDel_xt.asp" method="POST" id="fEff">
<% Else %>
<br>
<% End If %>

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="11" id="titles">Effetti in distinta</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fTxt"><col class="fCur"><col class="fTxt">
	<col class="fDat"><col class="fDat"><col class="fTxt"><col class="fFlag"><col class="fFlag">
	<tr class="hdr">
		<td nowrap><%InsertSelBox("IdEff")%></td>
		<td nowrap>Effetto</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Validato da</td>
		<td nowrap>Data carico</td>
		<td nowrap>Data scadenza</td>
		<td nowrap>Stato Eff</td>
		<td nowrap>Stato Inc</td>
	</tr>
</thead>			
<%
APPCsend "M","GIVEEFFETTIINDISTINTA", Anno,Numero
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd 
		APPCrecv "eOrgVal","eIdUraVal","eIdTrass","eCognomeTrass","eNomeTrass",_
	        "eOrg","eTPro","eIdC","eIdV","eDivisa","eImporto",_
			"eABI","eCAB","eDataEmiss","eDataScad","eStato","eStatoInc",_
		    "eSpeseCommiss","eSpeseInsoluto","eSpeseProtesto","eSpeseRichiamo" %>
		<tr>
			<td nowrap><% If dStato = "A" Then %><input type="checkbox" name="IdEff" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>"><% End If %></td>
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
	%><tr><td colspan="11" class="aC">Non sono presenti effetti in questa distinta.</td></tr><%
End If
%>
	<tr id="buttonrow">
		<td colspan="11" class="buttonbox">
			<table width="100%">
				<tr>
					<td class="aR" width="50%">
<% If dStato = "A" Then %>
						<input type="hidden" name="Id_User" value="<%=Id_User%>">
						<input type="hidden" name="Org" value="<%=Org%>">
						<input type="hidden" name="IdUra" value="<%=IdUra%>">
						<input type="hidden" name="IdDist" value="<%=IdDist%>">
						<input type="submit" value="Escludi">
<% End If %>
						</form>        
					</td>
					<td class="aL" width="50%">
<% If dStato = "A" Then %>
						<form action="../gest/DISTAccGiacenza.asp" method="POST">
								<input type="hidden" name="Id_User" value="<%=Id_User%>">
								<input type="hidden" name="Org" value="<%=Org%>">
								<input type="hidden" name="IdUra" value="<%=IdUra%>">
								<input type="hidden" name="IdDist" value="<%=IdDist%>">
								<input type="hidden" name="SelectMode" value="LIST">
								<input type="button" value="Includi" onclick="doIncludi(<%=Int(dNumAlleg)%>);">
								<div id="divTipoRicerca" name="divTipoRicerca" style="display:none;visibility:hidden;">
								<hr size="1"/>
								Includi effetti per :<br/>
								<input type="radio" name="tipoRicerca" id="r0" value="0" checked> <label for="r0">addetto</label><br/>
								<input type="radio" name="tipoRicerca" id="r1" value="1"> <label for="r1">ente esterno</label><br/>
								<input type="radio" name="tipoRicerca" id="r2" value="2"> <label for="r2">addetto/ente esterno</label><br/>
								<input type="submit" id="bProsegui" value="Prosegui">
								<a name="#bottom" />
								</div>	
						</form>                                
<% End If 
DBclose
%>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<%'---------------------------------------- e: LISTA EFFETTI --------------------------------%>
<% ReturnUrl = "/nodes/distinteAcc/Gest/DistAccLista.asp?Id_user=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra %>
<!--#include virtual="/components/toolbox.asp"-->
</body>
</html>








