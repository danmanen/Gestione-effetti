<%
'§:  id:81 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTACCOMPINV    M  06  01  20010919
'*********************************************************************
' Id_User | Org | IdUra |
'*********************************************************************
' NODE: DIST_ACC_RICEV |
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

<body>
<h2>Distinte di Accompagnamento Ricevute</h2>

<form method="POST" action="/nodes/xt_nodeEnter.asp">

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="8">Lista Distinte</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fDat"><col class="fId"><col class="fDat">
	<col class="fNum"><col class="fCur"><col class="fTxt">
	<tr class="hdr">
		<td nowrap colspan="2">&nbsp;</td>
		<td nowrap colspan="2">Predisposizione</td>
		<td nowrap>Invio</td>
		<td nowrap colspan="2">Allegati</td>
		<td nowrap>&nbsp;</td>
	</tr>
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Anno/Numero</td>
		<td nowrap>Data</td>
		<td nowrap>Addetto</td>
		<td nowrap>Data</td>
		<td nowrap>Num</td>
		<td nowrap>Totale</td>
		<td nowrap>Proprietario</td>
	</tr>
</thead>
<%
DBopen
APPCopen       
APPCsend "M","GIVEDISTACCOMPINV"
If Not APPCloop.atEnd Then

	isFirst = True
	Do While Not APPCloop.atEnd
		APPCrecv "Anno","Numero","NomeUfficio", _
						 "AddPred","DataPred","DataInvio",_
						 "Allegati","ImpAllegati","Divisa"	
		%>
		<tr>		
			<td nowrap><input type="radio" name="FW__listDist" value="<%=Anno & "|" & Numero%>"<%If isFirst Then Response.Write(" CHECKED")%>></td>
			<td nowrap><a href="DistAccRicevDett.asp?<%=PackIdInfo%>&IdDist=<%=Anno & "|" & Numero%>"><%=Anno%>/<%=Numero%></a></td>
			<td nowrap><%=SistemaData(DataPred)%></td>
			<td nowrap><%=AddPred%></td>
			<td nowrap><%=SistemaData(DataInvio)%></td>
			<td nowrap><%=Int(Allegati)%></td>
			<td nowrap><%=SistemaCont(ImpAllegati,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
			<td nowrap><%=NomeUfficio%></td>
		</tr>
		<%
		isFirst = False
	Loop
Else
%>
	<tr><td colspan="8" class="aC">Non sono presenti distinte</td></tr>
<%
End If
%>
	<tr>
		<td colspan="8" class="buttonbox">
			<input type="hidden" name="ID__" value="<%=Id_User%>">
			<input type="hidden" name="SF__Org" value="<%=Org%>">
			<input type="hidden" name="SF__IdUra" value="<%=IdUra%>">
			<input type="hidden" name="TO__" id="dTo">
			
			<input type="submit" value="Archivia" onclick="a('dTo').value='DIST_SET_ARCHIVIATO'">
			<input type="submit" value="Respingi" onclick="a('dTo').value='DIST_RIFIUTA'">    
		</td>
	</tr>
</table>
</form>

<%
APPCclose
DBclose
%>

<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




