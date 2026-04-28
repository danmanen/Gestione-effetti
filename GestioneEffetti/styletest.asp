<%
id_user=32 '---------- DEBUG ----------
%>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<body>

<script FOR="window" EVENT="onload">
	//if (location.href.match(/http/ig)) window.setTimeout("location.reload(true)",3000);
	ToolBoxSpacer.style.pixelHeight = ToolBox.offsetHeight;
</script>

<p>
	This is simple body text... any text in the document (<a href="#foo">this is a link</a>) will look like this ... more text more text more text even more text ...<br>
</p>
<p>
	Questa e' una tabella di riepilogo, come quelle generate di solito dai dati di una chiamata APPC singola riga.
</p>
<table>
	<tr>
		<td>
			<table class="riepilogo">
				<col class="t"><col><col class="t"><col>
				<th colspan="4">Dati del Contratto e del Cliente</th>
				<tr>
					<td>Stato pratica</td>
					<td>Affidata</td>
					<td>Settore merceologico</td>
					<td>250</td>
				</tr>
				<tr>
					<td>Ura competente</td>
					<td>005</td>
					<td>Stato contenzioso</td>
					<td><a href="#none">Non in contenzioso</a></td>
				</tr>
			</table>
		</td>
	</tr>
</table>

<p>
Questa e' una form di inserimento dati, con la validazione dei campi eseguita automaticamente e parametrizzabile.
</p>

<form class="autoform" action="styletest.asp" method="POST">
	<table class="inputbox">
	<col class="t"><col><col class="t"><col>
		<th colspan="4">Esempio di form inserimento dati</th>
		<tr>
			<td>Nome</td>
			<td><input type="text" class="in" val="txt" req="1" label="Nome"></td>
  		<td>Cognome</td>
  		<td><input type="text" class="in" val="txt" req="1" label="Cognome"></td>
		</tr>
		<tr>
			<td>Data di Nascita</td>
			<td><input type="text" class="in" val="dat" label="Data di Nascita"></td>
  		<td>Rate da pagare</td>
  		<td><input type="text" class="in" val="num" label="Rate da pagare" size="3" maxlength="3"></td>
		</tr>
		<tr>
			<td>Importo totale</td>
			<td>
				<input type="text" class="in" val="cur" divi="dbox" size="10" label="Importo totale">
				<select id="dbox">
					<option value="EUR">EUR</option>
					<option value="LIT">LIT</option>
				</select>
			</td>
  		<td>Percentuale pagata</td>
  		<td><input type="text" class="in" val="per" label="Percentuale pagata"></td>
		</tr>
  	<tr class="buttonbox"><td colspan="4"><input type="submit" value="Invia dati"></td></tr>
	</table>
</form>

<p>
Questa e' una lista di dati come quelle generate solitamente dai dati di una chiamata APPC multiriga.
</p>
<table class="lista" id="lValori">
<thead>
	<tr class="ttl">
		<th colspan="8">Estremi dei valori recuperati</th>
	</tr>
	<tr class="hdr">
		<td>&nbsp;</td>
		<td>Id valore</td>
		<td>Tipo</td>
		<td>Descrizione</td>
		<td>Stato</td>
		<td>Data inserimento</td>
		<td>Importo</td>
		<td>Data versamento</td>
	</tr>
</thead>
	<tr>		
		<td align="center"><input id="checkV_0" type="radio" name="FW__IdV" value="001" checked></td>
		<td align="center"><a href="JavaScript:dettVA(0)">001</a></td>
		<td align="center">5</td>
		<td align="left">RINNOVO</td>
		<td align="center">recuperato</td>
		<td align="right">05/12/2000</td>
		<td align="right">60.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_1" type="radio" name="FW__IdV" value="002"></td>
		<td align="center"><a href="JavaScript:dettVA(1)">002</a></td>
		<td align="center">2</td>
		<td align="left">ASSEGNO CIRCOLARE</td>
		<td align="center">recuperato</td>
		<td align="right">05/12/2000</td>
		<td align="right">5.678&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_2" type="radio" name="FW__IdV" value="004"></td>
		<td align="center"><a href="JavaScript:dettVA(2)">004</a></td>
		<td align="center">8</td>
		<td align="left">VERIFICA</td>
		<td align="center">recuperato</td>
		<td align="right">15/12/2000</td>
		<td align="right">100.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_3" type="radio" name="FW__IdV" value="006"></td>
		<td align="center"><a href="JavaScript:dettVA(3)">006</a></td>
		<td align="center">8</td>
		<td align="left">VERIFICA</td>
		<td align="center">recuperato</td>
		<td align="right">15/12/2000</td>
		<td align="right">200.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_4" type="radio" name="FW__IdV" value="007"></td>
		<td align="center"><a href="JavaScript:dettVA(4)">007</a></td>
		<td align="center">6</td>
		<td align="left">EFFETTO</td>
		<td align="center">recuperato</td>
		<td align="right">15/12/2000</td>
		<td align="right">100.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_5" type="radio" name="FW__IdV" value="008"></td>
		<td align="center"><a href="JavaScript:dettVA(5)">008</a></td>
		<td align="center">6</td>
		<td align="left">EFFETTO</td>
		<td align="center">recuperato</td>
		<td align="right">15/12/2000</td>
		<td align="right">100.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_6" type="radio" name="FW__IdV" value="009"></td>
		<td align="center"><a href="JavaScript:dettVA(6)">009</a></td>
		<td align="center">6</td>
		<td align="left">EFFETTO</td>
		<td align="center">recuperato</td>
		<td align="right">15/12/2000</td>
		<td align="right">100.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_7" type="radio" name="FW__IdV" value="010"></td>
		<td align="center"><a href="JavaScript:dettVA(7)">010</a></td>
		<td align="center">6</td>
		<td align="left">EFFETTO</td>
		<td align="center">recuperato</td>
		<td align="right">15/12/2000</td>
		<td align="right">100.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_8" type="radio" name="FW__IdV" value="011"></td>
		<td align="center"><a href="JavaScript:dettVA(8)">011</a></td>
		<td align="center">6</td>
		<td align="left">EFFETTO</td>
		<td align="center">recuperato</td>
		<td align="right">15/12/2000</td>
		<td align="right">100.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_9" type="radio" name="FW__IdV" value="012"></td>
		<td align="center"><a href="JavaScript:dettVA(9)">012</a></td>
		<td align="center">6</td>
		<td align="left">EFFETTO</td>
		<td align="center">recuperato</td>
		<td align="right">28/02/2000</td>
		<td align="right">1.600.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_10" type="radio" name="FW__IdV" value="013" camb="1"></td>
		<td align="center"><a href="JavaScript:dettVA(10)">013</a></td>
		<td align="center">7</td>
		<td align="left">CAMBIALIZZAZIONE</td>
		<td align="center">recuperato</td>
		<td align="right">19/12/2000</td>
		<td align="right">5.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>

	<tr>		
		<td align="center"><input id="checkV_11" type="radio" name="FW__IdV" value="014"></td>
		<td align="center"><a href="JavaScript:dettVA(11)">014</a></td>
		<td align="center">5</td>
		<td align="left">RINNOVO</td>
		<td align="center">recuperato</td>
		<td align="right">19/12/2000</td>
		<td align="right">5.000&nbsp;(LIT)</td>	
		<td align="right"></td>
	</tr>
	<tr class="buttonbox">
		<td colspan="4" style="width:50%; text-align:right">
				<input type="hidden" name="TO__">
				<input type="hidden" name="ID__" value="32">
				<input type="hidden" name="SF__Org" value="001">
				<input type="hidden" name="SF__IdAff" value="0019">
				<input type="hidden" name="SF__TipoProdotto" value="015">
				<input type="hidden" name="SF__IdC" value="0010150420690020">
	
				<input type="submit" value="Modifica il Valore" onclick="return editVA()">
				<input type="submit" value="Elimina" onclick="return delVA()">
			</form>
		</td>
		<td colspan="4" style="width:50%; text-align:left">
			<form action="/xt/xt_nodeEnter.asp" method="post">
				<input type="hidden" name="ID__" value="32">
				<input type="hidden" name="TO__" value="INSERISCI_VA">
				<input type="hidden" name="SF__Org" value="001">
				<input type="hidden" name="SF__idAff" value="0019">
				<input type="hidden" name="SF__TipoProdotto" value="015">
				<input type="hidden" name="SF__idC" value="0010150420690020">
				<input type="submit" value="Inserisci un nuovo Valore">
			</form>
		</td>
	</tr>
</table>

<div id="ToolBoxSpacer"></div>
<table id="ToolBox">
	<tr>
		<td width="1%"><img src="" onclick="popme(this)" WIDTH="134" HEIGHT="46"></td>
		<td width="1%" style="border-right: 1px solid black; padding-right: 8px; "><span class="logotext">Sistema Effetti</span></td>
		<td width="1%" style="vertical-align: top; border-right: 1px solid black; padding-right: 4px;">
			<table>
				<tr>
					<td><img src="" WIDTH="16" HEIGHT="16"></td>
					<td><img src="" WIDTH="16" HEIGHT="16"></td>
					<td><img src="" WIDTH="16" HEIGHT="16"></td>
				</tr>
			</table>
			<input type="button" value="Ritorna" style="height:20px; width:100%; font:10px;" onclick="location.href = &quot;/xt_nodeExit.asp?Id_User=<%=id_user%>&quot;">
		</td>
		<td width="97%">
			<table id="ToolBoxGatewayMenu" onmouseout="if (event.toElement!=this &amp;&amp; !haveParent(event.toElement,this.id)) this.style.display=&quot;none&quot;"> 
				<tr>
					<td nowrap>
						<li><a href="gateway.asp?dest=STYLE&amp;id_user=<%=id_user%>">Style test</a></li>
						<li><a href="gateway.asp?dest=APPC&amp;id_user=<%=id_user%>">APPC link test</a></li>
						<li><a href="gateway.asp?dest=DEMO&amp;id_user=<%=id_user%>" onclick="alert('Temporaneamente non disponibile'); return false;">Demo port test</a></li>
					</td>
				</tr>
			</table>
		</td>
	</tr>
</table>


<script>
	function haveParent(el,parId) {
		if (el==null) return false;
		while (el.parentElement != null) {
			if (el.parentElement.id == parId) return true;
			el = el.parentElement;
		}	
		return false;
	}
	
	function popme(button){
		m = document.getElementById("ToolBoxGatewayMenu");
		m.style.display = "block";
		m.style.pixelTop = event.offsetY - m.offsetHeight + 10;
		m.style.pixelLeft = event.offsetX - 10;
	}		
</script>

<script FOR="window" EVENT="onbeforeprint">document.all["ToolBox"].style.display = "none";</script>
<script FOR="window" EVENT="onafterprint">document.all["ToolBox"].style.display = "block";</script>

</body>
</html>




