<%
'§:  id:179 § cat:CODE § help:0 § ver:1.1 
'*********************************************************************
'*********************************************************************
'   WantTabs | Id_User | Org | TipoProdotto | IdC |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<!--#include virtual="/components/alert.asp"-->

<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<style>
	.pxt { margin-top:2px; }
</style>
<script src="/lib/lib_script_common.js"></script>
<script src="/lib/lib_date.js"></script>
<script>
	initd = false;
	function init() { w = {w:null, abi:null, cab:null, banca:null, callback:null }; initd = true; }

	function blockEmpty(block,ignore) { 
		if (ndef(ignore)) ignore=[];
		var block = a(block).all.tags("input"); 
		for (var i=0;i<block.length;i++) if (block[i].className == "in" && !ignore.have(block[i].id) && !block[i].isEmpty()) return false;
		return true;
	}  
	function blockValid(block) {
		var block = a(block).all.tags("input"); 
		for (var i=0;i<block.length;i++) if (block[i].className == "in" && !block[i].checkVal()) return false;
		return true;
	}

	function clearTab() {
		var tab = a("pan").all.tags("input"); 
		for (var i=0;i<tab.length;i++) if (tab[i].className == "in") tab[i].value="";
	}   

	function setTo(val) { a("To").innerHTML = a("dTo").value = val; }
	function calcTo() {
		var o = {nomsg:true};
		if (!a('Freq').checkVal(o) || !a('NCamb').checkVal(o) || a('dFrom').isEmpty() || !a('dFrom').checkVal(o)) return setTo("");
		if (!a('Freq').isEmpty() && (a('Freq').value <= 0 || a('Freq').value > 99)) {
			alert("La Frequenza non può essere nulla e non può superare 99");	return setTo(""); 
		}
		var d = a("dFrom").value.readFlat();
		d = d.addMonths((a("NCamb").value * a("Freq").value) - a("Freq").value);

		setTo(d.disp("[G]/[M]/[AA]"));
	}			

  Number.prototype.toL = new Function("r","var v=this*1937.26; return (r==1)?Math.round(v):v");
  Number.prototype.toE = new Function("r","var v=this/1937.26; return (r==1)?Math.round(v*100)/100:v");
  function n_toD(to_d,r) {
		var v = (to_d=="EUR") ? this/1937.26 : this*1937.26;
		if (r==1) return (to_d=="EUR") ? Math.round(v*100)/100 : Math.round(v); 
		else return v;
	}
  Number.prototype.toD = n_toD;

  Number.prototype.toStr = new Function("return this.toString().replace('.',',')");
  String.prototype.toFl = new Function("return parseFloat(this.replace(',','.'))");

	function changeDiv() {	if (a("Importo").isValid)	a("Importo").value = a("Importo").value.toFl().toD(a('divBox').value,1).toStr(); }
	
</script>
<script language="JScript">
function popAbiCab(pars) { 
	w.w = window.open("/nodes/AbiCab/AbiCab/searchbox.asp?<%=PackIdInfo%>");
	w.abi = a(pars.abi); w.cab = a(pars.cab); w.banca = a(pars.banca);
	w.callback = pars.callback;
} 

function refbanca() { a("BANK").innerText = a("tmpNomeBanca").value + " (" + a("ABI").value + " / " + a("CAB").value + ")"; }

</script>
<body onload="init();">
<h2>Inserimento Effetto a Vista</h2>
<h4><%=cOrg%>, <%=cTPro%>, <%=cIdC%></h4>
<%
If exCo = 1 Then
	InsertAlert "Su questo contratto sono gi&agrave; state inserite delle cambializzazioni.","I"
End If
%>
<form name="Main" method="POST" action="CAMBvistains_xt.asp" autocomplete="off" class="autoform">

<table>
	<tr>
		<td>
			<div id="pan"> 
				<table class="riepilogo pxt"  width="100%">
					<col class="t"><col><col class="t"><col>
					<tr><th colspan="4">Dati Effetto</th></tr>
					<tr>
						<td nowrap>Data</td>
						<td nowrap> 
							<input type="text" class="in" req="1" val="dat" name="Data" maxlength="10" size="10" value="<%=ConvertiData(Date())%>" label="Data">
						</td>
						<td nowrap>Importo</td>
						<td nowrap> 
							<input type="text" class="in" req="1" val="cur" divi="divBox" name="Importo" maxlength="12" size="12" label="Importo" value="0">
							<select name="Divisa" onchange="changeDiv()" onfocus="if (initd) a('Importo').checkVal({nomsg:true})" id="divBox">
								<option value="EUR">EUR</option>
								<option value="LIT" SELECTED>LIT</option>
							</select>
						</td>
					</tr>  
				</table>
				<table class="riepilogo pxt" id="gFI">
					<col class="t"><col><col class="t"><col><col class="t"><col>
						<tr><th colspan="6">Firmatario</th></tr>
						<tr> 
							<td nowrap>Nome</td>
							<td colspan="3"><input type="text" class="in" val="txt" name="firNome" size="24" maxlength="40" label="Nome Firmatario" req="1" tabindex="1"></td>
							<td nowrap>Via </td>
							<td><input type="text" class="in" val="txt" name="firVia" size="24" maxlength="32" label="Via Firmatario" req="1" tabindex="2"></td>
						</tr>
						<tr> 
							<td nowrap>Localita'</td>
							<td colspan="3"><input type="text" class="in" val="txt" name="firLoc" size="24" maxlength="20" label="Localita' Firmatario" tabindex="3"></td>
							<td nowrap>Comune</td>
							<td><input type="text" class="in" val="txt" name="firCom" size="24" maxlength="20" label="Comune Firmatario" req="1" tabindex="4"></td>
						</tr>
						<tr> 
							<td nowrap>CAP</td>
							<td><input type="text" class="in" val="num" name="firCap" size="5" maxlength="5" label="CAP Firmatario" req="1" tabindex="5"></td>
							<td nowrap>Provincia</td>
							<td><input type="text" class="in" val="txt" name="firProv" size="2" maxlength="2" label="Provincia Firmatario" req="1" tabindex="6"></td>
							<td colspan="2">&nbsp;</td>                      
						</tr>
					</table>				
					<table class="riepilogo pxt" id="gBA" width="100%">
						<input type="hidden" name="tmpNomeBanca">
						<col class="t"><col><col class="t"><col><col class="t"><col>
						<tr><th colspan="6">Banca di appoggio</th></tr>
						<tr> 
							<td nowrap>ABI</td>
							<td><input type="text" class="in" val="num" group="BA" name="ABI" size="12" label="ABI" req="1" tabindex="7"></td>
							<td nowrap>CAB</td>
							<td><input type="text" class="in" val="num" group="BA" name="CAB" size="12" label="CAB" req="1" tabindex="8"></td>
							<td colspan="2" class="aC"><input type="button" style="width:120px" value="Ricerca ABI/CAB" onclick='popAbiCab({abi:"ABI",cab:"CAB",banca:"tmpNomeBanca",callback:refbanca})' tabindex="9"></td>
						</tr>
						<tr>
							<td nowrap>Banca</td>
							<td colspan="5" valign="top" rowspan='2'><span id="BANK"></span></td>
						</tr>
						<tr><td>&nbsp;</td></tr>
					</table>                                             
			</div>
	    <br>
			<input type="hidden" name="Id_User" value="<%=Id_User%>">
			<input type="hidden" name="Org" value="<%=Org%>">
			<input type="hidden" name="IdUra" value="<%=IdUra%>">

			<input type="hidden" name="cOrg" value="<%=cOrg%>">
			<input type="hidden" name="cTPro" value="<%=cTPro%>">
			<input type="hidden" name="cIdC" value="<%=cIdC%>">
		</td>
	</tr>
</table>
<div class="aC">
	<table class="riepilogo" width="50%">
		<tr class="buttonbox aC">
			<td><input type="Submit" value="Inserisci" tabindex="15"> questo Effetto a Vista</td>
	  </tr>
	</table>
</div>    

</form>

<% ReturnUrl = "CAMBcontr.asp?" & PackIdInfo & "&cOrg=" & cOrg & "&cTPro=" & cTPro & "&cIdC=" & cIdC & "&cTipo=A" %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>