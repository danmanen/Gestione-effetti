<%
'§:  id:105 § cat:PAGE § help:1 § ver:1.8
'*********************************************************************
' GIVEDISTINTEPRESUFFICIO    M  06  01  20010906
' GIVEBANCHEPRESADMIN        M  06  01  20010906
'*********************************************************************
' Id_User | Org | IdUra | Message | OpCount |
'*********************************************************************
' NODE: DIST_PRES_GEST |
' NODE_TO : DIST_PRES_DETT |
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
<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
<script src="/lib/lib_date.js" DEFER ></script>

<script>boxes = ["New","Comp"]; keys = ["bDel","bNew","bSend","bComp","bPrint"];</script>
<script DEFER >

	function ValidateEmpty(field, fieldname) 
	{
		if ( field.value.length == 0 ) {alert("Errore: " + fieldname + " e' un campo obbligatorio"); return false;}
		return true;
	}
	
	function IsNumero(field, fieldname)
	{
		var re = /[^0-9]+/;
		if (re.exec(field.value) != null) { alert("Errore: " + fieldname + " e' un campo numerico"); return false; }
		return true;
	}
	function IsValuta(field, div, fieldname)
	{
		var re = (div == "LIT") ? /[^0-9]+/ : /[^0-9,]+|,.*,|^,|,[0-9]{3,}/ ;
		if (re.exec(field.value) != null) { alert("Errore: " + fieldname + " non e' un campo valuta valido per la divisa " + div); return false; }
		return true;
	}
	
	function checkAll()
	{
		Riferimento = document.forms.NewFrm.Riferimento;
		SpesePres = document.forms.NewFrm.SpesePres;
		if (ValidateEmpty(Riferimento,'Riferimento') && ValidateEmpty(SpesePres,'Spese di presentazione') && IsNumero(Riferimento,'Riferimento') && IsValuta(SpesePres, "EUR", 'Spese di presentazione'))
		{
			return true;
		}
	return false;
	}
	function hideGroup(group) { for (i=0;i<group.length;i++) sDisp(a(group[i]),false); }
	function showOne(id) { hideGroup(boxes);	sDisp(a(id),true); }
 
	function updKeys(e) {
		hideGroup(keys);
		sDisp(a("bNew"),true); sDisp(a("bPrint"),true);
		switch (e.stato) {
		case "A": sDisp(a("bDel"),true); sDisp(a("bComp"),true); break;
		case "B": sDisp(a("bSend"),true); break;
		}		
	}
	
	function postNewDist() {
		a("fNewDist").elements["DivDist"].value = a("selDivDist").value;
		<% If getUfficio(Org,IdUra) = "INC" Then %>
			var el = newEl("input",{type:"hidden", name:"OrgApparten", value:a('selOrgApparten').value});
			a("fNewDist").appendChild(el);
		<% End If %>
		a("fNewDist").submit();
		
	}

	function postDist() {
		f = a("fDist");
		n = newEl("INPUT", { type:"hidden", name:"IdBanca", 
												 value:a("selIdBanca").options[a("selIdBanca").selectedIndex].value } );                                                   
		f.appendChild(n);
	
		f.action = "DISTPresComp_xt.asp?<%=PackIdInfo%>";
		f.submit();
	}      

	function compDist() {
		f = a("fDist");
		n = newEl("INPUT", { type:"hidden", name:"DataRic", value:a("selDataRic").value } );
		f.appendChild(n);
		n = newEl("INPUT", { type:"hidden", name:"Riferimento", value:a("Riferimento").value } );                                                   
		f.appendChild(n);
		n = newEl("INPUT", { type:"hidden", name:"SpesePres", value:a("SpesePres").value } );                                                                                                      
		f.appendChild(n);
					
		f.action = "DISTPresInvia_xt.asp?<%=PackIdInfo%>&Riferimento=<%=Riferimento%>";
		f.submit();
	}      

	
</script>
<body onload="updKeys(radioSel(document.all['IdDist']))">

<h2>Distinte di Presentazione</h2>

<!--#include virtual="/components/alert.asp"-->

<%	
Select Case CInt(Failed)
Case "1": InsertAlert "Attenzione !<br>Non e' stato possibile completare la distinta perche' non conteneva nessun effetto.","E"
Case "2": InsertAlert "Attenzione !<br>Non e' stato possibile inviare la distinta perche' vi sono ancora effetti in stato  coda di reso.","E"
End Select

Select Case Message
Case "DELEFFDISTOK": InsertAlert "Esclusi dalla distinta " & OpCount & " effetti come da voi richiesto.<br>Questa operazione ha svuotato la distinta che è quindi stata eliminata automaticamente.","O"
'Case "INSSCADDISTOK": InsertAlert "Incluse nella distinta " & OpCount & " scadenze come da voi richiesto.","O"
Case "INSSCADDISTOK": InsertAlert "Inclusa nella distinta la scadenza come da voi richiesto.","O"
Case "DELDISTOK": InsertAlert "La distinta di presentazione è stata elimintata come da voi richiesto.","O"
Case "INSDISTOK": InsertAlert "Nuova distinta di presentazione creata con successo.","O"
Case "COMPSTATO": InsertAlert "Non e' stato possibile completare la distinta in quanto risulta gia' completata da un altro operatore.","E"
Case "RIFESISTENTE": InsertAlert "Non e' stato possibile completare la distinta in quanto il riferimento bancario" & Riferimento & " è gia' stato utilizzato.","E"
%>
	<script>
		alert("Non e' stato possibile completare la distinta in quanto il riferimento bancario è gia' stato utilizzato.");
	</script>
<%	
End Select
%>


<form method="POST" id="fDist" action="DISTPresInvia_xt.asp?<%=PackIdInfo%>">

<table class="lista" id="lDist">
<thead>
	<tr class="ttl">
		<th colspan="9">Lista Distinte</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fDat"><col class="fId"><col class="fNum">
	<col class="fCur"><col class="fTxt"><col class="fTxt">
	<tr class="hdr">
		<td nowrap colspan="2">&nbsp;</td>
		<td nowrap colspan="2">Predisposizione</td>
		<td nowrap colspan="2">Allegati</td>
		<td nowrap colspan="3">&nbsp;</td>
	</tr>
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Anno/Numero</td>
		<td nowrap>Data</td>
		<td nowrap>Addetto</td>
		<td nowrap>Numero</td>
		<td nowrap>Importo</td>
        <td nowrap>Data Invio</td>
        <td nowrap>Data Ricezione</td>
		<td nowrap>Stato</td>
	</tr>
</thead>
<%
baseLinkDett = "/nodes/xt_nodeEnter.asp?ID__=" & Id_User & "&TO__=DIST_PRES_DETT&SF__Org=" & Org & "&SF__IdUra=" & IdUra

DBopen
APPCopen

APPCsend "M","GIVEDISTINTEPRESUFFICIO", Org,IdUra
If Not APPCloop.atEnd Then

	isFirst = True
	Do While Not APPCloop.atEnd
		APPCrecv "Anno","Numero","ABI","CAB","Conto",_
		         "AddPred","DataPred",_
		         "NumAllegati","ImpAllegati","Divisa","Stato","DtInvio","DtRicezione"
		%>
		<tr>		
			<td nowrap><input type="radio" onclick="updKeys(this)" stato="<%=Stato%>" name="IdDist" value="<%=Anno & "|" & Numero%>"<%If isFirst Then Response.Write(" CHECKED")%>></td>
			<td nowrap><a href="<%=baseLinkDett%>&FW__IdDist=<%=Anno & "|" & Numero%>"><%=Anno%>&nbsp;<%=Numero%></a></td>
			<td nowrap><%=SistemaData(DataPred)%></td>
			<td nowrap><%=AddPred%></td>
			<td nowrap><%=Int(NumAllegati)%></td>
			<td nowrap><%=SistemaCont(ImpAllegati,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
            <td nowrap><%=SistemaData(DtInvio)%></td>
            <td nowrap><%=SistemaData(DtRicezione)%></td>
			<td nowrap><%=Decodifica(Stato,"DISTstato")%></td>
		</tr>
		<%
		isFirst = False
	Loop
Else
%>
	<tr><td colspan="9" class="aC">Non sono presenti distinte</td></tr>
<%
End If
%>
	<tr>
		<td colspan="11" class="buttonbox">
			<table>
				<tr>
					<td class="aR">
						<input type="button" id="bDel" value="Elimina" onclick="if (confirm('Siete sicuri di voler eliminare questa distinta ?')) { a('fDist').action = 'DISTPresDel_xt.asp?<%=PackIdInfo%>'; a('fDist').submit(); }">
						<input type="button" id="bSend" value="Completa" onclick="showOne('Comp'); a('Pres').scrollIntoView(true)">  
						<input type="button" id="bComp" value="Presenta" onclick="showOne('Pres'); a('Pres').scrollIntoView(true)">
						<input type="button" id="bPrint" value="Stampa" onclick="a('fPrint').action += '&FW__IdDist=' + radioSel(a('IdDist')).value; a('fPrint').submit();">
					</form>
				</td>
				<td class="aL">
					<form action="DISTPresIns_xt.asp?<%=PackIdInfo%>" method="post" id="fNewDist">
						<input type="hidden" name="DivDist">
						<input type="button" id="bNew" value="Nuova" onclick="showOne('New'); a('New').scrollIntoView(true);">
					</form>
				</td>
			</tr>
		</table>
	</tr>
</table>
<form id="fPrint" action="/nodes/xt_nodeEnter.asp?<%=PackIdInfoNodes%>&TO__=DIST_PRES_REPORT" method="POST"></form>

<br>
<%'------------------------------ s: NUOVA DISTINTA ---------------------------------- %>
<table class="riepilogo" id="New" style="display:none;">
	<col class="t"><col><col class="t"><col>
	<th colspan="4">Nuova Distinta</th>
	<tr>
		<td>Divisa</td>
		<td>
			<select name="selDivDist">
				<!-- <option value="LIT">LIT</option> -->
				<option value="EUR" SELECTED>EUR</option>
			</select>
		</td>
		<% If getUfficio(Org,IdUra) = "INC" Then %>
		<td>Organizzazione</td>
		<td>
			<select name="selOrgApparten" id="selOrgApparten">
				<option value="1" SELECTED>Fiditalia</option>
				<!-- <option value="101">Sogefactor</option> -->
			</select>
		</td>
		<% End If %>
	</tr>
	<tr>
		<td colspan="4" class="buttonbox">
			<input type="button" value="Crea Distinta" onclick="postNewDist()">
			<input type="button" value="Annulla" onclick="sDisp(a('New'), false);">
		</td>
	</tr>
<table>
<%'------------------------------ e: NUOVA DISTINTA ---------------------------------- %>
<%'------------------------------ s: IN PRES DISTINTA ---------------------------------- %>
<table class="riepilogo" id="Pres" style="display:none;">
	<col class="t"><col>
	<th colspan="4">Presenta Distinta</th>
	<tr>
		<td>Banca di presentazione</td>
		<td>
			<select name="selIdBanca">
				<%
				APPCsend "M", "GIVEBANCHEPRESADMIN"
				
				If Not APPCloop.atEnd Then
					isFirst = True
					Do While Not APPCloop.atEnd
						APPCrecv null,"bpABI","bpCAB",null,null,"bpDesc",null,"bpConto",null,null,null,null,"attiva"
						if attiva = "S" then
						%>
							<option value="<%=bpABI%>|<%=bpCAB%>|<%=bpConto%>"<%If StrComp(Join(Array(trim(dABI),trim(dCAB),trim(dConto)),"|") , Join(Array(trim(bpABI),trim(bpCAB),trim(bpConto)),"|")) = 0 Then %> SELECTED <% end if %> ><%=bpDesc%>, conto <%=bpConto%></option> -->
						<%
						end if
					Loop
				End If
				%>
				<!--<option value="03226|01604|4670930" SELECTED>conto 4670930</option>-->
			</select>
		</td>
	</tr>
	<tr>
		<td colspan="2" class="buttonbox">
			<input type="button" value="Presenta Distinta" onclick="postDist();">
			<input type="button" value="Annulla" onclick="sDisp(a('Pres'), false);">
		</td>
	</tr>
<table>
<%'------------------------------ e: IN PRES DISTINTA ---------------------------------- %>
<%'------------------------------ s: PRESENTA (COMPLETA) DISTINTA ---------------------------------- %>
<script> 
	function checkPresPost() {
		if (a('selDataRic').value.readFlat() <= (new Date()).toFlat()) return true;
		else { alert("La Data Ricezione distinta non puo' essere una data futura."); return false; }
	}
</script>
<form class="autoform" name="NewFrm">
<table class="riepilogo" id="Comp" style="display:none;">
	<col class="t"><col>
	<th colspan="4">Completa Distinta</th>
	<tr>
		<td>Data Ricezione</td>
		<td>
			<input type="text" class="in" val="dat" req="1" id="selDataRic" maxlength="10" size="10" label="Data Ricezione">
		</td>
	</tr>
	<tr>
		<td>Riferimento Bancario</td>
		<td><input class="in" type="text" val="num" name="Riferimento" label="Riferimento" size="13" maxlength="13"></td>
	</tr>
	<tr>
		<td>Spese di presentazione</td>
		<td><input class="in" type="text" val="cur" divi="EUR" name="SpesePres" label="Importo Commissioni" size="13" maxlength="13"></td>
	</tr>	
	<tr>
		<td colspan="2" class="buttonbox">
			<input type="button" value="Completa Distinta" onclick="if (a('selDataRic').checkVal() && checkPresPost() && checkAll()) { a('Comp').style.display = 'none'; compDist(); }">
			<input type="button" value="Annulla" onclick="sDisp(a('Comp'), false);">
		</td>
	</tr>
<table>
</form>
<%'------------------------------ e: PRESENTA (COMPLETA) DISTINTA ---------------------------------- %>

<%
APPCclose
DBclose
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




