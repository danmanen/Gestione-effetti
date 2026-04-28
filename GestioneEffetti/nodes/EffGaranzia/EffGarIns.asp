<%
'§:  id:176 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
'*********************************************************************
' Id_User | Org | IdUra | cOrg | cTPro | cIdC | retvars | Message |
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
var w = {w:null, abi:null, cab:null, banca:null, callback:null };
function popAbiCab(pars) { 
	w.w = window.open("/nodes/AbiCab/AbiCab/searchbox.asp?<%=PackIdInfo%>");
	w.abi = a(pars.abi); w.cab = a(pars.cab); w.banca = a(pars.banca);
	w.callback = pars.callback;
} 

function refbanca() { a("eBancaView").innerText = a("eNomeBanca").value + " (" + a("eABI").value + " / " + a("eCAB").value + ")"; }
function init() { a("fDist").postExtra = haveABICAB; refbanca(); }  
function haveABICAB() { 
	if (a("eABI").value=="" || a("eCAB").value=="") { alert("E' necessario scegliere una banca utilizzando la ricerca ABI/CAB"); return false; } 
	return true;	
}
</script>
<script src="/lib/lib_script_common.js" DEFER ></script>

<body onload="init()">
<%
If retvars <> "" Then ImportPackedVars retvars,Array("cOrg","cTPro","cIdC","traNome","traVia","traCom","traLoc","traCap","traProv","eScad","eImporto","eDiv","eABI","eCAB","eNomeBanca"),"|"
%>
<h2>Nuovo Effetto a Garanzia</h2>
<%
%><!--#include virtual="/components/alert.asp"--><%
Select Case CStr(Message)
Case "1" : InsertAlert "Il contratto da voi specificato non esiste.","E"
End Select
%>
<form action="EffGarIns_xt.asp?<%=PackIdInfo%>" method="POST" id="fDist" class="autoform">

<table class="riepilogo">
	<thead>
		<tr class="ttl">
			<th colspan="6">Dati Effetto</th>
		</tr>
	</thead>
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<tr>
		<td>Organizzazione</td><td><input class="in" type="text" val="num" req="1" name="cOrg" label="Organizzazione" size="3" maxlength="3" value="<%=cOrg%>"></td>
		<td>Tipo Prodotto</td><td><input class="in" type="text" val="num" req="1" name="cTPro" label="Tipo Prodotto" size="3" maxlength="3" value="<%=cTPro%>"></td>
		<td>Contratto</td><td><input class="in" type="text" val="num" req="1" name="cIdC" label="Organizzazione" size="16" maxlength="16" value="<%=cIdC%>"></td>
	</tr>
	<tr>
		<td>Data Scadenza</td><td><input class="in" type="text" val="dat" req="1" name="eScad" label="Data Scadenza" size="10" maxlength="10" value="<%=eScad%>"></td>
		<td>Importo</td>
		<td nowrap colspan="3">
			<input class="in" type="text" val="cur" divi="eDiv" req="1" name="eImporto" label="Importo" value="<%=eImporto%>">
			<select name="eDiv" id="eDiv">
				<option value="LIT"<% If eDiv = "LIT" Or eDiv = "" Then Response.Write(" SELECTED")%>>LIT</option>
				<option value="EUR"<% If eDiv = "EUR" Then Response.Write(" SELECTED")%>>EUR</option>
			</select>
		</td>
	</tr>
	<tr>
		<td>Banca</td>
		<td class="aL" colspan="4">
			<span id="eBancaView"></span>
		  <input type="hidden" name="eABI" value="<%=eABI%>" id="eABI">
			<input type="hidden" name="eCAB" value="<%=eCAB%>" id="eCAB">
			<input type="hidden" name="eNomeBanca" value="<%=eNomeBanca%>" id="eNomeBanca">
		</td>
		<td><input type="button" value="Ricerca ABI/CAB" onclick='popAbiCab({abi:"eABI",cab:"eCAB",banca:"eNomeBanca",callback:refbanca})'></td>
	</tr>
</table>
<br>
<table class="riepilogo">
	<thead>
		<tr class="ttl">
			<th colspan="6">Dati Trassato</th>
		</tr>
	</thead>
	<col class="t"><col><col class="t"><col>
	<col class="t"><col>
	<tr>
		<td>Nome</td><td><input class="in" type="text" val="txt" req="1" name="traNome" label="Nome Trassato" value="<%=traNome%>"></td>
		<td>Via</td><td class="aL"><input class="in" type="text" val="txt" req="1" name="traVia" laber="Via Trassato" value="<%=traVia%>"></td>
		<td>CAP</td><td><input class="in" type="text" val="txt" req="1" name="traCap" label="CAP Trassato" size="5" maxlength="5" value="<%=traCap%>"></td>
	</tr>
	<tr>
		<td>Località</td><td><input class="in" type="text" val="txt" req="1" name="traLoc" label="Località Trassato" value="<%=traLoc%>"></td>
		<td>Comune</td><td><input class="in" type="text" val="txt" req="1" name="traCom" label="Comune Trassato" value="<%=traCom%>"></td>
		<td>Prov</td><td><input class="in" type="text" val="txt" req="1" name="traProv" label="Provincia Trassato" size="2" maxlength="2" value="<%=traProv%>"></td>
	</tr>
</table>
<br>
<table width="50%" class="riepilogo">
	<tr>
		<td class="buttonbox aC"><input type="submit" value="Conferma"></td>
	</tr>
</table>


</form>

<% ReturnUrl = "EffGarLista.asp?" & PackIdInfo %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




