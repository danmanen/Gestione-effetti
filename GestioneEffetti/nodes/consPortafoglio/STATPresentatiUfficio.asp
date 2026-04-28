<%
'§:  id:171 § cat:PAGE § help:1 § ver:1.3
'*********************************************************************
' STATPRESENTATIUFFICIO       S  08  01  20011217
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
<h2>Report Effetti Presentati</h2>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
APPCopen 
APPCsend "M","STATPRESENTATIUFFICIO"	
If Not APPCloop.atEnd Then
	%>
	<table class="lista">
		<thead>
			<tr class="ttl"><th colspan="3">Report per Scadenza e Ufficio</th></tr>
			<col class="aR"><col class="fCur"><col class="fNum">
			<tr class="hdr">
				<td nowrap>Data Presentazione</td>
				<td nowrap>Importo</td>
				<td nowrap>Numero</td>
			</tr>
		</thead>
	<%
	LastOrg = -1 : LastIdUra = -1
	eTotImporto = 0 : eTotNumero   = 0
	eTotUffImporto = 0 : eTotUffNumero   = 0
	
	Do While Not APPCloop.atEnd
		APPCrecv "eOrg","eIdUra","eNomeUfficio","eAnno","eMese",_
						 "eImporto","eNumero"
				 
		If LastOrg <> eOrg Or LastIdUra <> eIdUra Then
			If LastOrg <> -1 And LastIdUra <> -1 Then
			%>
			<tr>
				<td class="hdr aR btp">&nbsp;</td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImporto ,"EUR")%></td>
				<td class="hdr aR btp" nowrap><%=Int(eTotUffNumero )%></td>
			</tr>
			<%
			End If
	  	eTotUffImporto = 0 : eTotUffNumero = 0

			%><tr><td colspan="3" class="hdr aC"><%=eNomeUfficio%> (<%=eOrg%>/<%=eIdUra%>)</td></tr><%		
		  LastOrg = eOrg : LastIdUra = eIdUra
		End If
		%>		
		<tr>
			<td><%=Months(Int(eMese)-1) & "&nbsp;" & Int(eAnno)%></td>
			<td nowrap><%=SistemaCont(eImporto ,"EUR")%></td>
			<td nowrap><%=Int(eNumero)%></td>
		</tr>
		<%
  	eTotUffImporto = eTotUffImporto + Int(eImporto) 
  	eTotUffNumero = eTotUffNumero + Int(eNumero )

		eTotImporto = eTotImporto + Int(eImporto) 
		eTotNumero = eTotNumero + Int(eNumero)
	Loop
	%>
		<tr>
			<td class="hdr aR btp">&nbsp;</td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImporto ,"EUR")%></td>
			<td class="hdr aR btp" nowrap><%=Int(eTotUffNumero  )%></td>
		</tr>
		<tr>
			<td class="hdr aR">Tot</td>
			<td class="hdr aR" nowrap><%=SistemaCont(eTotImporto ,"EUR")%></td>
			<td class="hdr aR" nowrap><%=Int(eTotNumero  )%></td>
		</tr>	
	</table>
<% End If%>
<% ReturnUrl = "ricerca.asp?" & PackIdInfo %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




