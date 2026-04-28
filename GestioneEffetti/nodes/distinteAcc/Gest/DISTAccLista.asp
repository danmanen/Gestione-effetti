<%
'§:  id:79 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTEACCOMPUFFICIO    M  06  01  20010903
'*********************************************************************
' Id_User | Org | IdUra |
'*********************************************************************
' NODE: DIST_ACC_GEST |
' NODE_TO : DIST_ACC_DETT |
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

<script>keys = ["bDel","bNew","bSend","bTake"];</script>
<script DEFER >
	function hideGroup(group) { for (i=0;i<group.length;i++) sDisp(a(group[i]),false); }
	function showOne(id) { hideGroup(boxes);	sDisp(a(id),true); }
 
	function updKeys(e) {
		hideGroup(keys);
		switch (e.stato) {
		case "A": sDisp(a("bDel"),true); if (e.bruc!="S") sDisp(a("bSend"),true); 
		case "C": 
		default : sDisp(a("bNew"),true); break;
		case "H": sDisp(a("bTake"),true);
		}		
	}

	function postDist(mode) {
		f = a("fDist");
		if (mode=="S") {		
			n = newEl("INPUT", { type:"hidden", name:"DatiUraDest", value:"<%=Join(Array(Org,IdUra),"|")%>" }  );                                                   
			f.appendChild(n);
			f.action = "DISTAccInvia_xt.asp";
		}
		else {
			f.action="/nodes/xt_nodeEnter.asp?<%=PackIdInfoNodes%>&TO__=DIST_SET_IN_PREPARAZIONE";
			radioSel(a("IdDist")).name = "FW__listDist";		
		}
		f.submit();
	}      
	
</script>
<script language="JavaScript">
	function toggleDisplay(){
		var me = document.getElementById('divTipoRicerca');
		if (me.style.display=="block"){
			me.style.display="none";
			me.style.visibility="visible";
			}
		else {
			me.style.display="block";
			me.style.visibility="visible";
			}
		}
</script>
<body onload="updKeys(radioSel(document.all['IdDist']))">
<h2>Distinte di Accompagnamento</h2>

<!--#include virtual="/components/alert.asp"-->
<%	
If LastOp = "SEND" Then
	strAlert = ""
	If presDistLIT <> "" Or presDistEur <> "" Then
		strAlert = strAlert & "Nella distinta di accompagnamento di cui avete richiesto la presentazione erano presenti alcuni effetti brucianti.<br>Questi effetti sono stati automaticamente inseriti in delle distinte di presentazione." &_
		                      "<br>Distinte di presentazione create:<br>"
		                      
		If presDistLIT <> "" Then
			ImportPackedVars presDistLIT, Array("presAnnoLIT","presNumeroLIT"), "|"
			strAlert = strAlert & "<b>" & presAnnoLIT & " / " & presNumeroLIT & "</b><br>"
		End If
		If presDistEUR <> "" Then
			ImportPackedVars presDistEUR, Array("presAnnoEUR","presNumeroEUR"), "|"
			strAlert = strAlert & "<b>" & presAnnoEUR & " / " & presNumeroEUR & "</b><br>"
		End If
		
		If noeffDist <> "" Then strAlert = strAlert & "<br>"		
	End If
	
	If noeffDist <> "" Then
		ImportPackedVars noeffDist, Array("noeffAnno","noeffNumero"), "|"
		strAlert = strAlert & "La distinta " & noeffAnno & " / " & noeffNumero & " non è stata inviata come da voi richiesto in quanto tutti gli effetti che conteneva erano brucianti e sono stati spostati in alcune distinte di presentazione lasciandola vuota.<br>"
	End If
  If Not strAlert = "" Then InsertAlert strAlert,"I" 
End If
%>

<form method="POST" id="fDist">

<table class="lista" id="lDist">
<thead>
	<tr class="ttl">
		<th colspan="9">Lista Distinte</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fDat"><col class="fId"><col class="fDat">
	<col class="fNum"><col class="fCur"><col class="fTxt">
	<tr class="hdr">
		<td nowrap colspan="2">&nbsp;</td>
		<td nowrap colspan="2">Predisposizione</td>
		<td nowrap>&nbsp;</td>
		<td nowrap colspan="2">Allegati</td>
		<td nowrap>&nbsp;</td>
	</tr>
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Anno/Numero</td>
		<td nowrap>Data</td>
		<td nowrap>Addetto</td>
		<td nowrap>Data Invio</td>
		<td nowrap>Num</td>
		<td nowrap>Totale</td>
		<td nowrap>Stato</td>
	</tr>
</thead>
<%
baseLinkDett = "/nodes/xt_nodeEnter.asp?ID__=" & Id_User & "&TO__=DIST_ACC_DETT&SF__Org=" & Org & "&SF__IdUra=" & IdUra

DBopen
APPCopen       
APPCsend "M", "GIVEDISTINTEACCOMPUFFICIO" , Org,IdUra
If Not APPCloop.atEnd Then

	isFirst = True
	Do While Not APPCloop.atEnd

		APPCrecv "Anno","Numero","OrgUraDest","IdUraDest", _
						 "AddPred","DataPred","DataInvio","AddRic","DataRic","DataArch",_
						 "Allegati","ImpAllegati","Divisa","Stato"	
		%>
		<tr>		
			<td nowrap><input type="radio" onclick="updKeys(this)" name="IdDist" value="<%=Anno & "|" & Numero%>"<%
			           %> stato="<%=Stato%>" bruc="<%=haveBruc%>" <%If isFirst Then Response.Write(" CHECKED")%>></td>
			<td nowrap><a href="<%=baseLinkDett%>&FW__IdDist=<%=Anno & "|" & Numero%>"><%=Anno%>/<%=Numero%></a></td>
			<td nowrap><%=SistemaData(DataPred)%></td>
			<td nowrap><%=AddPred%></td>
			<td nowrap><%=SistemaData(DataInvio)%></td>
			<td nowrap><%=Int(Allegati)%></td>
			<td nowrap><%=SistemaCont(ImpAllegati,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
			<td nowrap><%=Decodifica(Stato,"DISTstato")%></td>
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
		<td colspan="10" class="buttonbox">
			<table width="100%">
				<tr>
					<td class="aR" width="50%">
						<input type="hidden" name="Id_User" value="<%=Id_User%>">
						<input type="hidden" name="Org" value="<%=Org%>">
						<input type="hidden" name="IdUra" value="<%=IdUra%>">
			
						<input type="button" id="bDel" value="Elimina" onclick="if (confirm('Siete sicuri di voler eliminare questa distinta ?')) {a('fDist').action='DISTAccDel_xt.asp'; a('fDist').submit();}">
						<input type="button" id="bSend" value="Invia" onclick="postDist('S')">  
						<input type="button" id="bTake" value="Riprendi in Carico" onclick="postDist('T')">  
					</form>
				</td>
				<td class="aL" width="50%">
					<!--<form action="DISTAccIns_xt.asp" method="post" id="fNewDist">-->
					<form action="DISTAccGiacenza.asp" method="post" id="fNewDist">
						<input type="hidden" name="Id_User" value="<%=Id_User%>">
						<input type="hidden" name="Org" value="<%=Org%>">
						<input type="hidden" name="IdUra" value="<%=IdUra%>">
						<input type="hidden" name="IdDist" value="new">						
						<input type="button" id="bNew" value="Nuova" onclick="toggleDisplay();location.href='#bottom';">
						<div id="divTipoRicerca" name="divTipoRicerca" style="display:none;visibility:hidden;">
						<hr size="1"/>
						Includi effetti per :<br/>
						<input type="radio" name="tipoRicerca" id="r0" value="0" checked> <label for="r0">addetto</label><br/>
						<input type="radio" name="tipoRicerca" id="r1" value="1"> <label for="r1">ente esterno</label><br/>
						<input type="radio" name="tipoRicerca" id="r2" value="2"> <label for="r2">addetto/ente esterno</label><br/>
						<input type="submit" id="bProsegui" value="Prosegui">
						<a name="#bottom" />
						</div>					
					</form>
				</td>
			</tr>
		</table>
	</tr>
</table>
<%
APPCsend "S","GIVEEFFETTIGIACENZAUGC", Org, IdUra
APPCrecv "nrEffetti","totaleEffetti"
%> <br/>
<table class="lista" id="Table1">
<thead>
	<tr class="ttl"><th colspan="2">Effetti in giacenza</th></tr>
</thead>
<tr>
	<td>Q.t&agrave; totale: <b><%=formatnumber(CLngZero(nrEffetti), 0)%></b></td>
	<td>Importo totale: <b><%=SistemaCont(totaleEffetti,"EUR")%>&nbsp;&euro;</b></td>
</tr>
</table>
<br/>
<%
APPCclose
DBclose
%>

<!--#include virtual="/components/toolbox.asp"-->
</body>
</html>




