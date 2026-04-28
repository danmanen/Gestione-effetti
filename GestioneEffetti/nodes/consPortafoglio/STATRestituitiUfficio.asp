<%
'§:  id:172 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' STATRESTITUITIUFFICIO       S  08  01  20011217
'*********************************************************************
' Id_User | Org | IdUra | 
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Db.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<style> 
 TD.btp { padding-bottom: 7px; }
</style>
<script src="/lib/lib_script_common.js" DEFER ></script>                                             
<body>
<h2>Report Effetti Restituiti</h2>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
APPCopen 
APPCsend "M","STATRESTITUITIUFFICIO"	
If Not APPCloop.atEnd Then
	%>
	<table class="lista">
		<thead>
			<tr class="ttl"><th colspan="11">Report per Scadenza e Ufficio</th></tr>
			<col class="aR">
			<col class="fCur"><col class="fNum"><col class="fCur"><col class="fNum">
			<col class="fCur"><col class="fNum"><col class="fCur"><col class="fNum">
			<col class="fCur"><col class="fNum">
			<tr class="hdr">
				<td nowrap>&nbsp;</td>
				<td nowrap colspan="2">Accreditati</td>
				<td nowrap colspan="2">Insoluti</td>
				<td nowrap colspan="2">Resi</td>
				<td nowrap colspan="2">Stornati</td>
				<td nowrap colspan="2">Richiamati</td>
			</tr>
			<tr class="hdr">
				<td nowrap>Scadenza</td>
				<td nowrap>Importo</td><td nowrap>Numero</td>
				<td nowrap>Importo</td><td nowrap>Numero</td>
				<td nowrap>Importo</td><td nowrap>Numero</td>
				<td nowrap>Importo</td><td nowrap>Numero</td>
				<td nowrap>Importo</td><td nowrap>Numero</td>
			</tr>
		</thead>
	<%
	LastOrg = -1 : LastIdUra = -1
	eImpTotAccr = 0 : eNTotAccr = 0 
	eImpTotIns  = 0 : eNTotIns  = 0
	eImpTotResi = 0 : eNTotResi = 0
	eImpTotStor = 0 : eNTotStor = 0
	eImpTotRich = 0 : eNTotRich = 0

  eImpTotUffAccr = 0 : eNTotUffAccr = 0
  eImpTotUffIns  = 0 : eNTotUffIns  = 0
  eImpTotUffResi = 0 : eNTotUffResi = 0
  eImpTotUffStor = 0 : eNTotUffStor = 0
  eImpTotUffRich = 0 : eNTotUffRich = 0
	
	Do While Not APPCloop.atEnd
		APPCrecv "eOrg","eIdUra","eNomeUfficio","eAnno","eMese",_
						 "eImpAccr","eNAccr", "eImpIns","eNIns", _
						 "eImpResi","eNResi", "eImpStor","eNStor", _
						 "eImpRich","eNRich"
				 
		If LastOrg <> eOrg Or LastIdUra <> eIdUra Then
			If LastOrg <> -1 And LastIdUra <> -1 Then
			%>
			<tr>
				<td class="hdr aR btp" nowrap>&nbsp;</td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eImpTotUffAccr,"EUR")%></td><td class="hdr aR btp" nowrap><%=eNTotUffAccr%></td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eImpTotUffIns ,"EUR")%></td><td class="hdr aR btp" nowrap><%=eNTotUffIns %></td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eImpTotUffResi,"EUR")%></td><td class="hdr aR btp" nowrap><%=eNTotUffResi%></td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eImpTotUffStor,"EUR")%></td><td class="hdr aR btp" nowrap><%=eNTotUffStor%></td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eImpTotUffRich,"EUR")%></td><td class="hdr aR btp" nowrap><%=eNTotUffRich%></td>
			</tr> 
			<%
			End If
		  eImpTotUffAccr = 0 : eNTotUffAccr = 0
		  eImpTotUffIns  = 0 : eNTotUffIns  = 0
		  eImpTotUffResi = 0 : eNTotUffResi = 0
		  eImpTotUffStor = 0 : eNTotUffStor = 0
		  eImpTotUffRich = 0 : eNTotUffRich = 0

			%><tr><td colspan="11" class="hdr aC"><%=eNomeUfficio%> (<%=eOrg%>/<%=eIdUra%>)</td></tr><%		
		  LastOrg = eOrg : LastIdUra = eIdUra
		End If
		%>		
		<tr>                                                                                   
			<td nowrap><%=Months(Int(eMese)-1) & "&nbsp;" & Int(eAnno)%></td>
			<td nowrap><%=SistemaCont(eImpAccr,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNAccr), 0, -1, 0, -1)%></td>
			<td nowrap><%=SistemaCont(eImpIns ,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNIns ), 0, -1, 0, -1)%></td>
			<td nowrap><%=SistemaCont(eImpResi,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNResi), 0, -1, 0, -1)%></td>
			<td nowrap><%=SistemaCont(eImpStor,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNStor), 0, -1, 0, -1)%></td>
			<td nowrap><%=SistemaCont(eImpRich,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNRich), 0, -1, 0, -1)%></td>
		</tr> 
		<%
	  eImpTotUffAccr = eImpTotUffAccr + Int(eImpAccr)  : eNTotUffAccr = eNTotUffAccr + Int(eNAccr)
	  eImpTotUffIns  = eImpTotUffIns  + Int(eImpIns )  : eNTotUffIns  = eNTotUffIns  + Int(eNIns )
	  eImpTotUffResi = eImpTotUffResi + Int(eImpResi)  : eNTotUffResi = eNTotUffResi + Int(eNResi)
	  eImpTotUffStor = eImpTotUffStor + Int(eImpStor)  : eNTotUffStor = eNTotUffStor + Int(eNStor)
	  eImpTotUffRich = eImpTotUffRich + Int(eImpRich)  : eNTotUffRich = eNTotUffRich + Int(eNRich)

	  eImpTotAccr = eImpTotAccr + Int(eImpAccr)  : eNTotAccr = eNTotAccr + Int(eNAccr)
	  eImpTotIns  = eImpTotIns  + Int(eImpIns )  : eNTotIns  = eNTotIns  + Int(eNIns )
	  eImpTotResi = eImpTotResi + Int(eImpResi)  : eNTotResi = eNTotResi + Int(eNResi)
	  eImpTotStor = eImpTotStor + Int(eImpStor)  : eNTotStor = eNTotStor + Int(eNStor)
	  eImpTotRich = eImpTotRich + Int(eImpRich)  : eNTotRich = eNTotRich + Int(eNRich)
	Loop
	%>
		<tr>
			<td class="hdr aR btp" nowrap>&nbsp;</td>                                                                              
			<td class="hdr aR btp" nowrap><%=SistemaCont(eImpTotUffAccr,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(eNTotUffAccr, 0, -1, 0, -1)%></td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eImpTotUffIns ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(eNTotUffIns , 0, -1, 0, -1) %></td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eImpTotUffResi,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(eNTotUffResi, 0, -1, 0, -1)%></td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eImpTotUffStor,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(NTotUffStor , 0, -1, 0, -1)%></td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eImpTotUffRich,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(eNTotUffRich, 0, -1, 0, -1)%></td>
		</tr> 
		<tr>
			<td class="hdr aR" nowrap>&nbsp;</td>
			<td class="hdr aR" nowrap><%=SistemaCont(eImpTotAccr,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(eNTotAccr, 0, -1, 0, -1)%></td>
			<td class="hdr aR" nowrap><%=SistemaCont(eImpTotIns ,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(eNTotIns , 0, -1, 0, -1)%></td>
			<td class="hdr aR" nowrap><%=SistemaCont(eImpTotResi,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(eNTotResi, 0, -1, 0, -1)%></td>
			<td class="hdr aR" nowrap><%=SistemaCont(eImpTotStor,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(eNTotStor, 0, -1, 0, -1)%></td>
			<td class="hdr aR" nowrap><%=SistemaCont(eImpTotRich,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(eNTotRich, 0, -1, 0, -1)%></td>
		</tr> 
	</table>
<% End If%>
<% ReturnUrl = "ricerca.asp?" & PackIdInfo %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




