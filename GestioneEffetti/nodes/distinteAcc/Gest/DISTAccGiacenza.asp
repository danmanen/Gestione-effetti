<% Response.Expires = -1 %>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_DB_NSR.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
<!--#include virtual="/components/selbox.asp"-->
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
<body>
<h2>Distinte di Accompagnamento</h2>

<form action="DISTAccGiacenzaDett.asp" method="post" id="fNewDist">
<%
DBopen
NSR_DBopen
APPCopen 
select case tipoRicerca
case 0 %>
	<table class="lista" id="lDist">
	<thead>
		<tr class="ttl">
			<th colspan="9">Effetti in giacenza per Addetto</th>
		</tr>
		<col class="aC"><col class="fNum"><col class="fCur"><col class="fTxt">
		<tr class="hdr">
			<td nowrap>&nbsp;</td>
			<td nowrap>Quantit&agrave;</td>
			<td nowrap>Importo Totale</td>
			<td nowrap>Addetto</td>
		</tr>
	</thead>
<%	APPCsend "M", "GIVEEFFETTICARICATIALLADD", Org,IdUra
	If Not APPCloop.atEnd Then 
		isFirst = True
		Do While Not APPCloop.atEnd
			APPCrecv "eNumero","eImporto","eAddetto" %>
			<tr>		
				<td nowrap><input type="radio" name="itemID" id="itemID" value="<%=eAddetto%>"<% if isFirst then response.write(" checked")%>></td>
				<td nowrap><%=Int(eNumero)%></td>
				<td nowrap><%=SistemaCont(eImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
				<td nowrap><%=ReadNomeAddettoNSR(eAddetto)%></td>
			</tr>
		<%	isFirst = False
		Loop
	Else %>
		<tr><td colspan="10" class="aC">Nessun effetto trovato in base ai parametri di ricerca</td></tr>
<%	End If
	response.write "</table>"
	
case 1 %>
	<table class="lista" id="lDist">
	<thead>
		<tr class="ttl">
			<th colspan="10">Effetti in giacenza per Ente Esterno</th>
		</tr>
		<col class="aC"><col class="fNum"><col class="fCur"><col class="fTxt">		
		<tr class="hdr">
			<td nowrap>&nbsp;</td>
			<td nowrap>Quantit&agrave;</td>
			<td nowrap>Importo Totale</td>
			<td nowrap>Ente Esterno</td>
		</tr>
	</thead>
<%	APPCsend "M", "GIVEEFFETTICARICATIALLE/E", Org,IdUra
	If Not APPCloop.atEnd Then 
		isFirst = True
		Do While Not APPCloop.atEnd
			APPCrecv "eNumero","eImporto","eIdEE","eEERagSoc" %>
			<tr>		
				<td nowrap><input type="radio" name="itemID" id="itemID" value="<%=eIdEE%>"<% if isFirst then response.write(" checked")%>></td>
				<td nowrap><%=Int(eNumero)%></td>
				<td nowrap><%=SistemaCont(eImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
				<td nowrap><%=eIdEE & " - " & eEERagSoc %></td>
			</tr>
		<%	isFirst = False
		Loop
	Else %>
		<tr><td colspan="10" class="aC">Nessun effetto trovato in base ai parametri di ricerca</td></tr>
<%	End If
	response.write "</table>"
	
case 2 %>
	<table class="lista" id="lDist">
	<thead>
		<tr class="ttl">
			<th colspan="10">Effetti in giacenza per Addetto / Ente Esterno</th>
		</tr>
		<col class="aC"><col class="fNum"><col class="fCur"><col class="fTxt"><col class="fTxt">
		<tr class="hdr">
			<td nowrap>&nbsp;</td>
			<td nowrap>Quantit&agrave;</td>
			<td nowrap>Importo Totale</td>
			<td nowrap>Addetto</td>
			<td nowrap>Ente Esterno</td>
		</tr>
	</thead>
<%	APPCsend "M", "GIVEEFFETTICARICATIALLADDE/E", Org,IdUra
	If Not APPCloop.atEnd Then 
		isFirst = True
		Do While Not APPCloop.atEnd
			APPCrecv "eNumero","eImporto","eAddetto","eIdEE","eEERagSoc" %>
			<tr>		
				<td nowrap><input type="radio" name="itemID" id="itemID" value="<%=eAddetto & "|" & eIdEE%>"<% if isFirst then response.write(" checked")%>></td>
				<td nowrap><%=Int(eNumero)%></td>
				<td nowrap><%=SistemaCont(eImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
				<td nowrap><%=ReadNomeAddettoNSR(eAddetto)%></td>
				<td nowrap><%=eIdEE & " - " & eEERagSoc %></td>
			</tr>
		<%	isFirst = False
		Loop
	Else %>
		<tr><td colspan="10" class="aC">Nessun effetto trovato in base ai parametri di ricerca</td></tr>
<%	End If
	response.write "</table>"
	
end select
%>
<br/>
	<input type="hidden" name="Id_User" value="<%=Id_User%>">
	<input type="hidden" name="Org" value="<%=Org%>">
	<input type="hidden" name="IdUra" value="<%=IdUra%>">
	<input type="hidden" name="IdDist" value="<%=IdDist%>">	
	<input type="hidden" name="tipoRicerca" value="<%=tipoRicerca%>">	
	<input type="submit" name="bProsegui" id="bProsegui" value="Prosegui">
</form>
<%
APPCclose
DBclose
NSR_DBclose
ReturnUrl = "/nodes/distinteAcc/Gest/DistAccLista.asp?Id_user=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra 
%>
<!--#include virtual="/components/toolbox.asp"-->
</body>
</html>




