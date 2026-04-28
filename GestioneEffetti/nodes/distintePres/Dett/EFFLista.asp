 <%
'§:  id:99 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA              S  06  01  20010910
' GIVEBRUCIANTIOUTDISTINTA  M  06  01  20010910
'*********************************************************************
' Id_User | Org | IdUra | IdDist | 
'*********************************************************************
%>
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

<script src="/lib/lib_script_common.js" DEFER ></script>
<body>

<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"

APPCopen


APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv null,null,null,null,null,null,_
				 null,null,null,null,null,null,_
				 null,null,null,_
         null,null,"dDivisa"

%>
<h2>Effetti inseribili nella distinta</h2>
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h2>

<form action="DistPresEffIns_xt.asp" method="POST" id="fDist">

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="7">Lista Effetti</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fTxt"><col class="fCur"><col class="fDat">
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Effetto</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Scadenza</td>
	</tr>
</thead>
<%
APPCsend "M","GIVEBRUCIANTIOUTDISTINTA", Org,IdUra,dDivisa
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd 
		APPCrecv "eOrg","eTPro","eIdC","eIdV",_
		    "eCognomeTrass","eNomeTrass","eImporto","eABI","eCAB","eDataScad"
		%>
				
		<tr>		
			<td nowrap><input type="checkbox" name="listEffSel" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV %>"></td>
			<td nowrap><a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & eTPro & eIdC & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%>&nbsp;<%=eIdV%></a></td>			
			<td nowrap><%=eCognomeTrass & "," & eNomeTrass%></td>
			<td nowrap><%=SistemaCont(eImporto,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
			<td nowrap><%=SistemaData(eDataScad)%></td>
		</tr>
		<%
	Loop
Else
%>
	<tr><td colspan="7" class="aC">Non sono presenti effetti inseribili in questa distinta.</td></tr>
<%
End If

APPCclose
%>
	<tr>
		<td colspan="7" class="buttonbox">
				<input type="hidden" name="Id_User" value="<%=Id_User%>">
				<input type="hidden" name="IdDist" value="<%=IdDist%>">
				<input type="hidden" name="Org" value="<%=Org%>">
				<input type="hidden" name="IdUra" value="<%=IdUra%>">
				<input type="submit" value="Inserisci effetti selezionati">  
			</form>
		</td>
	</tr>
</table>

<% ReturnUrl = "DistPresDett.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra & "&IdDist=" & IdDist %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




