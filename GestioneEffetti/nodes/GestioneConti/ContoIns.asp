<%
'§:  id:145 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
'*********************************************************************
' Id_User | Message |
'*********************************************************************
%>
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
<script language="JScript">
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
function init() { a("fDist").postExtra = haveABICAB; refbanca(); }  
function haveABICAB() { 
	if (a("bABI").value=="" || a("bCAB").value=="") { alert("E' necessario scegliere una banca utilizzando la ricerca ABI/CAB"); return false; } 
	return true;	
}

function ControllaConto()
{
	if(fDist.bConto.value != null)
	{
		if(fDist.bConto.value.length != 12)
		{
			alert("Conto di Presentazione è un campo alfanumerico di 12 caratteri");
			return false
		}
		else
		{
			var re = /[^A-Z0-9a-z]/;
			if(re.exec(fDist.bConto.value) != null)
			{
				alert("Conto di Presentazione è un campo alfanumerico di 12 caratteri");
				return false;
			}
		}
	}
}

</script>
<script src="/lib/lib_script_common.js" DEFER ></script>

<body onload="init()">
<h2>Nuova Banca</h2>
<%
%><!--#include virtual="/components/alert.asp"--><%
Select Case CStr(Message)
Case "NOABICAB" : InsertAlert "L'ABI/CAB da voi specificato non esiste.<br>Siete pregati di correggerlo oppure di utilizzare la funzionalità di Ricerca ABI/CAB invece di inserirlo manualmente.","E"
End Select
%>
<form action="ContoIns_xt.asp?Id_User=<%=Id_User%>" method="POST" id="fDist" name="fDist" class="autoform" onsubmit="return ControllaConto();">
<table class="riepilogo">
	<thead>
		<tr class="ttl">
			<th colspan="6">Dati Banca</th>
		</tr>
	</thead>
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<input type="hidden" name="bNomeBanca" value="<%=bNomeBanca%>" id="bNomeBanca">
	<input type="hidden" name="bViaBanca" value="<%=bViaBanca%>" id="bViaBanca">
	<input type="hidden" name="bCapBanca" value="<%=bCapBanca%>" id="bCapBanca">
	<input type="hidden" name="bComuneBanca" value="<%=bComuneBanca%>" id="bComuneBanca">
	<tr>
		<td rowspan="2" valign="top">ABI/CAB</td>
		<td class="aL" colspan="4">
			<input type="text" size="5" maxlength="5" name="bABI" value="<%=bABI%>" id="bABI"> / <input type="text" size="5" maxlength="5" name="bCAB" value="<%=bCAB%>" id="bCAB">
			&nbsp;<span id="eBancaView"><%=bNomeBanca%></span>
		</td>
		<td><input type="button" value="Ricerca ABI/CAB" onclick='popAbiCab({abi:"bABI",cab:"bCAB",banca:"bNomeBanca",via:"bViaBanca",cap:"bCapBanca",comune:"bComuneBanca",callback:refbanca})'></td>
	</tr>
	<tr>
	  <td class="aL" colspan="5"><span id="eBancaDettView"><%=bViaBanca & ", " & bCapBanca & " " & bComuneBanca%></span></td>
	</tr>
	<tr>
		<td>Spese di Presentazione</td>
		<td>
			<input class="in" type="text" val="cur" divi="bCommDiv" name="bCommImp" label="Importo Commissioni" value="<%=bCommImp%>" size="10">
			<select name="bCommDiv" id="bCommDiv">
				<!--<option value="LIT"<%If bCommDiv="LIT" Then Response.Write(" SELECTED")%>>LIT</option>-->
				<option value="EUR"<%If bCommDiv="EUR" Or bCommDiv="" Then Response.Write(" SELECTED")%>>EUR</option>
			</select>
		</td>
		<td>Organizzazione</td><td><input class="in" type="text" val="num" req="1" name="bOrg" label="Organizzazione" size="3" maxlength="3" value="001" Readonly></td>
		<td>Conto Presentazione</td><td><input class="in" type="text" val="txt" req="1" name="bConto" label="Conto di Presentazione" value="<%=bConto%>" size="12" maxlength=12></td>
	</tr>
	<tr>
		<td>Codice Conto Coge</td>
		<td>
			<input class="in" type="text" val="num" name="CodConCog" value="<%=trim(CodConCog)%>" label="Codice Conto Coge" size="4" Maxlength="4" req="1">
		</td>
		<td>Giorni Valuta Presentazione</td>
		<td>
			<input class="in" type="text" val="num" name="GValutaPres" value="<%=trim(GValutaPres)%>" label="Giorni Valuta Presentazione" size="4" Maxlength="4" req="1">
		</td>
		<td>Giorni Valuta Accredito</td>
		<td>
			<input class="in" type="text" val="num" name="GValutaAccr" value="<%=trim(GValutaAccr)%>" label="Giorni Valuta Accredito" size="4" Maxlength="4" req="1">
		</td>		
	</tr>
	<tr>
		<td>Banca di Presentazione</td>
		<td>
			<input type="checkbox" name="BancaPres" <%if BancaPres = "S" then %> checked <% end if %> label="Banca di Presentazione" size="10">
		</td>
		<td colspan="4">&nbsp;</td>
	</tr>		
	<tr>
		<td valign="top">Note</td>
		<td colspan="5"><textarea name="bNote" class="in" val="txt" label="Note" cols="65" rows="6"><%=bNote%></textarea></td>
	</tr>
	<tr> 
		<td class="buttonbox aC" colspan="6"><input type="submit" value="Conferma"></td>
	</tr>
</table>

</form>

<% ReturnUrl = "ContoLista.asp?Id_User=" & Id_User %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




