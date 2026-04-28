 <%
'§:  id:109 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA         M  06  01  20010920
' GIVEEFFETTIDARESO    M  06  01  20010920
'*********************************************************************
' Id_User | Org | IdUra | IdDist | 
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>

<script src="/lib/lib_script_common.js" DEFER ></script>
<body>

<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"

APPCopen
%>
<h2>Effetti inseribili nella distinta di reso</h2>
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h4>
<form action="DistResoEffIns_xt.asp" method="POST" id="fDist">

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="8">Lista Effetti</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fTxt"><col class="fCur">
	<col class="fDat"><col class="fFlag"><col class="fFlag">
	<tr class="hdr">
		<td nowrap colspan="5">&nbsp;</td>
		<td nowrap colspan="2">Stato</td>
		<td nowrap>&nbsp;</td>
	</tr>
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Effetto</td>
		<td nowrap>Cliente</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Scadenza</td>
		<td nowrap>Effetto</td>
		<td nowrap>Incasso</td>
	</tr>
</thead>
<%
	APPCsend "S","GIVEDISTINTA", Anno,Numero
	APPCrecv null,null,null,null,"dOrgDest","dIdUraDest"

If cluster <> "" then
    cluster = split(cluster," - ")
    APPCsend "M","GIVEEFFDARESOCEDUTI", "B",dOrgDest,dIdUraDest,cluster(0)
else
	APPCsend "M","GIVEEFFETTIDARESO", "B",dOrgDest,dIdUraDest
end if

	DBopen
	If Not APPCloop.atEnd Then
		Do While Not APPCloop.atEnd
			APPCrecv "eOrg","eTPro","eIdC","eIdV",_
    			"eStato","eDataVarStato","eStatoInc",_
	 		    "eDivisa","eImporto","eDataScad","eNomeCli",_
	 		    "eCognomeTrassato","eNomeTrassato" %>
			<tr>		
				<td nowrap><input type="checkbox" name="listEffSel" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV %>"></td>
				<td nowrap><a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%>&nbsp;<%=eIdV%></a></td>			
				<td nowrap><%=eNomeCli%></td>
				<td nowrap><%=eCognomeTrassato & " " & eNomeTrassato%></td>
				<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
				<td nowrap><%=SistemaData(eDataScad)%></td>
				<td nowrap><%=Decodifica(eStato,"effStato")%></td>
				<td nowrap><%=Decodifica(eStatoInc,"effStatoInc")%></td>
			</tr>
			<%
		Loop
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
		<%
	Else
	%>
	<tr><td colspan="7" class="aC">Non sono presenti effetti inseribili in questa distinta.</td></tr>
	<%
End If
APPCclose
DBclose
	
%>
</table>

<% ReturnUrl = "DistResoDett.asp?" & PackIdInfo &  "&IdDist=" & IdDist %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




