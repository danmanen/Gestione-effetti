<%
'§:  id:70 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVESALDOPREC       S  08  01  20011213
' EXISTDATISALDO      S  08  01  20011213
' INSDATISALDO        S  08  01  20011213
'*********************************************************************
' Id_User | Org | IdUra | searchResult | DISTsearchResult |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Db.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script src="/lib/lib_script_common.js" DEFER ></script>

<script>tabs = ["Tra","Cli","Pra"]; selTab = -1;</script>
<script DEFER >
	function switchTab(tab) { 
		if (tab!=selTab) {
			for (i=0;i<tabs.length;i++) {
				sDisp(a("pan"+tabs[i]),false); 
				a("tab"+tabs[i]).className = "";
			}
			
			sDisp(a("pan"+tab),true);
			a("tab"+tab).className = "sel";		
			selTab = tab;
		}
	}
</script>

<% If sType = "" Then sType = 0 %>
<body onload="switchTab(tabs[<%=sType%>])">

<h2>Consultazione portafoglio cliente</h2>

<div width="100%" style="text-align: left">
	<table width="100%">
		<tr>
			<td width="50%"><h4>Ricerca Contratto</h4></td>
			<td width="50%"><h4>Ricerca Distinta</h4>
		</tr>
		<tr>
			<td>
				<%
				If searchResult <> "" Then 
					%><br><%
					%><!--#include virtual="/components/alert.asp"--><%
					Select Case searchResult
					Case 200:	InsertAlert "Non e' stato trovato nessun dato corrispondente ai criteri di ricerca da voi specificati.","E"
					Case 1:   InsertAlert "La vostra ricerca ha restituito un numero di risultati troppo elevato.<br>Si consiglia di utilizzare dei criteri di ricerca maggiormente restrittivi.","E"
					Case 11:  InsertAlert "Il contratto da voi ricercato non esiste.","E"
					Case 12:  InsertAlert "Non avete i permessi necessari per visualizzare il contratto da voi richiesto.","E"
					End Select
				End If	
				%>
				<table class="tabstrip">
					<tr>
						<td id="tabCli" onclick="switchTab('Cli')">Per cliente</td>
						<td id="tabTra" onclick="switchTab('Tra')">Per trassato</td>
						<td id="tabPra" onclick="switchTab('Pra')">Per pratica</td>
					</tr>
				</table>
				<table class="riepilogo" id="panTra" style="display:none">
				<form action="persone.asp" method="POST" class="autoform">
					<input type="hidden" name="sType" value="0"> 
					<input type="hidden" name="searchBy" value="Tra"> 
					<col class="t"><col><col class="t"><col>
					<tr>
						<td>Cognome:</td>
						<td><input type="text" name="sQueryCognome" class="in" val="txt" req="1" blurChk="0" size="20" label="Ricerca per cliente"<%If sType=0 Then %> value="<%=oldSQueryCognome%>"<%End If%>></td>							
                        <td>Nome:</td>
						<td><input type="text" name="sQueryNome" class="in" val="txt" req="0" blurChk="0" size="20" label="Ricerca per cliente"<%If sType=0 Then %> value="<%=oldSQueryNome%>"<%End If%>></td>
					</tr>
					<tr>
						<td class="buttonbox" colspan="4">
							<input type="hidden" name="Id_User" value="<%=Id_User%>">
							<input type="hidden" name="Org" value="<%=Org%>">
							<input type="hidden" name="IdUra" value="<%=IdUra%>">
							<input type="submit" value="Inizia ricerca">	  					
						</td>
					</tr>
				</form>
				</table>				
				
				<table class="riepilogo" id="panCli" style="display:none">
				<form action="persone.asp" method="POST" class="autoform">
					<input type="hidden" name="searchBy" value="Cli"> 
					<input type="hidden" name="sType" value="1"> 
					<col class="t"><col><col class="t">
					<tr>
						<td>Stringa di ricerca</td>
						<td colspan="2"><input type="text" name="sQuery" class="in" val="txt" req="1" blurChk="0" size="30" label="Ricerca per cliente"<%If sType=1 Then %> value="<%=oldSQuery%>"<%End If%>></td>							
					</tr>
					<tr>
						<td>La stringa rappresenta</td>
						<td>
							<select name="pos">
								<option value="I"<%If oldPos="I" And sType=1 Then %> SELECTED<%End If%>>l'inizio</option>
								<option value="C"<%If (oldPos="C" And sType=1 )Or oldPos="" Then %> SELECTED<%End If%>>la parte centrale</option>
								<option value="F"<%If oldPos="F" And sType=1 Then %> SELECTED<%End If%>>la fine</option>
							</select>
						</td>							
						<td>del nome cliente.</td>
					</tr>
					<tr>
						<td class="buttonbox" colspan="3">
							<input type="hidden" name="Id_User" value="<%=Id_User%>">
							<input type="hidden" name="Org" value="<%=Org%>">
							<input type="hidden" name="IdUra" value="<%=IdUra%>">
							<input type="submit" value="Inizia ricerca">	  					
						</td>
					</tr>
				</form>
				</table>				
			
				<table class="riepilogo" id="panPra" style="display:none">
				<form action="../xt_nodeEnter.asp" method="POST" class="autoform" onsubmit="if ((this.SF__coIdC.value.trim().length == 0) || (this.SF__coIdC.value.trim().length != 16)) {alert('Inserire un codice contratto di 16 cifre!');this.SF__coIdC.value = this.SF__coIdC.value.trim();return false;} else {return true;}">
					<input type="hidden" name="ID__" value="<%=Id_User%>">
					<input type="hidden" name="TO__" value="POSIZIONE">
					<input type="hidden" name="SF__Org" value="<%=Org%>">
					<input type="hidden" name="SF__IdUra" value="<%=IdUra%>">
					<input type="hidden" name="ST__sType" value="2">
					<col class="t"><col>
					<tr>
						<td>Codice Contratto</td>
						<td><input type="text" name="SF__coIdC" class="in" val="num" req="1" blurChk="0" size="30" label="Codice Contratto" value="<%=coIdC%>"></td>							
					</tr>
					<tr>
						<td class="buttonbox" colspan="3">
							<input type="submit" value="Inizia ricerca">	  					
						</td>
					</tr>
					</form>
					</table>				
				</div>
			</td>

			<form action="DISTricerca.asp" method="POST" class="autoform">
				<input type="hidden" name="Id_User" value="<%=Id_User%>">
				<input type="hidden" name="Org" value="<%=Org%>">
				<input type="hidden" name="IdUra" value="<%=IdUra%>">

			<td style="vertical-align:bottom;" align="center">
				<%
				If DISTsearchResult <> "" Then 
					%><!--#include virtual="/components/alert.asp"--><%
					Select Case DISTsearchResult
					Case "DISTNOTFOUND":	InsertAlert "Non e' stata trovata nessuna distinta corrispondente ai criteri di ricerca da voi specificati.","E"
					Case "DISTNOAUTH":	InsertAlert "Non siete autorizzati a visualizzare questa distinta.","E"
					End Select
				End If	
				%>
				<table class="riepilogo">
					<tr><th colspan="4">Dati Distinta</td></tr>
					<col class="t"><col><col class="t"><col>
					<tr>
						<td>Anno</td>
						<td><input type="text" name="dsAnno" class="in" val="num" req="1" blurChk="0" size="4" maxlength="4" label="Anno" value="<%=dsAnno%>"></td>							
						<td>Numero</td>
						<td><input type="text" name="dsNumero" class="in" val="num" req="1" blurChk="0" size="6" maxlength="6" label="Numero" value="<%=dsNumero%>"></td>							
					</tr>
					<tr>
						<td class="buttonbox aC" colspan="4">
							<input type="submit" value="Inizia ricerca">	  					
						</td>
					</tr>
				</table>				
			</td>
			</form>
		</tr>
	</table>

	<br>

	<%
	APPCopen 
	APPCsend "S","EXISTDATISALDO", "101"
	APPCrecv "SaldoPrecExist"
	If SaldoPrecExist = 1 Then
		SaldoPrecSoge = 0 : DataCalcoloSaldoSoge = "00000000"
	Else
		APPCsend "S","GIVESALDOPREC", "101"
		APPCrecv "SaldoPrecSoge","DataCalcoloSaldoSoge"
	End If
	APPCsend "S","EXISTDATISALDO", "001"
	APPCrecv "SaldoPrecExist"
	If SaldoPrecExist = 1 Then
		SaldoPrecFidi = 0 : DataCalcoloSaldoFidi = "00000000"
	Else
		APPCsend "S","GIVESALDOPREC", "001"
		APPCrecv "SaldoPrecFidi","DataCalcoloSaldoFidi"
	End If
	APPCclose
	%>

	<!--<table>
		<tr>
			<td colspan="3"><h4>Statistiche</h4></td>
    </tr>
		<tr>
			<td style="padding-right:15px;">	
				<table class="riepilogo" style="margin-bottom:2px; width:100%;">
					<col class="t"><col><col class="t"><col>
					<th colspan="4">Saldo Sogefactor</th>
					<tr>
						<td height="29">Precedente</td>
						<td class="aR" style="width:100%"><%=SistemaCont(SaldoPrecSoge,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
						<td nowrap>Calcolato il</td>
						<td><%If Int(DataCalcoloSaldoSoge)=0 Then : Response.Write("N/A") : Else : Response.Write(SistemaData(DataCalcoloSaldoSoge)) : End If%></td>
					</tr>
				</table>                                                     	
				<table class="riepilogo" style="width:100%">
					<col class="t"><col><col class="t"><col>
					<th colspan="4">Saldo Fiditalia</th>
					<tr>
						<td height="29">Precedente</td>
						<td class="aR" style="width:100%"><%=SistemaCont(SaldoPrecFidi,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
						<td nowrap>Calcolato il</td>
						<td><%If Int(DataCalcoloSaldoFidi)=0 Then : Response.Write("N/A") : Else : Response.Write(SistemaData(DataCalcoloSaldoFidi)) : End If%></td>
					</tr>
				</table>                                                     
			</td>
			<td>
				<table class="riepilogo" width="100%">
					<col class="t"><col>
					<tr><th colspan="2">Altri Report</th></tr>
					<%If GetUfficio(Org,IdUra) = "INC" Then %>					
					<tr>
						<form action="STATEffettiArchiv.asp?<%=PackIdInfo%>" method="POST">
							<td style="height:30px" nowrap>Effetti In Archivio</td><td><input type="submit" value="Richiedi"></td>
						</form>
					</tr>
					<% End If %>
					<tr>
						<form action="STATPresentatiUfficio.asp?<%=PackIdInfo%>" method="POST">
							<td style="height:30px" nowrap>Effetti Presentati</td><td><input type="submit" value="Richiedi"></td>
						</form>
					</tr>
					<tr>
						<form action="STATRestituitiUfficio.asp?<%=PackIdInfo%>" method="POST">
							<td style="height:30px" nowrap>Effetti Restituiti</td><td><input type="submit" value="Richiedi"></td>
						</form>
					</tr>
				</table>                                                     
			</td>
		</tr>
	</table>-->

</div>

<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




