<%
'§:  id:130 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEEFFETTIERRATI        S  06  01  20010914
'*********************************************************************
' Id_User | Org | IdUra | IdDist |
'*********************************************************************
' NODE: EFF_ERRATI | EFF_SET_STORNATO | EFF_SET_CARICATO | 
'       EFF_SET_ARCHIVIATO |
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

<script src="/lib/lib_script_common.js" DEFER ></script>

<body>
<%
APPCopen
%>
<h2>Gestione effetti errati</h2> 

<form action="/nodes/xt_nodeEnter.asp" method="POST">

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="8">Effetti errati</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fTxt"><col class="fTxt">
	<col class="fCur"><col class="fTxt"><col class="fDat"><col class="fTxt">
	<col class="fTxt">
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Effetto</td>
		<td nowrap>Cliente</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Validato da</td>
		<td nowrap>Scadenza</td>
		<td nowrap>Stato Incasso</td>
	</tr>
</thead>			
<%
APPCsend "M","GIVEEFFETTIERRATI"
If Not APPCloop.atEnd Then
	DBopen
	Do While Not APPCloop.atEnd 
		APPCrecv "eOrg","eTPro","eIdC","eIdV","eNomeCli",_
		   "eCognomeTrass","eNomeTrass","eImporto","eDivisa","eABI","eCAB",_
	       "eDataScad","eOrgVal","eIdUraVal","eNomeUraVal","eStato","eStatoInc"
		%>
		<tr>
			<td nowrap><input type="checkbox" name="FW__listEff" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>"></td>
			<td nowrap>
				<a href="/nodes/xt_nodeEnter.asp?TO__=POSIZIONE&<%=PackIdInfoNodes%>&FW__coOrg=<%=eOrg%>&FW__coTPro=<%=eTPro%>&FW__coIdC=<%=eIdC%><%
           %>"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%></a>&nbsp;
				<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?<%=PackIdInfo%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>',640,480))"><%=eIdV%></a>
			</td>
			<td nowrap><%=eNomeCli%></td>
			<td nowrap><%=eCognomeTrass & " " & eNomeTrass%></td>
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<td nowrap><%=eNomeUraVal%></td>
			<td nowrap><%=SistemaData(eDataScad)%></td>
			<td nowrap><%=Decodifica(eStatoInc,"EffStatoInc")%></td>
		</tr>
		<%
	Loop
	DBclose
	%>
	<tr id="buttonrow">
		<td colspan="8" class="buttonbox">
			<input type="hidden" name="TO__" id="fTo">
			<input type="hidden" name="ID__" value="<%=Id_User%>">
			<input type="hidden" name="FW__Mode" value="LIST">
			<input type="hidden" name="SF__Org" value="<%=Org%>">
			<input type="hidden" name="SF__IdUra" value="<%=IdUra%>">
			<input type="submit" value="Stornato" onclick="a('fTo').value='EFF_SET_STORNATO'">
			<%If getUfficio(Org,IdUra) = "INC" Then%>
					<input type="submit" value="Archiviato" onclick="a('fTo').value='EFF_SET_ARCHIVIATO'">
			<%Else%>
					<input type="submit" value="Caricato" onclick="a('fTo').value='EFF_SET_CARICATO'">
			<%End If%>
		</td>
	</tr>
<%
Else
	%><tr><td colspan="8" class="aC">Non sono presenti effetti errati.</td></tr><%
End If
%>
</table>
</form>        

<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>








