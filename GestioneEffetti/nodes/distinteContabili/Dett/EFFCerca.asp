 <%
'§:  id:88 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' RICERCAEFFETTI      S  06  01  20010925
'*********************************************************************
' Id_User | Org | IdUra | IdDist | 
' srcImp | srcScad | srcDiv | srcCont | Messaggi |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->

<!--#include virtual="/components/alert.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>

<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>

<script src="/lib/lib_script_common.js" DEFER ></script>
<!--#include virtual="/components/selbox.asp"-->
<body>
<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"
%>
<h2>Ricerca Effetti per Inserimento in Contabile</h2>
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h2>
<%
If Message <> "" Then 
	Select Case Message 
	Case "INSNOSEL": InsertAlert "E' necessario specificare gli effetti da inserire nella distinta selezionandoli dalla lista","E"
	End Select
End If
%>
<form action="EffCerca.asp?<%=PackIdInfo%>" method="POST" class="autoform">
	<input type="hidden" name="abi" value="<%=Abi%>">	<input type="hidden" name="cab" value="<%=Cab%>">
	<table class="riepilogo">
		<col class="t"><col><col class="t"><col>
		<th colspan="6">Ricerca per Dati Effetto</th>
		<tr>
			<td nowrap>Data Scadenza</td>
			<td nowrap><input type="text" class="in" req="1" val="dat" name="srcScad" value="<%If srcImp<>"" Then Response.Write(srcScad)%>" label="Data Scadenza" size="10"></td>
			<td nowrap>Importo</td>
			<td nowrap>
				<input type="text" class="in" req="1" val="cur" divi="divbox" name="srcImp" value="<%If srcImp<>"" Then Response.Write(srcImp)%>" label="Importo Effetto" size="14">&nbsp; 
			  <select id="divbox" name="srcDiv">
					<option value="EUR"<%If srcDiv="EUR" Or srcDiv="" Then Response.Write("SELECTED")%>>EUR</option>			  
					<option value="LIT"<%If srcDiv="LIT" Then Response.Write("SELECTED")%>>LIT</option>
			  </select>
			</td>
		</tr>
		<tr>
			<td nowrap>Contratto</td>
			<td nowrap colspan="3"><input type="text" class="in" val="num" name="srcCont" value="<%If srcCont<>"" Then Response.Write(srcCont)%>" label="Contratto" size="16" maxlength="16"></td>
		</tr>
		<tr>
			<td colspan="6" class="buttonbox aC"><input type="submit" value="Ricerca Effetti"></td>
		</tr>
	</table>
	<input type="hidden" name="IdDist" value="<%=IdDist%>">
</form>
<form action="EffCerca.asp?<%=PackIdInfo%>" method="POST" class="autoform">
	<input type="hidden" name="abi" value="<%=Abi%>">	<input type="hidden" name="cab" value="<%=Cab%>">
	<table class="riepilogo">
		<col class="t"><col>
		<th colspan="6">Ricerca per Progessivo</th>
		<tr>
			<td nowrap>Progressivo</td>
			<td nowrap><input type="text" class="in" req="1" val="num" name="srcProg" value="<%If srcProg<>"" Then Response.Write(srcProg)%>" label="Progressivo" size="12" maxlength="12"></td>
		</tr>
		<tr>
			<td colspan="2" class="buttonbox aC"><input type="submit" value="Ricerca Effetti"></td>
		</tr>
	</table>
	<input type="hidden" name="IdDist" value="<%=IdDist%>">
</form>


<%
If (srcScad <> "" And srcImp <> "") Or srcProg <> "" Then 
	%>
	<form action="DISTContEffIns.asp?<%=PackIdInfo%>" method="POST">
		<input type="hidden" name="abi" value="<%=Abi%>">		<input type="hidden" name="cab" value="<%=Cab%>">
		<input type="hidden" name="srcScad" value="<%=srcScad%>">
		<input type="hidden" name="srcImp" value="<%=srcImp%>">
		<input type="hidden" name="srcDiv" value="<%=srcDiv%>">
		<input type="hidden" name="srcCont" value="<%=srcCont%>">
		<input type="hidden" name="IdDist" value="<%=IdDist%>">
	<%
	APPCopen 
	If srcProg <> "" Then
		APPCsend "S","RICERCAEFFETTIPROGRESSIVO", srcProg, abi, cab
		APPCrecv "eOrg","eTPro","eIdC","eIdV"
		If ReturnCode <> 1 Then
			%>
			<input type="hidden" name="listEffetti" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>">
			<table class="riepilogo">
				<th>Risultato Ricerca</th>
				<tr>
					<td class="aC"><b><%=eIdC & "&nbsp;" & eIdV%></b></td>
				</tr>
				<tr class="buttonbox">
					<td><input type="submit" value="Inserisci questo effetto"></td>
				</tr>	
			</table>
			<%
		Else
			InsertAlert "Non è stato trovato nessun effetto con il progressivo da vuoi indicato.","E"			
		End If
		APPCclose
			
	Else
		APPCsend "M","RICERCAEFFETTI", ImportoAS400(srcImp,srcDiv),DataAS400(srcScad),srcDiv,srcCont,abi,cab
		If APPCloop.atEnd Then
			%><!--#include virtual="/components/alert.asp"--><%
			%><br><%
			InsertAlert "La vostra ricerca non ha restituito nessun risultato.","E"
		Else 
			%>
			<table class="lista">
				<thead>
					<tr class="ttl">
						<th colspan="11" id="titles">Risultati Ricerca</th>
					</tr>
					<col class="aC"><col class="fId"><col class="fTxt"><col class="fCur">
					<col class="fDat"><col class="fDat"><col class="fTxt"><col class="fTxt">
					<tr class="hdr">
						<td nowrap><%InsertSelBox("listEffetti")%></td>
						<td nowrap>Effetto</td>
						<td nowrap>Trassato</td>
						<td nowrap>Importo</td>
						<td nowrap>Data emissione</td>
						<td nowrap>Data scadenza</td>
						<td nowrap>Ufficio</td>
						<td nowrap>Banca</td>
						<td nowrap>Richiamato</td>
					</tr>
				</thead>	
			<%
			Do While Not APPCloop.atEnd
				APPCrecv "eOrg","eTPro","eIdC","eIdV",_
				    "eCognomeTra","eNomeTra",_
			  	    "eImporto","eNomeBanca","eDataEmiss","eDataScad",_
			  	    "eNomeUff","eInDistintaRichiamo"
				%>
				<tr>
					<td nowrap><input type="checkbox" name="listEffetti" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>"></td>
					<td nowrap><a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%>&nbsp;<%=eIdV%></a></td>
					<td nowrap><%=eCognomeTra & " " & eNomeTra%></td>
					<td nowrap><%=SistemaCont(eImporto,srcDiv)%>&nbsp;<%=OutDiv(srcDiv)%></td>
					<td nowrap><%=SistemaData(eDataEmiss)%></td>
					<td nowrap><%=SistemaData(eDataScad)%></td>
					<td nowrap><%=eNomeUff%></td>
					<td nowrap><%=eNomeBanca%></td>
					<%If eInDistintaRichiamo = "S" Then %>
						<td nowrap bgcolor="red" align="center"><b>SI</b></>
					<% Else %>
						<td align="center">No</td>
					<% End If %>
				</tr>
				<%
			Loop		
			%>
				<tr>
					<td class="buttonbox aL" colspan="9"><input type="submit" value="Inserisci"> nella distinta gli effetti selezionati</td>
				</tr>
			</table>
			<%
		End If
	End If   
	%>
	</form>
	<%
End If
%>
<% ReturnUrl = "DistContDett.asp?" & PackIdInfo & "&IdDist=" & IdDist %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




