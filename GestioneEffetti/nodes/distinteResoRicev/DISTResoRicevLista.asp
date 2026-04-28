<%
'§:  id:115 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTERESOUFFICIO    M  06  01  20010919
'*********************************************************************
' Id_User | Org | IdUra |
'*********************************************************************
' NODE: DIST_RESO_RICEV | 
' NODE_TO : DIST_RIFIUTA | DIST_ARCHIVIA |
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

<body>
<h2>Distinte di Reso Ricevute</h2>

<form method="POST" action="/nodes/xt_nodeEnter.asp?<%=PackIdInfoNodes%>">

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="9">Lista Distinte</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fDat"><col class="fId"><col class="fDat"><col class="fId">
	<col class="fDat"><col class="fNum"><col class="fCur"><col class="fTxt">
	<tr class="hdr">
		<td nowrap colspan="2">&nbsp;</td>
		<td nowrap colspan="2">Predisposizione</td>
		<td nowrap>Invio</td>
		<td nowrap colspan="2">Ricezione</td>
		<td nowrap colspan="2">Allegati</td>
	</tr>
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Anno/Numero</td>
		<td nowrap>Data</td>
		<td nowrap>Addetto</td>
		<td nowrap>Data</td>
		<td nowrap>Data</td>
		<td nowrap>Addetto</td>
		<td nowrap>Num</td>
		<td nowrap>Totale</td>
	</tr>
</thead>
<%
DBopen
APPCopen       

APPCsend "M","GIVEDISTINTERESOUFFICIO", Org,IdUra
If Not APPCloop.atEnd Then

	isFirst = True
	Do While Not APPCloop.atEnd

		APPCrecv "Anno","Numero","OrgUraDest","IdUraDest", _
						 "AddPred","DataPred","DataInvio","AddRic","DataRic","DataArchiv",_
						 "Allegati","ImpAllegati","Divisa"
		%>
		<tr>		
			<td nowrap><input type="radio" name="FW__listDist" value="<%=Anno & "|" & Numero%>"<%If isFirst Then Response.Write(" CHECKED")%>></td>
			<td nowrap><a href="DistResoRicevDett.asp?<%=PackIdInfo%>&IdDist=<%=Anno & "|" & Numero%>"><%=Anno%>/<%=Numero%></a></td>
			<td nowrap><%=SistemaData(DataPred)%></td>
			<td nowrap><%=AddPred%></td>
			<td nowrap><%=SistemaData(DataInvio)%></td>
			<td nowrap><%=SistemaData(DataRic)%></td>
			<td nowrap><%=AddRic%></td>
			<td nowrap><%=Int(Allegati)%></td>
			<td nowrap><%=SistemaCont(ImpAllegati,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
		</tr>
		<%
		isFirst = False
	Loop
	%>
	<tr>
		<td colspan="9" class="buttonbox">
			<input type="hidden" name="TO__" id="dTo">
			
			<input type="submit" value="Valida" onclick="a('dTo').value='DIST_ARCHIVIA'">
			<input type="submit" value="Rifiuta" onclick="a('dTo').value='DIST_RIFIUTA'">  
		</td>
	</tr>
	<%
	Else
	%>
	<tr><td colspan="9" class="aC">Non sono presenti distinte</td></tr>
	<%
	End If
  %>
</table>
</form>

<%
APPCclose
DBclose
%>

<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




