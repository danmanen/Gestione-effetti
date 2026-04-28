 <%
'§:  id:177 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' EXISTCONTRATTO            S  06  01  20011003
' EXISTCONTRATTOCARDPAC     S  06  01  20011003
' GIVECONTRATTOCARDPAC      S  06  01  20011003
' EXISTCONTRATTO            S  06  01  20011003
' INSCONTRATTO              S  06  01  20011003
' INSTRASSATO               S  06  01  20011003
' UPDTRASSATO               S  06  01  20011003
' INSEFFETTOAGARANZIA       S  06  01  20011003
' UPDEFFETTOAGARANZIA       S  06  01  20011003
' UPDEFFETTOARCHIVIATO      S  06  01  20011003
'*********************************************************************
' Id_User | Org | IdUra | cOrg | cTPro | cIdC | traNome | traVia |
' traCom | traLoc | traCap | traProv | eScad | eImporto | eDiv |
' eABI | eCAB | Message | retvars | contOk | eMomeBanca |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>

<%
DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

If retvars = "" Then 
	retvars = Join(Array(cOrg,cTPro,cIdC,traNome,traVia,traCom,traLoc,traCap,traProv,eScad,eImporto,eDiv,eABI,eCAB,eNomeBanca),"|")
Else 
	ImportPackedVars retvars,Array("cOrg","cTPro","cIdC","traNome","traVia","traCom","traLoc","traCap","traProv","eScad","eImporto","eDiv","eABI","eCAB","eNomeBanca"),"|"
End If

APPCopen
APPCsend "S","EXISTCONTRATTOCARDPAC", cOrg,cTPro,cIdC
APPCrecv "existCP"   
If ReturnCode = 1 Then
	APPCclose
	Response.Redirect("EffGarIns.asp?" & PackIdInfo & "&Message=1" & _ 
	                  "&retvars=" & retvars )
End If
If contOk <> 1 Then 
	APPCsend "S","GIVECONTRATTOCARDPAC", cOrg,cTPro,cIdC
	APPCrecv "cliId","cliNome"
	%>
	<html>
	<head>
	<link rel="stylesheet" type="text/css" href="/effetti_style.css">
	</head>
	<body>
	<h2>Effetti a Garanzia</h2>
	<form action="EffGarIns_xt.asp?<%=PackIdInfo%>" method="POST">
	<table class="riepilogo">
	<thead>
		<th colspan="2">Conferma Scelta Contratto</th>
	</thead>
	<col class="t"><col>
  <tr><td>Contratto</td><td><%=cOrg%>&nbsp;<%=cTPro%>&nbsp;<%=cIdC%></td>
  <tr><td>Cliente</td><td><%=cliNome%></td></tr>
  <tr>
  	<td class="buttonbox aC" colspan="2">
			<input type="hidden" name="contOk" value="1">
			<input type="hidden" name="retvars" value="<%=retvars%>">
  		<input type="submit" value="Conferma">
  	</td>
  </tr>
	</table>
	</body>
	</html>
	<%
	Response.End()
End If

APPCsend "S","INSTRASSATO", cOrg
APPCrecv "traId"
APPCsend "S","UPDTRASSATO", cOrg,traId,UCase(traNome),UCase(traVia),traCap,_
                            UCase(traLoc),UCase(traCom),UCase(traProv)
APPCrecv

APPCsend "S","EXISTCONTRATTO", cOrg,cTPro,cIdC
APPCrecv "contExist"
If ReturnCode = 1 Then
	APPCsend "S","GIVECONTRATTOCARDPAC", cOrg,cTPro,cIdC
  APPCrecv "cliId","cliNome"

	APPCsend "S","INSCONTRATTO", cOrg,cTPro,cIdC,cliId,UCase(cliNome),Addetto
  APPCrecv
End If

APPCsend "S","INSEFFETTOGARANZIA", cOrg,cTPro,cIdC,Addetto
APPCrecv "eIdV"

APPCsend "S","UPDEFFETTOGARANZIA", cOrg,cTPro,cIdC,eIdV,traId,eDiv,_
                                   ImportoAS400(eImporto,eDiv),_
                                   eABI,eCAB,DataAS400(eScad),Org,IdUra,Addetto
APPCrecv 
APPCsend "S","UPDEFFETTOARCHIVIATO", cOrg,cTPro,cIdC,eIdV,Addetto
APPCrecv

APPCclose
Response.Redirect("EffGarLista.asp?" & PackIdInfo & "&Message=OK" & "&retvars=" & retvars )

%>


