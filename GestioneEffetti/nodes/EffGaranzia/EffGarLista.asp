<%
'§:  id:133 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEEFFETTIGARANZIA    M  06  01  20011001
'*********************************************************************
' Id_User | Org | IdUra |
'*********************************************************************
' EFF_GARANZIA |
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
APPCopen
%>
<h2>Effetti a Garanzia</h2>

<%
%><!--#include virtual="/components/alert.asp"--><%
Select Case CStr(Message)
Case "OK" : InsertAlert "Effetto a garanzia inserito con successo.","O"
Case "UPDOK" : InsertAlert "Effetto a garanzia modificato con successo.","O"
End Select
%>

<form action="EffGarUpd.asp?<%=PackIdInfo%>" method="POST" id="fDist">

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="7">Lista Effetti</th>
	</tr>
	<col class="aC"><col class="fId"><col class="fTxt"><col class="fTxt"><col class="fCur">
	<col class="fDat"><col class="fTxt">                               
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Effetto</td>
		<td nowrap>Cliente</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Scadenza</td>
		<td nowrap>Banca</td>
	</tr>
</thead>
<%
	APPCsend "M","GIVEEFFETTIGARANZIA"
	If Not APPCloop.atEnd Then
		bFirst = True
		Do While Not APPCloop.atEnd
			APPCrecv "eOrg","eTPro","eIdC","eIdV",_
				 		   "eNomeCli","eNomeTra","eImporto","eDivisa",_
				 		   "eABI","eCAB","eNomeBanca","eDataScad"
			%>
			<tr>		
				<td nowrap><input type="radio" name="idEff" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV %>"<% If bFirst Then Response.Write(" CHECKED")%>></td>
				<td nowrap>
					<a href="/nodes/xt_nodeEnter.asp?TO__=POSIZIONE&<%=PackIdInfoNodes%>&FW__coOrg=<%=eOrg%>&FW__coTPro=<%=eTPro%>&FW__coIdC=<%=eIdC%><%
					        %>"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%></a>&nbsp;
					<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eIdV%></a>
				</td>			
				<td nowrap><%=eNomeCli%></td>
				<td nowrap><%=eNomeTra%></td>
				<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
				<td nowrap><%=SistemaData(eDataScad)%></td>
				<td nowrap><%=eNomeBanca%></td>
			</tr>
			<%
			bFirst = False
		Loop
		APPCclose
		%>
		<tr>
			<td colspan="7" class="buttonbox">
					<input type="submit" value="Modifica">  
					<input type="button" value="Nuovo" onclick="location.href='EffGarIns.asp?<%=PackIdInfo%>'">  
				</form>
			</td>
		</tr>
		<%
	Else
	%>
	<tr><td colspan="7" class="aC">Non sono presenti effetti a garanzia.</td></tr>
	<tr>	                                                 
		<td colspan="7" class="buttonbox">
			<input type="button" value="Nuovo" onclick="location.href='EffGarIns.asp?<%=PackIdInfo%>'">  
		</td>
	</tr>
	<%
End If
%>
</table>



<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




