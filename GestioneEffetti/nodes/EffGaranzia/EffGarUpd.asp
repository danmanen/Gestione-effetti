 <%
'§:  id:134 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEEFFETTO    M  06  01  20011001
'*********************************************************************
' Id_User | Org | IdUra | idEff | Message |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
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
ImportPackedVars idEff,Array("eOrg","eTPro","eIdC","eIdV"),"|"
%>
<h2>Modifica Effetto a Garanzia</h2>

<%
APPCopen
APPCsend "S","GIVEEFFETTO", eOrg,eTPro,eIdC,eIdV
APPCrecv null,null,null,null,_
         "traId","eDiv","eImporto","eABI","eCAB",null,"eScad"
eNomeBanca = GetNomeBanca(eABI,eCAB,"Descrizione banca non disponibile")
APPCsend "S","GIVETRASSATO", eOrg,traId
APPCrecv "traNome","traVia","traCap","traLoc","traCom","traProv"
APPCclose
%>
<form action="EffGarUpd_xt.asp?<%=PackIdInfo%>" method="POST" id="fDist" class="autoform">
<input type="hidden" name="eOrg" value="<%=eOrg%>">
<input type="hidden" name="eTPro" value="<%=eTPro%>">
<input type="hidden" name="eIdC" value="<%=eIdC%>">
<input type="hidden" name="eIdV" value="<%=eIdV%>">
<table class="riepilogo">
	<thead>
		<tr class="ttl">
			<th colspan="6">Dati Effetto</th>
		</tr>
	</thead>
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<tr>
		<td>Data Scadenza</td><td><input class="in" type="text" val="dat" req="1" name="eScad" label="Data Scadenza" size="10" maxlength="10" value="<%=SistemaData(eScad)%>"></td>
		<td>Importo</td>
		<td nowrap colspan="3">
			<input class="in" type="text" val="cur" divi="eDiv" req="1" name="eImporto" label="Importo" value="<%=ViewImporto(eImporto,eDiv)%>">
			<select name="eDiv" id="eDiv">
				<option value="LIT"<% If eDiv = "LIT" Or eDiv = "" Then Response.Write(" SELECTED")%>>LIT</option>
				<option value="EUR"<% If eDiv = "EUR" Then Response.Write(" SELECTED")%>>EUR</option>
			</select>
		</td>
	</tr> 
	<tr>
		<td>Banca</td>
		<td class="aL" valign="middle" colspan="4">
			<span id="eBancaView"></span>
		  <input type="hidden" name="eABI" value="<%=eABI%>" id="eABI">
			<input type="hidden" name="eCAB" value="<%=eCAB%>" id="eCAB">
			<input type="hidden" name="eNomeBanca" value="<%=eNomeBanca%>" id="eNomeBanca">
		</td>
		<td class="aR"><input type="button" value="Ricerca ABI/CAB" onclick='popAbiCab({abi:"eABI",cab:"eCAB",banca:"eNomeBanca",callback:refbanca})'></td>
	</tr>
</table>
<br>
<table class="riepilogo">
	<thead>
		<tr class="ttl">
			<th colspan="6">Dati Trassato</th>
		</tr>
	</thead>
	<col class="t"><col><col class="t"><col><col class="t"><col>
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




