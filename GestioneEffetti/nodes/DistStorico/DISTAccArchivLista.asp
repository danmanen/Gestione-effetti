<%
'§:  id:129 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTACCOMPARCHIVIATE    M  06  01  20011024
'*********************************************************************
' Id_User | Org | IdUra |
'*********************************************************************
' NODE: DIST_ACC_ARCHIV |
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
<script language="javascript">
	function FiltraAnnoIniziale()
	{

	location.href="DISTAccArchivLista.asp?<%=PackIdInfo()%>&AnnoIniziale=" + AnnoIniziale.options[AnnoIniziale.selectedIndex].value;
	}
</script>
<body>

<h2>Distinte di Accompagnamento Archiviate </h2>

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="9">Lista Distinte</th>
	</tr>
	<col class="fId"><col class="fDat"><col class="fId">
	<col class="fDat"><col class="fDat"><col class="fId">
	<col class="fNum"><col class="fCur">
	<tr class="hdr">
		<td nowrap></td>
		<td nowrap colspan="2">Predisposizione</td>
		<td nowrap>Invio</td>
		<td nowrap colspan="2">Ricezione</td>
		<td nowrap colspan="2">Allegati</td>
	</tr>
	<tr class="hdr">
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
AnnoIniziale="02"
DBopen
APPCopen       
APPCsend "M", "GIVEDISTACCOMPARCHIVIATE"
If Not APPCloop.atEnd Then

	isFirst = True
	
	Do While Not APPCloop.atEnd
		APPCrecv "Anno","Numero","OrgUraDest","IdUraDest", _
						 "AddPred","DataPred","AddRic","DataRic","DataInvio",_
						 "Allegati","ImpAllegati","Divisa"
		
		if cint(Anno) >=cint(AnnoIniziale) then
		%>
		<tr>		
			<td nowrap><a href="DistAccArchivDett.asp?<%=PackIdInfo%>&AnnoIniziale=<%=AnnoIniziale%>&IdDist=<%=Anno & "|" & Numero%>"><%=Anno%>/<%=Numero%></a></td>
			<td nowrap><%=SistemaData(DataPred)%></td>
			<td nowrap><%=AddPred%></td>
			<td nowrap><%=SistemaData(DataInvio)%></td>
			<td nowrap><%=SistemaData(DataRic)%></td>
			<td nowrap><%=AddRic%></td>
			<td nowrap><%=Int(Allegati)%></td>
			<td nowrap><%=SistemaCont(ImpAllegati,Divisa)%>&nbsp;<%=OutDiv(Divisa)%></td>
		</tr>
		<%
		end if
		isFirst = False
	Loop
Else
%>
	<tr><td colspan="9" class="aC">Non sono presenti distinte</td></tr>
<%
End If
%>
</table>
<%
APPCclose
DBclose
%>
<!--#include virtual="/components/toolbox.asp"-->
</body>
</html>




