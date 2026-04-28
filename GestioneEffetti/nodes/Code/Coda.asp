<%
'§:  id:63 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVECODA        M  06  01  20010906
' GIVECODAUFFICO  M  06  01  20010906
'*********************************************************************
' Id_User | Org | IdUra | nomeCoda |
'*********************************************************************
' NODE: CODA |
' NODE_TO: CODA_DEL_EFF |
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
<!--#include virtual="/components/selbox.asp"-->
<body>

<%
Select Case nomeCoda
Case "RIC": cdaNome = "Richiamo" : cdaId = "A" 
Case "RES": cdaNome = "Reso" : cdaId = "B" 
Case  Else: cdaNome = "Reso" : cdaId = "B" 
End Select
%>

<h2>Coda di <%=cdaNome%></h2>

<!--#include virtual="/components/alert.asp"-->
<%
Select Case Message 
Case "EFFDELRIC": InsertAlert "Sono stati eliminati dalla Coda di Richiamo  " & OpCount & " effetti come da voi richiesto.","O"
Case "EFFDELRES": InsertAlert "Sono stati eliminati dalla Coda di Reso " & OpCount & " effetti come da voi richiesto.","O"
End Select
%>
<form method="POST" action="/nodes/xt_nodeEnter.asp?<%=PackIdInfoNodes%>">

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="7">Effetti presenti nella coda</th>
	</tr>
	<col class="fId"><col class="fTxt"><col class="fTxt"><col class="fCur">
	<col class="fDat"><col class="fTxt"><col class="fTxt">
	<tr class="hdr">
		<td nowrap colspan="5">&nbsp;</td>
		<td nowrap colspan="2">Stato</td>
	</tr>
	<tr class="hdr">
		<td nowrap>Effetto</td>
		<td nowrap>Trassato</td>
		<td nowrap>Cliente</td>
		<td nowrap>Importo</td>
		<td nowrap>Scadenza</td>
		<td nowrap>Effetto</td>
		<td nowrap>Incasso</td>
	</tr>
</thead>
<%
DBopen
APPCopen    
If getUfficio(Org,IdUra) <> "INC" Then 
	APPCsend "M","GIVECODAUFFICIO", cdaId,Org,IdUra
Else 
	APPCsend "M","GIVECODA", cdaId
End If

If Not APPCloop.atEnd Then

	Do While Not APPCloop.atEnd
		APPCrecv "effOrg","effTPro","effIdC","effIdV",_
		    "effCognomeTrass","effNomeTrass","effNomeCli","effDivisa",_
		    "effImporto","effDataScad","effStato","effStatoInc"
		%>
		<tr>
			<td nowrap>
				<a href="/nodes/xt_nodeEnter.asp?TO__=POSIZIONE&<%=PackIdInfoNodes%>&FW__coOrg=<%=effOrg%>&FW__coTPro=<%=effTPro%>&FW__coIdC=<%=effIdC%><%
	        %>&ST__NomeCoda=<%=NomeCoda%>"><%=effOrg%>&nbsp;<%=effTPro%>&nbsp;<%=effIdC%></a>&nbsp;
				<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=effOrg & "|" & effTPro & "|" & effIdC & "|" & effIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=effIdV%></a>
			</td>
			<td nowrap><%=effCognomeTrass & " " & effNomeTrass%></td>
			<td nowrap>
			<% if effStato = "H" then %>
			    <a href="<%=GIOurl & effIdC %>" target="_blank"><%=effNomeCli%></a>
			<% else
                response.write effNomeCli
			   end if %>
			</td>
			<td nowrap><%=SistemaCont(effImporto,effDivisa)%>&nbsp;<%=OutDiv(effDivisa)%></td>
			<td nowrap><%=SistemaData(effDataScad)%></td>
			<td nowrap><%=Decodifica(effStato,"effStato")%></td>
			<td nowrap><%=Decodifica(effStatoInc,"effStatoInc")%></td>
		</tr>
		<%
	Loop
Else
	%>
	<tr><td colspan="7" class="aC">Non sono presenti effetti</td></tr>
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