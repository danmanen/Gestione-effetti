<%
'§:  id:92 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTECONTABILI    M  06  01  20010924
' GIVEBANCHEPRES           M  06  01  20010924
'*********************************************************************
' Id_User | Org | IdUra | Message |
'*********************************************************************
' NODE: DIST_CONT_GEST |
' NODE_TO : DIST_CONT_DETT |
'*********************************************************************
Response.Expires = -1 %><!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %><html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head><script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>

<script>boxes = ["New"]; keys = ["bDel","bNew","bComp","bEdit"];</script>
<script DEFER >
	function hideGroup(group) { for (i=0;i<group.length;i++) sDisp(a(group[i]),false); }
	function showOne(id) { hideGroup(boxes);	sDisp(a(id),true); a(id).scrollIntoView(true);}
 
	function updKeys(e) {
		hideGroup(keys);
		sDisp(a("EditRow"),false);
		sDisp(a("bNew"),true);
		switch (e.stato) {
		case "A": sDisp(a("bDel"),true); sDisp(a("bComp"),true); sDisp(a("bEdit"),true); sDisp(a("EditRow"),true); break;
		case "B": sDisp(a("bSend"),true); sDisp(a("EditRow"),true); break;
		}		
	}

	function postNewDist() {
		a("fNewDist").elements["DivDist"].value = a("selDivDist").value;
		a("fNewDist").submit();
	}

	function postDist() {
		f = a("fDist");
		n = newEl("INPUT", { type:"hidden", name:"IdBanca", 
												 value:a("selIdBanca").options[a("selIdBanca").selectedIndex].value } );                                                   
		f.appendChild(n);
	
		f.action = "DISTPresComp_xt.asp";
		f.submit();
	}   		function completa(){
		a('bComp').disabled = true;		a('fDist').action='DistContFinale_xt.asp';
		a('fDist').submit();	}

</script>
<body onload="updKeys(radioSel(document.all['IdDist']))">

<h2>Contabili</h2>


<!--#include virtual="/components/alert.asp"-->
<%
If Mismatch <> "" Then
	msm = Split(Mismatch, "|")
	alerttxt = "Errore di quadratura nei seguenti dati:<br>"
	For Each mserr In msm
		alerttxt = alerttxt & mserr & "<br>"
	Next
	InsertAlert alerttxt,"E"
End If

If Message <> "" Then
	Select Case Message
	Case "NEWOK": InsertAlert "Nuova distinta contabile creata con successo", "O"	
	Case "EDITOK": InsertAlert "Distinta contabile modificata con successo", "O"	
	End Select
End If

if len(session("listaPraticheAlert")) > 0 then
    '30/11/2007, nuovo alert
    messaggio = "La distinta è stata completata con successo.<hr size=1 color=white>Le seguenti pratiche hanno 5 protesti consecutivi e uno dei successivi è in stato accreditato (la cambializzazione è stata comunque stornata completamente):<br>"
    messaggio = messaggio & session("listaPraticheAlert")
    InsertAlert messaggio, "E"
    session("listaPraticheAlert") = ""
end if
%>

<form method="POST" id="fDist">

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="11">Lista Contabili</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fDat"><col class="fId"><col class="fNum">
	<col class="fCur"><col class="fTxt">
	<col class="fCur"><col class="fCur"><col class="fCur"><col class="fCur">
	<tr class="hdr">
		<td nowrap colspan="2">&nbsp;</td>
		<td nowrap colspan="2">Predisposizione</td>
		<td nowrap colspan="2">Allegati</td>
		<td nowrap></td>
		<td nowrap colspan="2">Spese</td>
		<td nowrap colspan="2">Totali</td>
	</tr>
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Anno/Numero</td>
		<td nowrap>Data</td>
		<td nowrap>Addetto</td>
		<td nowrap>Numero</td>
		<td nowrap>Importo</td>
		<td nowrap>Stato</td>
		<td nowrap>Bancarie</td>
		<td nowrap>Postali</td>
		<td nowrap>Protest.</td>
		<td nowrap>Commiss.</td>
	</tr>
</thead>
<%
baseLinkDett = "/nodes/xt_nodeEnter.asp?ID__=" & Id_User & "&TO__=DIST_CONT_DETT&SF__Org=" & Org & "&SF__IdUra=" & IdUra

DBopen
APPCopen

APPCsend "M","GIVEDISTINTECONTABILI"
If Not APPCloop.atEnd Then

	isFirst = True
	Do While Not APPCloop.atEnd  
		APPCrecv "Anno","Numero","AddPred","DataPred",_
		         "NumAllegati","ImpAllegati","Divisa",_
		         "ABI","CAB","Conto","Stato",_
		         "TotBancarie","TotProtest","TotCommissioni","TotPostali"
		%>
		<tr>		
			<td nowrap><input type="radio" onclick="updKeys(this)" stato="<%=Stato%>" name="IdDist" id="IdDist" value="<%=Anno & "|" & Numero%>"<%If isFirst Then Response.Write(" CHECKED")%>></td>
			<td nowrap><a href="<%=baseLinkDett%>&FW__IdDist=<%=Anno & "|" & Numero%>"><%=Anno%>&nbsp;<%=Numero%></a></td>
			<td nowrap><%=SistemaData(DataPred)%></td>
			<td nowrap><%=AddPred%></td>
			<td nowrap><%=Int(NumAllegati)%></td>
			<td nowrap><%=SistemaCont(ImpAllegati,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
			<td nowrap><%=Decodifica(Stato,"DISTstato")%></td>
			<td nowrap><%=SistemaCont(TotBancarie,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
			<td nowrap><%=SistemaCont(TotPostali,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
			<td nowrap><%=SistemaCont(TotProtest,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
			<td nowrap><%=SistemaCont(TotCommissioni,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
		</tr>
		<%
		isFirst = False
	Loop
Else
%>
	<tr><td colspan="11" class="aC">Non sono presenti distinte</td></tr>
<%
End If
%>
	<tr>
		<td colspan="11" class="buttonbox aL" id="EditRow">
			<input type="hidden" name="Id_User" value="<%=Id_User%>">
			<input type="hidden" name="Org" value="<%=Org%>">
			<input type="hidden" name="IdUra" value="<%=IdUra%>">

			<input type="submit" id="bComp" value="Completa" onclick="completa()">
			<input type="button" id="bEdit" value="Modifica" onclick="a('fEdit').action += '&FW__IdDist=' + radioSel(a('IdDist')).value; a('fEdit').submit();">
			<input type="button" id="bDel" value="Elimina" onclick="if (confirm('Siete sicuri di voler eliminare questa contabile ?')) { a('fDist').action = 'DISTContDel_xt.asp'; a('fDist').submit(); }"> la contabile selezionata.
		</td>
	</tr>
	<tr>
		<td colspan="11" class="buttonbox aL">
			<input type="button" id="bNew" value="Crea" onclick="showOne('New');"> una nuova contabile.
		</td>
	</tr>
</table> 

</form>
<form id="fEdit" action="/nodes/xt_nodeEnter.asp?ID__=<%=Id_User%>&TO__=DIST_CONT_EDIT&SF__Org=<%=Org%>&SF__IdUra=<%=IdUra%>" method="POST" style="display:none"></form>

<br>
<%'------------------------------ s: NUOVA DISTINTA ---------------------------------- %>
<form class="autoform" action="DISTContIns_xt.asp" method="POST" style="display:none" id="New">
	<table class="riepilogo">
		<col class="t"><col><col class="t"><col><col class="t"><col>
		<th colspan="6">Nuova Contabile</th>
		<tr>	
			<td>Banca e Conto</td>
			<td colspan="3">
				<select name="dIdBanca">
				<%
				APPCsend "M", "GIVEBANCHEPRESADMIN"
				If Not APPCloop.atEnd Then
					isFirst = True
					Do While Not APPCloop.atEnd
						APPCrecv "organ","bpABI","bpCAB","bpCommDiv","bpCommImp", _
										 "bpDesc","bpNote","bpConto",_
										 "bpNome","bpSport","bpSportCAP","bpSportLoc"
													' *** PATCH X PREVENIRE INSERIMENTO SPORTELLI OBSOLETI 1-10-2003 ***						'if not( (bpABI="02008" and bpCAB="01600") OR (bpABI="02008" and bpCAB="01600") ) then						%>
						<!--<option value="<%=bpABI%>|<%=bpCAB%>|<%=bpConto%>"<%If isFirst Then%> SELECTED<%End If%>><%=bpDesc%>, conto <%=bpConto%></option>-->							<option value="<%=bpABI%>|<%=bpCAB%>|<%=trim(bpConto)%>|<%=organ%>"<%If isFirst Then%> SELECTED<%End If%>><%=bpNome%>, <%=bpSportLoc%> conto <%=bpConto%></option>
						<%'end if
					Loop
				End If
				%>
				</select>
			</td>
			<td>Divisa</td>
			<td><select name="dDiv" id="nDivBox"><option value="EUR">EUR</option><option value="LIT">LIT</option></select></td>
		</tr>
		<tr>
			<td>Tot. Allegati</td>
			<td><input type="text" name="dTotAlleg" class="in"  req="1" val="cur" divi="nDivBox" size="10" label="Totale Allegati"></td>
			<td>Numero Allegati</td>
			<td><input type="text" name="dNumAlleg" req="1" class="in" val="num" size="10" label="Numero Allegati"></td>
			<td>Spese Postali</td>
			<td><input type="text" name="dTotSpesePost" class="in" val="cur" divi="nDivBox" size="10" value="0" label="Spese Postali"></td>
		</tr>
		<tr>
			<td>Spese Bancarie</td>
			<td><input type="text" name="dTotSpeseBanc" class="in"  req="1" val="cur" divi="nDivBox" size="10" label="Spese Bancarie"></td>
			<td>Spese Protesto</td>
			<td><input type="text" name="dTotSpesePro" class="in"  req="1" val="cur" divi="nDivBox" size="10" label="Spese Protesto"></td>
			<td>Commissioni</td>
			<td><input type="text" name="dTotCommissioni" class="in"  req="1" val="cur" divi="nDivBox" size="10" label="Commissioni"></td>
		</tr>
		<tr>
			<td>Data Valuta</td>
			<td colspan="5"><input type="text" name="dDataVal" class="in"  req="1" val="dat" size="10" label="Data Valuta"></td>
		</tr>
		<tr>
			<td colspan="2" class="buttonbox">organ: 
				<input type="hidden" name="Id_User" value="<%=Id_User%>">
				<input type="hidden" name="Org" value="<%=Org%>">
				<input type="hidden" name="IdUra" value="<%=IdUra%>">				<input type="hidden" name="DivDist">
				<input type="submit" value="Crea Contabile">
				<input type="button" value="Annulla" onclick="sDisp(a('New'), false);">
			</td>
		</tr>
	</table>
</form>
<%'------------------------------ e: NUOVA DISTINTA ---------------------------------- %>
<%
APPCclose
DBclose
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




