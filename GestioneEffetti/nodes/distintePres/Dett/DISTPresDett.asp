<%
'§:  id:95 § cat:PAGE § help:1 § ver:1.2 
'*********************************************************************
' GIVEDISTINTA               S  06  01  20010907
' GIVEEFFETTIINDISTINTAPROG  M  01  01  20010219
' EXISTABICAB                S  06  01  20011022
' GIVESPORTELLOBCA           S  06  01  20011022
'*********************************************************************
' Id_User | Org | IdUra | IdDist | Message | OpCount |
'*********************************************************************
' NODE: DIST_PRES_DETT | 
' NODE_TO: EFF_SET_BANCA | 
'*********************************************************************
%>
<% Response.Expires = -1 %>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<% Server.ScriptTimeout = gLongTimeout %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script src="/lib/lib_script_common.js" DEFER ></script>
<!--#include virtual="/components/selbox.asp"-->
<script>
	function doEditBanca() {
		var t,k = a('IdEff');   
		for (var i=t=0;i<k.length;i++) 
			if (k[i].checked) {
				a('fEdBanca').appendChild(  newEl('input',{type:'hidden', name:'FW__listEff', value:k[i].value})  );
				t++;
			}
		if (t==0) { alert("E' necessario selezionare almeno un effetto al quale cambiare la banca di appoggio."); return false; }
		return true;
	}

	var w = {};
	function popAbiCab(pars) { 
		w.w = window.open("/nodes/AbiCab/AbiCab/searchbox.asp?<%=PackIdInfo%>");
		var tmp = ["abi","cab","banca","via","cap","comune"];
		for (i in tmp) w[tmp[i]] = a(pars[tmp[i]]); 
		w.callback = refbanca;
	} 
	
	function refbanca() { 
		a("eBancaView").innerText = a("bNomeBanca").value;
		a("eBancaDettView").innerText = a("bViaBanca").value + ", " + a("bCapBanca").value + " " + a("bComuneBanca").value; 
	}
	function init() { a("fEdBanca").postExtra = doEditBanca; refbanca(); }  

</script>
<body onload="init()">
<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"

APPCopen

'---------------------------------------- s: DATI DISTINTA --------------------------------
APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv "dTipo","dStato","dOrg","dIdUra","dOrgDest","dIdUraDest",_
         "dAddPred","dDataPred","dDataInvio","dAddRic","dDataRic","dDataArch",_
         "dABI","dCAB","dConto",_
         "dNumAllegati","dImportoAlleg","dDivisa",_
         "dTotSpeseBanc","dTotProtesto","dTotCommiss","dTotSpesePostali",null,"Riferimento","SpesePres"

DBopen
ddecStato = Decodifica(dStato,"DISTstato")
ddecTipo  = Decodifica(dTipo,"DISTtipo")

dBancaDesc = GetNomeBanca(dABI,dCAB,"Descrizione banca non disponibile")

%>
<h2>Dettaglio distinta Presentazione</h2> 
<!--<% If CStr(dDataPred) >= "20020218" Then %>-->
<!--<h2>Senza Spese</h2>-->
<!--<% End If %>-->
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h4>
<!--#include virtual="/components/alert.asp"-->
<%
If Message <> "" Then
	Select Case Message 
	Case "DELEFFOK": InsertAlert "Esclusi dalla distinta " & OpCount & " effetti come da voi richiesto.","O"
	Case "DELEFFERROK": InsertAlert "Esclusi dalla distinta " & OpCount & " effetti errati come da voi richiesto.","O"
	Case "INSSCADDISTOK": InsertAlert "Incluse nella distinta " & OpCount & " scadenze come da voi richiesto.","O"
	Case "UPDBCAOK" : InsertAlert "La banca di appoggio e' stata correttamente impostata su " & OpCount & " come da voi richiesto.","O"
	Case "UPDBCANOTEXIST" : InsertAlert "Non è stato possibile modificare la banca di appoggio sugli effetti selezionati in quanto quella da voi specificata non esiste.","E"
	End Select
	Response.Write("<br>")
End If
%>
<table class="riepilogo">
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<th colspan="6">Dati Distinta</th>
	<tr>
		<td nowrap>Addetto Predisposizione</td>
		<td nowrap><%=dAddPred%></td>
		<td nowrap>Numero Allegati</td>
		<td nowrap><%=Int(dNumAllegati)%></td>
		<td nowrap>Tipo</td>
		<td nowrap><%=ddecTipo%></td>
	</tr>
	<tr>
		<td nowrap>Data Predisposizione</td>
		<td nowrap><%=SistemaData(dDataPred)%></td>
		<td nowrap>Totale Allegati</td>
		<td nowrap><%=SistemaCont(dImportoAlleg,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
		<td nowrap>Stato</td>
		<td nowrap><%=ddecStato%></td>
	</tr>
	<% If dDataRic <> 0 Then %>
	<tr>
		<td nowrap>Data Ricezione</td>
		<td nowrap colspan="5"><%=SistemaData(dDataRic)%></td>
	</tr>
	<% End If %>
	<tr>
		<td nowrap>Banca presentazione</td>
		<td nowrap colspan="4"><%=dBancaDesc%></td>
		<td nowrap>(<%=dABI%> / <%=dCAB%>)</td>
	</tr>
	<tr>		<td nowrap>Conto</td>
		<td nowrap><%=dConto%></td>		<td nowrap>Riferimento Bancario</td>		<%if int(Riferimento) = 0 then %>
			<td nowrap>&nbsp;</td>
		<%else%>			<td nowrap><%=Riferimento%></td>
		<%end if%>		<td nowrap>Spese di presentazione</td>
		<%if int(SpesePres) = 0 then %>
			<td nowrap>&nbsp;</td>
		<%else%>			<td nowrap><%=SistemaCont(SpesePres,"EUR")%></td>
		<%end if%>
	</tr>
</table>
<%'---------------------------------------- e: DATI DISTINTA --------------------------------%>

<%'---------------------------------------- s: LISTA EFFETTI --------------------------------%>
<% If dStato <> "C" Then %>
<form action="DISTPresEffDel_xt.asp" method="POST" id="fEff">
<% Else %>
<br>
<% End If %>

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="14" id="titles">Effetti in distinta</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fNum"><col class="fTxt"><col class="fCur"><col class="fTxt">
	<col class="fDat"><col class="fDat"><col class="fDat"><col class="fTxt"><col class="fTxt"><col class="fTxt">
	<tr class="hdr">
		<td colspan="6">&nbsp;</td>
		<td colspan="3">Data</td>
		<td colspan="2">Stato</td>
		<td>&nbsp;</td>
	</tr>
	<tr class="hdr">
		<td nowrap><% if not dStato = "F" then InsertSelBox("IdEff") else Response.Write("&nbsp;") end if %></td>
		<td nowrap>Effetto</td>
		<td nowrap>Protocollo</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Validato da</td>
		<td nowrap>Emissione</td>
		<td nowrap>Scadenza</td>
		<td nowrap>Presentaz</td>
		<td nowrap>Effetto</td>
		<td nowrap>Incasso</td>
		<td nowrap>Banca d'Appoggio</td>
	</tr>
</thead>			
<%
APPCsend "M","GIVEEFFETTIINDISTINTAPROG", Anno,Numero
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd 
  	 APPCrecv "eOrgVal","eIdUraVal","eIdTrass","eCognomeTrass","eNomeTrass",_
			"eOrg","eTPro","eIdC","eIdV","eDivisa","eImporto",_
			"eABI","eCAB","eDataEmiss","eDataScad","eDataPres","eStato",_
			"eStatoInc","eImpCommiss","eImpSpeseIns","eImpSpesePro","eImpSpeseRich",_
			"NomeUfficioVal",null,null,"eNomeBanca","OrigProg"
				' gli effetti caricati in data odierna non devono essere visualizzati		
		'Response.Write(date & "<br>")
		'Response.Write(SistemaData(eDataEmiss) & "<br>") 				if 123 = 123 then
		'if StrComp(cStr(Date), cStr(SistemaData(eDataEmiss)),0) then		%>	
			<tr>
				<td nowrap>
				<% If dStato <> "F" Then%><input type="checkbox" id="IdEff" name="IdEff" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>"><%End If%></td>
				<td nowrap>
					<a href="/nodes/xt_nodeEnter.asp?TO__=POSIZIONE&<%=PackIdInfoNodes%>&FW__coOrg=<%=eOrg%>&FW__coTPro=<%=eTPro%>&FW__coIdC=<%=eIdC%><%
						    %>&ST__IdDist=<%=IdDist%>"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%></a>&nbsp;
					<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?<%=PackIdInfo%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>',640,480))"><%=eIdV%></a>
				</td>
				<td nowrap><%=OrigProg%></td>
				<td nowrap><%=eCognomeTrass & " " & eNomeTrass%></td>
				<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
				<td nowrap><%=NomeUfficioVal%></td>
				<td nowrap><%=SistemaData(eDataEmiss)%></td>
				<td nowrap><%=SistemaData(eDataScad)%></td>
				<td nowrap><%=SistemaData(eDataPres)%></td>
				<td nowrap><%=Decodifica(eStato,"EFFstato")%></td>
				<td nowrap><%=Decodifica(eStatoInc,"EFFstatoInc")%></td>
				<td nowrap>(<%=eABI%>/<%=eCAB%>) <%=eNomeBanca%></td>
			</tr>
		<%
		end if
			Loop
Else
	%><tr><td colspan="14" class="aC">Non sono presenti effetti in questa distinta.</td></tr><%
End If

If dStato <> "F" Then
%>
	<tr>
		<td class="buttonbox aL" colspan="14">
			<input type="hidden" name="Id_User" value="<%=Id_User%>">
			<input type="hidden" name="Org" value="<%=Org%>">
			<input type="hidden" name="IdUra" value="<%=IdUra%>">
			<input type="hidden" name="IdDist" value="<%=IdDist%>">			<% if not dStato = "B" then %>
			<%	If dStato = "B" Then %>
					<input type="submit" value="Storna"> gli effetti selezionati.
					<input type="hidden" name="isErr" value="1">
			<%	Else %>
					<input type="submit" value="Escludi"> gli effetti selezionati.
			<%	End If %>			<% End if %>
		</form>
		</td>
	</tr>
	<tr>
		<td class="buttonbox aL" colspan="14">
			<input type="button" value="Modifica" onclick="a('boxBanca').style.display='inline'; a('boxBanca').scrollIntoView(true);"> la banca sugli effetti selezionati.
		</td>
	</tr>
<%
End If
If dStato = "A" Then
%>
	<tr>
		<td class="buttonbox aL" colspan="13">
			<form action="EffLista<% If getUfficio(Org, IdUra)="INC" Then %>Inc<% End If %>.asp" method="POST">
					<input type="hidden" name="Id_User" value="<%=Id_User%>">
					<input type="hidden" name="Org" value="<%=Org%>">
					<input type="hidden" name="IdUra" value="<%=IdUra%>">
					<input type="hidden" name="IdDist" value="<%=IdDist%>">
					<input type="hidden" name="SelectMode" value="LIST">
					<input type="submit" value="Visualizza"> altri effetti da includere.
			</form>                                
		</td>
	</tr>
<% End If %>
</table>
<%'---------------------------------------- e: LISTA EFFETTI --------------------------------%>
<%'---------------------------------------- s: MODIFICA BANCA EFF --------------------------------%>
<div id="boxBanca" style="display:none">
<br>
<input type="hidden" name="bNomeBanca" value="<%=bNomeBanca%>" id="bNomeBanca">
<input type="hidden" name="bViaBanca" value="<%=bViaBanca%>" id="bViaBanca">
<input type="hidden" name="bCapBanca" value="<%=bCapBanca%>" id="bCapBanca">
<input type="hidden" name="bComuneBanca" value="<%=bComuneBanca%>" id="bComuneBanca">

<form action="/nodes/xt_nodeEnter.asp?<%=PackIdInfoNodes%>&FW__PackMode=PACKED&ST__IdDist=<%=IdDist%>&TO__=EFF_SET_BANCA" method="POST" id="fEdBanca" class="autoform">
<table class="riepilogo">
	<thead>
		<tr class="ttl">
			<th colspan="6">Dati Banca</th>
		</tr>
	</thead>
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<tr>
		<td valign="top">ABI/CAB</td>
		<td class="aL" colspan="4">
			<input type="text" class="in" val="num" req="1" size="5" maxlength="5" name="FW__bABI" value="<%=bABI%>" id="bABI" label="ABI"> / <input type="text" class="in" val="num" req="1" size="5" maxlength="5" name="FW__bCAB" value="<%=bCAB%>" id="bCAB" label="ABI">
			&nbsp;<span id="eBancaView"><%=bNomeBanca%></span>
		</td>
		<td><input type="button" value="Ricerca ABI/CAB" onclick='popAbiCab({abi:"FW__bABI",cab:"FW__bCAB",banca:"bNomeBanca",via:"bViaBanca",cap:"bCapBanca",comune:"bComuneBanca",callback:refbanca})'></td>
	</tr>
	<tr>
		<td>Dettaglio</td><td colspan="5"><span id="eBancaView"></span> <span id="eBancaDettView"></span></td>
	</tr>
	<tr>
		<td colspan="6" class="buttonbox aC">
			<input type="submit" value="Conferma">
			<input type="button" value="Annulla" onclick="sDisp(a('boxBanca'),false)">
		</td>
	</tr>
</table>
</form>        
</div>
<%'---------------------------------------- e: MODIFICA BANCA EFF --------------------------------%>
<%
DBclose
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>








