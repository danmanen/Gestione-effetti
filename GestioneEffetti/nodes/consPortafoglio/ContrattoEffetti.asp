<%
'§:  id:68 § cat:PAGE § help:1 § ver:1.5 
'*********************************************************************
' EXISTCONTRATTO             S  06  01  20010912
' GIVECONTRATTO              S  06  01  20010912
' GIVEDATICONTRATTO          S  06  01  20010912
' GIVEEFFETTICONTRATTO       M  06  01  20010912
' GIVEUFFICI                 M  06  01  20010914
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdc | 
' Message | OpCount | TotCount |
'*********************************************************************
' NODE : POSIZIONE |
' NODE_TO : EFF_SET_RESO | EFF_SET_STORNATO | EFF_STORNO_CONTRATTO | 
'           CONT_TITOLARITA | CODA | CODA_DEL_EFF | EFF_SET_BANCA |
'           EFF_CLEAR_STORNATO | 
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC_HUB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script src="/lib/lib_script_common.js" DEFER ></script>
<!--#include virtual="/components/selbox.asp"-->
<script> 
	function doEditBanca() {
		var t=0; var k = a('formMain').elements['FW__listEff'];   
	
		if (k.length>0) {
			for (var i=0;i<k.length;i++) {
				if (k[i].checked) {
	      	a('fEdBanca').appendChild(  newEl('input',{type:'hidden', name:'FW__listEff', value:k[i].value})  );
					t++;
				}
			}
		}	else {
			a('fEdBanca').appendChild(  newEl('input',{type:'hidden', name:'FW__listEff', value:k.value})  );
			return true;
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
If Len(coOrg) = 0 Or Len(coTPro) = 0 Then
	If coIdC < 7 Then coIdC = "0000000" & coIdC
	coOrg = Left(coIdC,3) : coTPro = Mid(coIdC,4,3) 
End If

APPCopen
APPCsend "S","EXISTCONTRATTO", coOrg, coTPro, coIdC
APPCrecv "coExist"
If ReturnCode = 1 Then 
	APPCclose
	%><script>location.href="/nodes/xt_nodeExit.asp?Id_User=<%=Id_User%>&RE__searchResult=<%=11%>"</script><%
	Response.End  	                                  
End If
APPCclose

APPCopen_HUB 
APPCsend_HUB "S","GIVEDATICARTOLARIZZAZIONE", coOrg, coTPro, coIdC
APPCrecv_HUB "CodiceCartolarizzazione", "DescrizioneCartolarizzazione", "DataCartolarizzazione", "ImportoCartolarizzazione", "DataRiacquistoCartolarizzazione", "StatoCartolarizzazione", "DataFineCartolarizzazione"
APPCclose_HUB

APPCopen

APPCsend "S","GIVECONTRATTO", coOrg, coTPro, coIdC
APPCrecv "ccliId","ccliNome","cOrg","cIdUra","cisPro"

eUffRespNome = GetNomeUfficio(cOrg,cIdUra,"Descrizione ufficio non disponibile (" & cOrg & " / " & cIdUra & ")")

If getUfficio(Org,IdUra) <> "INC" And (Int(cOrg) <> Int(Org) Or Int(cIdUra) <> Int(IdUra)) Then 
	APPCclose
	%><script>location.href="/nodes/xt_nodeExit.asp?Id_User=<%=Id_User%>&RE__searchResult=<%=12%>"</script><%
	Response.End  	                                  
Else
	%>
	<h2>Contratto</h2>
	<h4><%=coOrg%>&nbsp;<%=coTPro%>&nbsp;<%=coIdC%>&nbsp;<%=ccliNome%></h4>
	<!--#include virtual="/components/alert.asp"-->
	<%
	Select Case Message 
	Case "EFFDELRIC": InserAlert "Sono stati eliminati dalla Coda di Richiamo  " & OpCount & " effetti come da voi richiesto.","O"
	Case "EFFDELRES": InsertAlert "Sono stati eliminati dalla Coda di Reso " & OpCount & " effetti come da voi richiesto.","O"
	Case "UPDBCAOK" : InsertAlert "La banca di appoggio e' stata correttamente impostata su " & OpCount & " effetti come da voi richiesto.","O"
	Case "UPDBCANOTEXIST" : InsertAlert "Non è stato possibile modificare la banca di appoggio sugli effetti selezionati in quanto quella da voi specificata non esiste.","E"
	Case "DESTORNOOK" : InsertAlert "E' stato possibile annullare lo storno su " & OpCount & " dei " & TotCount & " effetti selezionati.","O"
	Case "DESTORNOZERO" : InsertAlert "Non sono stati selezionati effetti. Nessuna operazione &egrave; stata eseguita.","I"
	Case "DESTORNONO" : InsertAlert "Non &egrave; stato possibile annullare lo storno su nessuno dei " & TotCount & " effetti selezionati.","E"
	End Select
	Select Case OpReason 
	Case "STORNO"   : Response.Write("<br>") : InsertAlert "Non e' stato possibile annullare lo storno su alcuni effetti per la presenza di effetti non stornati in precedenza","E"
	Case "DT_ACCREDITO" : Response.Write("<br>") : InsertAlert "Non e' stato possibile annullare lo storno su alcuni effetti per la presenza di effetti scaduti","E"
	Case "RICHIAMO" : Response.Write("<br>") : InsertAlert "Non e' stato possibile annullare lo storno su alcuni effetti per la presenza di effetti richiamati","E"
	Case "RESO"     : Response.Write("<br>") : InsertAlert "Non e' stato possibile annullare lo storno su alcuni effetti per la presenza di effetti resi","E"
	End Select
	If Message <> "" Then Response.Write("<BR>")
	
	APPCsend "S","EXISTCONTRATTOCARDPAC", coOrg, coTPro, coIdC
  APPCrecv
  If Not ReturnCode = 1 Then
		APPCsend "S","GIVEDATICONTRATTO", coOrg, coTPro, coIdC
		APPCrecv "cdaApert","cImporto","cRate","cRata","cTAN","cTAEG","cdaUltimo","cidCoob"

		If (Year(Date()) > 2001) Then : curDiv = "EUR" : Else : curDiv = "LIT" : End If

		%>
		<table class="riepilogo">
			<th colspan="6">Dati Contratto</th>
			<col class="t"><col><col class="t"><col><col class="t"><col>
			<tr>
				<td nowrap>Saldo</td>
				<td nowrap class="fCur"><%=SistemaCont(cImporto,curDiv)%>&nbsp;<%=OutDiv(curDiv)%></td>
				<td nowrap>Aperto il</td>
				<td nowrap class="fDat"><%=SistemaData(cdaApert)%></td>
				<td nowrap>TAEG</td>
				<td nowrap class="fPer"><%=SistemaPercentuale(cTAEG)%>&nbsp;%</td>
			</tr>
			<tr>
				<td nowrap>Rata attuale</td>
				<td nowrap class="fCur"><%=SistemaCont(cRata,curDiv)%>&nbsp;<%=OutDiv(curDiv)%></td>
				<td nowrap>Ultima rata il</td>
				<td nowrap class="fDat"><%=SistemaData(cdaUltimo)%></td>
				<td nowrap>TAN</td>
				<td nowrap class="fPer"><%=SistemaPercentuale(cTAN)%>&nbsp;%</td>
			</tr>
			<tr>
				<td nowrap>Numero rate</td>
				<td nowrap class="fNum"><%=Int(cRate)%></td>
				<td nowrap>Ufficio Resp.</td>
				<td colspan="3"><%=eUffRespNome%></td>
			</tr>
			<tr>
			    <td nowrap>Cartolariz./Cessione:</td>
			    <td colspan="5"><%=CodiceCartolarizzazione & " - " & DescrizioneCartolarizzazione%></td>
			</tr>
		</table>
		<%
		Else 
		%>
		<table class="riepilogo">
			<tr><td>Il contratto non esiste nel sistema CARDPAC.</td></tr>
		</table>		
		<%
		End If
		%>
	<br>

	<form action="../xt_nodeEnter.asp?<%=PackIdInfoNodes%>" method="POST" id="formMain">
	<input type="hidden" name="TO__" id="formTo">
	<input type="hidden" name="SF__coOrg" value="<%=coOrg%>">
	<input type="hidden" name="SF__coTPro" value="<%=coTPro%>">
	<input type="hidden" name="SF__coIdC" value="<%=coIdC%>">

	<table class="lista">
	<thead>
		<tr class="ttl">
			<th colspan="9">Portafoglio</th>
		</tr>
		<col class="aC"><col class="fId"><col class="fCur">
		<col class="fDat"><col class="fTxt">
		<col class="fTxt"><col class="fTxt">
		<col class="fFlag"><col class="fFlag">
		<tr class="hdr">
			<td nowrap colspan="5">&nbsp;</td>
			<td nowrap colspan="2">Stato</td>
			<td nowrap colspan="2">In coda di</td>
		<tr class="hdr">
			<td nowrap><%=InsertSelBox("FW__listEff")%></td>
			<td nowrap>Effetto</td>
			<td nowrap>Importo</td>
			<td nowrap>Scadenza</td>
			<td nowrap>Trassato</td>
			<td nowrap>Effetto</td>
			<td nowrap>Incasso</td>
			<td nowrap>Rich.</td>
			<td nowrap>Reso </td>
		</tr>
	</thead>			
	
	<%
	totPort   = 0
	totInc    = 0
	totIns    = 0
	totDaInc  = 0
	totStor   = 0
	
	DBopen
	
	APPCsend "M","GIVEEFFETTICONTRATTO", coOrg, coTPro, coIdC
	Do While Not APPCloop.atEnd
		APPCrecv "eIdV","eTipo","eDivisa","eImporto","edataEmiss","edataScad",_
		    "eStato","eStatoIncasso","etraCognome","etraNome","eCodaRichiamo","eCodaReso"
		%>
		<tr> 
			<td nowrap><%if ((not eStato = "B") and (not eStatoIncasso = "C")) then%><input type="checkbox" name="FW__listEff" value="<%=eIdV%>"><%else%>&nbsp;<%end if%></td>
			<td nowrap><%=coOrg%>&nbsp;<%=coTPro%>&nbsp;<%=coIdC%>&nbsp;<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=coOrg & "|" & coTPro & "|" & coIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eIdV%></a></td>
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<% if (not (eStato = "A" or eStato = "C")) then %>
				<td nowrap><%=SistemaData(edataScad)%></td>
			<% else %>
				<td nowrap><a href="/nodes/xt_nodeEnter.asp?ID__=<%=Id_User%>&TO__=UPD_DATA_SCAD_EFF&SF__coOrg=<%=coOrg%>&SF__coTPro=<%=coTPro%>&SF__coIdC=<%=coIdC%>&SF__Org=<%=Org%>&SF__IdUra=<%=IdUra%>&SF__eIdV=<%=eIdV%>&SF__eOrg=<%=coOrg%>&SF__eIdC=<%=coIdC%>&SF__eTPro=<%=coTPro%>&SF__edataScad=<%=edataScad%>"><%=SistemaData(edataScad)%></a></td>
			<% end if %>
			<td nowrap><a href="/nodes/xt_nodeEnter.asp?ID__=<%=Id_User%>&TO__=UPD_TRASSATO&SF__coOrg=<%=coOrg%>&SF__coTPro=<%=coTPro%>&SF__coIdC=<%=coIdC%>&SF__Org=<%=Org%>&SF__IdUra=<%=IdUra%>&SF__eIdV=<%=eIdV%>&SF__eOrg=<%=coOrg%>&SF__eIdC=<%=coIdC%>&SF__eTPro=<%=coTPro%>"><%if StrComp(etraCognome,"",0) then %><%=etraCognome & " " & etraNome%><% else %>-- nome non specificato --<% end if%></a></td>	
			<td nowrap><%=Decodifica(eStato,"EFFstato")%></td>
			<td nowrap><%=Decodifica(eStatoIncasso,"EFFstatoInc")%></td>
			<td nowrap><%If eCodaRichiamo = "S" Then %>Sì<% Else %>No<% End If %></td>
			<td nowrap><%If eCodaReso     = "S" Then %>Sì<% Else %>No<% End If %></td>
		</tr>		
		<%
	Loop 
	%>
		<tr> 
			<td colspan="9" class="buttonbox aL">  
				<input type="submit" value="Storna" onclick="a('formMain').action+='&FW__AvoidRepeat=1'; a('formTo').value='EFF_SET_STORNATO'">, 
				<input type="submit" value="Annulla Storno" onclick="a('formTo').value='EFF_CLEAR_STORNATO'"> o 
				<input type="submit" value="Rendi" onclick="a('formMain').action+='&FW__CheckNonCaricato=1'; a('formTo').value='EFF_SET_RESO'"> gli effetti selezionati.
			</td>
		</tr>
		<tr>
			<td colspan="9" class="buttonbox aL">  
				Imposta gli effetti selezionati come 
				<%If getUfficio(Org,IdUra) = "INC" Then%>
						<input type="submit" value="Archiviati" onclick="a('formMain').action+='&FW__CheckErrato=1'; a('formTo').value='EFF_SET_ARCHIVIATO'">
				<%Else%>
						<input type="submit" value="Caricati" onclick="a('formMain').action+='&FW__CheckErrato=1'; a('formTo').value='EFF_SET_CARICATO'">
				<%End If%>
			</td>
		</tr>
		<tr> 
			<td colspan="9" class="buttonbox aL"> 
				<input type="submit" value="Storna Tutto" onclick="a('formTo').value='EFF_STORNO_CONTRATTO'">
				<input type="button" value="Cambia Titolarità Contratto" onclick="sDisp(a('tit'),true); a('boxtitol').scrollIntoView(true);">
				<input type="button" value="Modifica" onclick="sDisp(a('boxBanca'),true); a('boxBanca').scrollIntoView(true);"> la banca di appoggio sugli effetti selezionati.
			</td>
		</tr>
	</table>

	<div id="tit" style="display:none">
	<br>
	<table class="riepilogo">
		<tr> 
			<col class="t"><col>
			<td>Nuova titolarità</td>
			<td>
				<select name="FW__newTitol" id="boxtitol">
					<%
						APPCsend "M","GIVEUFFICI"
						Do While Not APPCloop.atEnd
							APPCrecv "uffOrg","uffIdUra","uffNome","uffSede"
							%><option value="<%=uffOrg%>|<%=uffIdUra%>"><%=uffNome%></option><%
						Loop
					%>
				</select>
			</td>      
		</tr>
		<tr>
			<td class="buttonbox aL" colspan="2">
				<input type="submit" value="Conferma" onclick="a('formTo').value='CONT_TITOLARITA'; ">
				<input type="button" value="Annulla" onclick="sDisp(a('tit'),false)">
			<td>
		</tr>	
	</table>
  </div>
  <%
	DBclose
	APPCclose
	%>
</form>

	<%'---------------------------------------- s: MODIFICA BANCA EFF --------------------------------%>
	<div id="boxBanca" style="display:none">
	<br>
	<input type="hidden" name="bNomeBanca" value="<%=bNomeBanca%>" id="bNomeBanca">
	<input type="hidden" name="bViaBanca" value="<%=bViaBanca%>" id="bViaBanca">
	<input type="hidden" name="bCapBanca" value="<%=bCapBanca%>" id="bCapBanca">
	<input type="hidden" name="bComuneBanca" value="<%=bComuneBanca%>" id="bComuneBanca">
	
	<form action="/nodes/xt_nodeEnter.asp?<%=PackIdInfoNodes%>&SF__coOrg=<%=coOrg%>&SF__coTPro=<%=coTPro%>&SF__coIdC=<%=coIdC%>&TO__=EFF_SET_BANCA" method="POST" id="fEdBanca" class="autoform">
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
				<input type="text" class="in" val="num" req="1" size="5" maxlength="5" name="FW__bABI" value="<%=bABI%>" id="bABI" label="ABI"> / <input type="text" class="in" val="num" req="1" size="5" maxlength="5" name="FW__bCAB" value="<%=bCAB%>" id="bCAB" label="CAB">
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

	<!--#include virtual="/components/toolbox.asp"-->
	
	</body>
	</html>
<%
End If
%>