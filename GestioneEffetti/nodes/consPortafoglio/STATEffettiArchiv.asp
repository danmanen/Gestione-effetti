<%
'§:  id:170 § cat:PAGE § help:1 § ver:1.6 
'*********************************************************************
' STATEFFETTINARCHIVIO       S  08  01  20011214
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
<h2>Report Effetti In Archivio</h2>
<%
APPCopen 

APPCsend "M","STATEFFETTIINARCHIVIO"	
If Not APPCloop.atEnd Then
	%>
	<table class="lista">
		<thead>
			<tr class="ttl"><th colspan="15">Report per Anno e Ufficio</th></tr>
			<col class="fNum">
			<col class="fCur"><col class="fNum"><col class="fCur"><col class="fNum">
			<col class="fCur"><col class="fNum"><col class="fCur"><col class="fNum">
			<col class="fCur"><col class="fNum"><col class="fCur"><col class="fNum">
			<col class="fCur"><col class="fNum">
			<tr class="hdr">
				<td nowrap>&nbsp;</td>
				<td nowrap colspan="4">Archiviati</td>
				<td nowrap colspan="4">Errati</td>
				<td nowrap colspan="6">Restituiti</td>
			</tr>
			<tr class="hdr">
				<td nowrap>&nbsp;</td>
				<td nowrap colspan="2">Da Incassare</td>
				<td nowrap colspan="2">Stornati</td>
				<td nowrap colspan="2">Da Incassare</td>
				<td nowrap colspan="2">Stornati</td>
				<td nowrap colspan="2">Insoluti</td>
				<td nowrap colspan="2">Protestati</td>
				<td nowrap colspan="2">Richiamati</td>
			</tr>
			<tr class="hdr">
				<td nowrap>Anno</td>
				<td nowrap>Importo</td><td nowrap>Num</td>
				<td nowrap>Importo</td><td nowrap>Num</td>
				<td nowrap>Importo</td><td nowrap>Num</td>
				<td nowrap>Importo</td><td nowrap>Num</td>
				<td nowrap>Importo</td><td nowrap>Num</td>
				<td nowrap>Importo</td><td nowrap>Num</td>
				<td nowrap>Importo</td><td nowrap>Num</td>
			</tr>
		</thead>
	<%
	LastOrg = -1 : LastIdUra = -1
	eTotImpArcInc  = 0 : eTotNArcInc   = 0
	eTotImpArcStor = 0 : eTotNArcStor  = 0
	eTotImpErrInc  = 0 : eTotNErrInc   = 0
	eTotImpErrStor = 0 : eTotNErrStor  = 0
	eTotImpResIns  = 0 : eTotNEffResIn = 0
	eTotImpResPro  = 0 : eTotNResPro   = 0
	eTotImpResRic  = 0 : eTotNResRic   = 0
	
	eTotUffImpArcInc  = 0 : eTotUffNArcInc   = 0
	eTotUffImpArcStor = 0 : eTotUffNArcStor  = 0
	eTotUffImpErrInc  = 0 : eTotUffNErrInc   = 0
	eTotUffImpErrStor = 0 : eTotUffNErrStor  = 0
	eTotUffImpResIns  = 0 : eTotUffNEffResIn = 0
	eTotUffImpResPro  = 0 : eTotUffNResPro   = 0
	eTotUffImpResRic  = 0 : eTotUffNResRic   = 0
	
	Do While Not APPCloop.atEnd
		APPCrecv "eOrg","eIdUra","eNomeUfficio","eAnno",_
						 "eImpArcInc" ,"eNArcInc","eImpArcStor","eNArcStor",_
		         "eImpErrInc" ,"eNErrInc","eImpErrStor","eNErrStor",_
		         "eImpResIns" ,"eNEffResIns","eImpResPro" ,"eNResPro",_
		         "eImpResRic" ,"eNResRic" 
		If LastOrg <> eOrg Or LastIdUra <> eIdUra Then
			If LastOrg <> -1 And LastIdUra <> -1 Then
			%>
			<tr>
				<td class="hdr aR btp">&nbsp;</td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpArcInc ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNArcInc  ), 0, -1, 0, -1)%></td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpArcStor,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNArcStor ), 0, -1, 0, -1)%></td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpErrInc ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNErrInc  ), 0, -1, 0, -1)%></td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpErrStor,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNErrStor ), 0, -1, 0, -1)%></td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpResIns ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNEffResIns), 0, -1, 0, -1)%></td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpResPro ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNResPro  ), 0, -1, 0, -1)%></td>
				<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpResRic ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNResRic  ), 0, -1, 0, -1)%></td>
			</tr>                                                                                                                               
			<%                                                                                                                                  
			End If                                                                                                                              
	  	eTotUffImpArcInc  = 0 : eTotUffNArcInc    = 0
			eTotUffImpArcStor = 0 : eTotUffNArcStor   = 0
			eTotUffImpErrInc  = 0 : eTotUffNErrInc    = 0
			eTotUffImpErrStor = 0 : eTotUffNErrStor   = 0
			eTotUffImpResIns  = 0 : eTotUffNEffResIns = 0
			eTotUffImpResPro  = 0 : eTotUffNResPro    = 0
			eTotUffImpResRic  = 0 : eTotUffNResRic    = 0

			%><tr><td colspan="15" class="hdr aC"><%=eNomeUfficio%> (<%=eOrg%>/<%=eIdUra%>)</td></tr><%		
		  LastOrg = eOrg : LastIdUra = eIdUra
		End If
		%>		
		<tr>
			<td><%=eAnno%></td>
			<td nowrap><%=SistemaCont(eImpArcInc ,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNArcInc  ), 0, -1, 0, -1)%></td>
			<td nowrap><%=SistemaCont(eImpArcStor,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNArcStor ), 0, -1, 0, -1)%></td>
			<td nowrap><%=SistemaCont(eImpErrInc ,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNErrInc  ), 0, -1, 0, -1)%></td>
			<td nowrap><%=SistemaCont(eImpErrStor,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNErrStor ), 0, -1, 0, -1)%></td>
			<td nowrap><%=SistemaCont(eImpResIns ,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNEffResIns), 0, -1, 0, -1)%></td>
			<td nowrap><%=SistemaCont(eImpResPro ,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNResPro  ), 0, -1, 0, -1)%></td>
			<td nowrap><%=SistemaCont(eImpResRic ,"EUR")%></td><td nowrap><%=FormatNumber(Int(eNResRic  ), 0, -1, 0, -1)%></td>
		</tr>                                                                             
		<%                                                                                
                                                                                      
  	eTotUffImpArcInc  = eTotUffImpArcInc  + Int(eImpArcInc ) : eTotUffNArcInc   = eTotUffNArcInc   + Int(eNArcInc  )
		eTotUffImpArcStor = eTotUffImpArcStor + Int(eImpArcStor) : eTotUffNArcStor  = eTotUffNArcStor  + Int(eNArcStor )
		eTotUffImpErrInc  = eTotUffImpErrInc  + Int(eImpErrInc ) : eTotUffNErrInc   = eTotUffNErrInc   + Int(eNErrInc  )
		eTotUffImpErrStor = eTotUffImpErrStor + Int(eImpErrStor) : eTotUffNErrStor  = eTotUffNErrStor  + Int(eNErrStor )
		eTotUffImpResIns  = eTotUffImpResIns  + Int(eImpResIns ) : eTotUffNEffResIns = eTotUffNEffResIns + Int(eNEffResIns)
		eTotUffImpResPro  = eTotUffImpResPro  + Int(eImpResPro ) : eTotUffNResPro   = eTotUffNResPro   + Int(eNResPro  )
		eTotUffImpResRic  = eTotUffImpResRic  + Int(eImpResRic ) : eTotUffNResRic   = eTotUffNResRic   + Int(eNResRic  )

		eTotImpArcInc  = eTotImpArcInc  + Int(eImpArcInc ) : eTotNArcInc   = eTotNArcInc   + Int(eNArcInc  )
		eTotImpArcStor = eTotImpArcStor + Int(eImpArcStor) : eTotNArcStor  = eTotNArcStor  + Int(eNArcStor )
		eTotImpErrInc  = eTotImpErrInc  + Int(eImpErrInc ) : eTotNErrInc   = eTotNErrInc   + Int(eNErrInc  )
		eTotImpErrStor = eTotImpErrStor + Int(eImpErrStor) : eTotNErrStor  = eTotNErrStor  + Int(eNErrStor )
		eTotImpResIns  = eTotImpResIns  + Int(eImpResIns ) : eTotNEffResIns = eTotNEffResIns + Int(eNEffResIns)
		eTotImpResPro  = eTotImpResPro  + Int(eImpResPro ) : eTotNResPro   = eTotNResPro   + Int(eNResPro  )
		eTotImpResRic  = eTotImpResRic  + Int(eImpResRic ) : eTotNResRic   = eTotNResRic   + Int(eNResRic  )

	Loop
	%>
		<tr>
			<td class="hdr aR btp">&nbsp;</td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpArcInc ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNArcInc  ), 0, -1, 0, -1)%></td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpArcStor,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNArcStor ), 0, -1, 0, -1)%></td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpErrInc ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNErrInc  ), 0, -1, 0, -1)%></td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpErrStor,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNErrStor ), 0, -1, 0, -1)%></td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpResIns ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNEffResIn), 0, -1, 0, -1)%></td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpResPro ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNResPro  ), 0, -1, 0, -1)%></td>
			<td class="hdr aR btp" nowrap><%=SistemaCont(eTotUffImpResRic ,"EUR")%></td><td class="hdr aR btp" nowrap><%=FormatNumber(Int(eTotUffNResRic  ), 0, -1, 0, -1)%></td>
		</tr>                                                                                                                               
		<tr>                                                                                                                                
			<td class="hdr aR">Tot</td>                                                                                                       
			<td class="hdr aR" nowrap><%=SistemaCont(eTotImpArcInc ,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(Int(eTotNArcInc  ), 0, -1, 0, -1)%></td>
			<td class="hdr aR" nowrap><%=SistemaCont(eTotImpArcStor,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(Int(eTotNArcStor ), 0, -1, 0, -1)%></td>
			<td class="hdr aR" nowrap><%=SistemaCont(eTotImpErrInc ,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(Int(eTotNErrInc  ), 0, -1, 0, -1)%></td>
			<td class="hdr aR" nowrap><%=SistemaCont(eTotImpErrStor,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(Int(eTotNErrStor ), 0, -1, 0, -1)%></td>
			<td class="hdr aR" nowrap><%=SistemaCont(eTotImpResIns ,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(Int(eTotNEffResIns), 0, -1, 0, -1)%></td>
			<td class="hdr aR" nowrap><%=SistemaCont(eTotImpResPro ,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(Int(eTotNResPro  ), 0, -1, 0, -1)%></td>
			<td class="hdr aR" nowrap><%=SistemaCont(eTotImpResRic ,"EUR")%></td><td class="hdr aR" nowrap><%=FormatNumber(Int(eTotNResRic  ), 0, -1, 0, -1)%></td>
		</tr>	
	</table>
<% End If%>
<% ReturnUrl = "ricerca.asp?" & PackIdInfo %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




