<%
'§:  id:113 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTERESO   M  06  01  20010919  
' GIVEUFFICI         M  06  01  20010919  
'*********************************************************************
' Id_User | Org | IdUra | Message |
'*********************************************************************
' NODE: DIST_RESO_GEST |
' NODE_TO : DIST_RESO_DETT |
'*********************************************************************
%>
<% Response.Expires = -1 %>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% If Not ValidateUser Then RedirectLogin %>
<% ImportGetPostVars %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>

<!--#include virtual="/components/alert.asp"-->

<script>boxes = ["New"]; keys = ["bDel","bNew","bSend","bGet"];</script>
<script DEFER >
	function hideGroup(group) { for (i=0;i<group.length;i++) sDisp(a(group[i]),false); }
	function showOne(id) { hideGroup(boxes);	sDisp(a(id),true); }
 
	function updKeys(e) {
		hideGroup(keys);
		switch (e.stato) {
		case "A": sDisp(a("bDel"),true); sDisp(a("bSend"),true); sDisp(a("bNew"),true); break;
		case "H": sDisp(a("bGet"),true);		
		case "C": 
		default : sDisp(a("bNew"),true);
		}		
	}
</script>
<body onload="updKeys(radioSel(a('IdDist')))">
<h2>Distinte di Reso</h2> 
<%
Select Case Message
Case "GETOK": InsertAlert "La distinta e' stata ripresa in carico da questo ufficio.","O"
End Select
%>
<form method="POST" id="fDist">

<table class="lista">
	<thead>
		<tr class="ttl">
			<th colspan="10">Lista Distinte</th>
		</tr>
		<col class="aC"><col class="fId"><col class="fDat"><col class="fId"><col class="fDat">
		<col class="fNum"><col class="fCur"><col class="fTxt"><col class="fTxt">
		<tr class="hdr">
			<td nowrap colspan="2">&nbsp;</td>
			<td nowrap colspan="2">Predisposizione</td>
			<td nowrap>Invio</td>
			<td nowrap colspan="2">Allegati</td>
			<td nowrap colspan="3">&nbsp;</td>
		</tr>
		<tr class="hdr">
			<td nowrap>&nbsp;</td>
			<td nowrap>Anno/Numero</td>
			<td nowrap>Data</td>
			<td nowrap>Addetto</td>
			<td nowrap>Data</td>
			<td nowrap>Num</td>
			<td nowrap>Totale</td>
			<td nowrap>Stato</td>
			<td nowrap>Destinatario</td>
			<td nowrap>Cluster</td>
		</tr>
	</thead>
<%
baseLinkDett = "/nodes/xt_nodeEnter.asp?ID__=" & Id_User & "&TO__=DIST_RESO_DETT&SF__Org=" & Org & "&SF__IdUra=" & IdUra

DBopen
APPCopen       

APPCsend "M", "GIVEDISTINTERESO"
If Not APPCloop.atEnd Then

	isFirst = True
	Do While Not APPCloop.atEnd
		APPCrecv "Anno","Numero","NomeUfficioDest",_
				"AddPred","DataPred","DataInvio","AddRic","DataRic","DataArch",_
				"Allegati","ImpAllegati","Divisa","Stato" ,"descrCluster"	
		%>
		<tr>		
			<td nowrap><input type="radio" onclick="updKeys(this)" name="IdDist" value="<%=Anno & "|" & Numero%>" stato="<%=Stato%>" <%If isFirst Then Response.Write(" CHECKED")%>></td>
			<td nowrap><a href="<%=baseLinkDett%>&FW__IdDist=<%=Anno & "|" & Numero%>"><%=Anno%>/<%=Numero%></a></td>
			<td nowrap><%=SistemaData(DataPred)%></td>
			<td nowrap><%=AddPred%></td>
			<td nowrap><%=SistemaData(DataInvio)%></td>
			<td nowrap><%=Int(Allegati)%></td>
			<td nowrap><%=SistemaCont(ImpAllegati,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
			<td nowrap><%=Decodifica(Stato,"DISTstato")%></td>
			<td nowrap><%=NomeUfficioDest%></td>
			<% if trim(descrCluster) <> "" then %>
			<td nowrap style="background-color:lightsalmon;"><b><%=trim(descrCluster)%></b></td>
			<%else%>
			<td nowrap>&nbsp;</td>
			<%end if%>
		</tr>
		<%
		isFirst = False
	Loop
Else
%>
	<tr><td colspan="10" class="aC">Non sono presenti distinte</td></tr>
<%
End If
%>
	<tr>
		<td colspan="10" class="buttonbox">
			<table>
				<tr>
					<td class="aR">
						<input type="hidden" name="Id_User" value="<%=Id_User%>">
						<input type="hidden" name="Org" value="<%=Org%>">
						<input type="hidden" name="IdUra" value="<%=IdUra%>">
			
						<input type="submit" id="bDel" value="Elimina" onclick="if (confirm('Siete sicuri di voler eliminare questa distinta ?')) a('fDist').action='DISTResoDel_xt.asp'; else return false; ">
						<input type="submit" id="bSend" value="Completa" onclick="a('fDist').action='DISTResoComp_xt.asp'">  
						<input type="submit" id="bGet" value="Riprendi in Carico" onclick="a('fDist').action='DISTResoRiassegna_xt.asp'">  
					</form>
				</td>
				<td class="aL">
					<form action="DISTResoIns_xt.asp" method="post" id="fNewDist">
						<input type="hidden" name="Id_User" value="<%=Id_User%>">
						<input type="hidden" name="Org" value="<%=Org%>">
						<input type="hidden" name="IdUra" value="<%=IdUra%>">
						<input type="hidden" name="IdDest" id="fDest">
						<input type="hidden" name="CodiceCartolarizzazione" id="fCodiceCartolarizzazione">
						<input type="button" id="bNew" value="Nuova" onclick="showOne('New');">
					</form>
				</td>
			</tr>
		</table>
	</tr>
</table>
<br>
<%'------------------------------ s: NUOVA DISTINTA ---------------------------------- %>
<table class="riepilogo" id="New" style="display:none;">
	<col class="t"><col>
	<th colspan="4">Nuova Distinta</th>
	<tr>
		<td>Ufficio di Destinazione</td>
		<td>
			<select name="selUraDest" onchange="if (this.value == '101|048') sDisp(a('objCessione'), true); else sDisp(a('objCessione'), false);">
				<%
				APPCsend "M","GIVEUFFICI"
				Do While Not APPCloop.atEnd
					APPCrecv "uffOrg","uffIdUra","uffNome","uffSede"
					If getUfficio(uffOrg,uffIdUra) <> "INC" Then
						%><option value="<%=uffOrg%>|<%=uffIdUra%>"><%=uffNome%></option><%
					End If
				Loop
				%>
			</select>
		</td>
	</tr>
	<tr id="objCessione" style="display:none;">
		<td>Cessione:</td>
		<td>
			<select name="selCodiceCartolarizzazione">
			    <option value="">-- nessuna indicazione, tutti i valori --</option>  
				<option value="S0100">ANACAP (e/e FBS)</option>
				<option value="S0200">HOIST (e/e TRC)</option>
			</select>
		</td>
	</tr>
	<tr>
		<td colspan="2" class="buttonbox">
			<input type="button" value="Crea Distinta" onclick="a('fDest').value = a('selUraDest').value; a('fCodiceCartolarizzazione').value = a('selCodiceCartolarizzazione').value; a('fNewDist').submit();">
			<input type="button" value="Annulla" onclick="sDisp(a('New'),false);">
		</td>
	</tr>
<table>
<%'------------------------------ e: NUOVA DISTINTA ---------------------------------- %>
<%
APPCclose
DBclose
%>

<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




