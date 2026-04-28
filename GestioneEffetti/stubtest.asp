<%
'§:  id:167 § cat:PAGE § help:1 § ver:1.0
'*********************************************************************
' GIVEDISTINTEPRESENTAZ    M  01  01  20010611
'*********************************************************************
%>
<% Response.Expires = -1 %>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
<body>

<h2>Prova APPC_test</h2>
<table class="lista" id="lDist">
<thead>
	<tr class="ttl">
		<th colspan="11">Lista Distinte</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fId"><col class="fDat"><col class="fId"><col class="fDat">
	<col class="fId"><col class="fCur"><col class="fFlag"><col class="fTxt"><col class="fTxt">
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Anno/Numero</td>
		<td nowrap>Org/Ura Dest.</td>
		<td nowrap>Data Predisp.</td>
		<td nowrap>Add. Predisp.</td>
		<td nowrap>Data Invio</td>
		<td nowrap>Add. Ric.</td>
		<td nowrap>Imp. Allegati</td>
		<td nowrap>Brucianti?</td>
		<td nowrap>Stato</td>
		<td nowrap>Esito</td>
	</tr>
</thead>
<%
APPCopen

APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv "dOrg","dIdUra","dOrgDest","dIdUraDest",_
         "dAddPred","dDataPred","dAddRic","dDataInvio",_
         "dDivisa","dImportoAlleg","dhaveBruc",_
         "dABI","dCAB","dTipo","dConto","dStato"

APPCclose


APPCsend "M", "GIVEDISTINTEACCOMP" , Org,IdUra
If Not APPCloop.atEnd Then

	isFirst = True
	Do While Not APPCloop.atEnd
		APPCrecv "Anno","Numero","OrgUraDest","IdUraDest", _
						 "AddPred","DataPred","AddRic","DataInvio",_
						 "Divisa","ImpAllegati","haveBruc","Stato","Esito"	
		%>
		<tr>		
			<td nowrap><input type="radio" name="FW__IdDist" value="<%=Anno & Numero%>"<%If isFirst Then Response.Write(" CHECKED")%>></td>
			<td nowrap><a href="<%=baseLinkDett%>&FW__IdDist=<%=Anno & Numero%>"><%=Anno%>/<%=Numero%></a></td>
			<td nowrap><%=OrgUraDest%> - <%=IdUraDest%></td>
			<td nowrap><%=SistemaData(DataPred)%></td>
			<td nowrap><%=AddPred%></td>
			<td nowrap><%=SistemaData(DataRic)%></td>
			<td nowrap><%=AddRic%></td>
			<td nowrap><%=SistemaCont(ImpAllegati,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
			<td nowrap><%If haveBruc="S" Then: Response.Write("s&#236;") :Else: Response.Write("no") :End If%></td>	
			<td nowrap><%=Stato%></td>
			<td nowrap><%=Esito%></td>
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
</table>                  

<%
APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv "dOrg","dIdUra","dOrgDest","dIdUraDest",_
         "dAddPred","dDataPred","dAddRic","dDataInvio",_
         "dDivisa","dImportoAlleg","dhaveBruc",_
         "dABI","dCAB","dTipo","dConto","dStato"

DBopen
ddecStato = Decodifica(dStato,"DISTstato")
ddecTipo  = Decodifica(dTipo,"DISTtipo")
DBclose

'APPCsend "S","GIVEBANCAPRES", dABI,dCAB
'APPCrecv null,null,"dbDesc",null,"dbConto"

%>
<table class="riepilogo">
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<th colspan="6">Dati Distinta</th>
	<tr>
		<td nowrap>Tipo</td>
		<td nowrap><%=ddecTipo%></td>
		<td nowrap>Stato</td>
		<td nowrap><%=ddecStato%></td>
		<td nowrap>Allegati</td>
		<td nowrap><%=SistemaCont(dImportoAlleg,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
	</tr>
	<tr>
		<td nowrap>Predisposta da</td>
		<td nowrap><%=dAddPred%></td>
		<td nowrap>In Data</td>
		<td nowrap><%=SistemaData(dDataPred)%></td>
		<td nowrap>Destinata all'addetto</td>
		<td nowrap><%=dAddRic%></td>
	</tr>
	<tr>
		<td nowrap>Mittente</td>
		<td nowrap><%=dOrg%>/<%=dIdUra%></td>
		<td nowrap>Destinatario</td>
		<td nowrap colspan="2"><%=dOrgDest%>/<%=dIdUraDest%></td>
	</tr>
	<tr>
		<td nowrap>Ha effetti brucianti ?</td>
		<td nowrap><%If dhaveBruc="S" Then: Response.Write("s&#236;") :Else: Response.Write("no") :End If%></td>
		<td nowrap>Banca presentazione</td>
		<td nowrap colspan="2"><%=dABI%>/<%=dCAB%>&nbsp;:&nbsp;<%=dbDesc%>, conto&nbsp;<%=dbConto%></td>
	</tr>
</table>

<% APPCclose %>

<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




