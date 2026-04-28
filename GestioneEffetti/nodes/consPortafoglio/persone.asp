 <%
'§:  id:168 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVECONTRATTITRASSATO         M  06  01  20010912
' GIVECONTRATTICLIENTE          M  06  01  20010912
' GIVECONTRATTITRASSATOUFFICIO  M  06  01  20010912
' GIVECONTRATTICLIENTEUFFICIO   M  06  01  20010912
'*********************************************************************
' Id_User | Org | IdUra | sQuery | Pos | searchBy | sType |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>

<body>

<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<%
Select Case Pos
Case "I" : sSQLQuery = UCase(sQuery) & "%"
Case "C" : sSQLQuery = "%" & UCase(sQuery) & "%"
Case "F" : sSQLQuery = "%" & UCase(sQuery)
End Select 

If searchBy = "Cli" Or searchBy = "" Then : isCli=True : Else : isCli=False : End If

If isCli Then
	sCall = "CLIENTE"
	sTitle = "Clienti"
Else
	sCall = "TRASSATO"
	sTitle = "Trassati"
	sSQLQuery = UCase(sQueryCognome) & "$" & UCase(sQueryNome)
End If

APPCopen

If getUfficio(Org, IdUra) = "INC" Then 
	APPCsend "M","GIVECONTRATTI" & sCall, sSQLQuery
Else 
	APPCsend "M","GIVECONTRATTI" & sCall & "UFFICIO", Org, IdUra, sSQLQuery
End If     

If Not APPCloop.atEnd Then 
%>
	<h2>Risultati Ricerca</h2>	
	
	<table class="lista">
	<thead>
		<tr class="ttl">
			<th colspan="3">Lista <%=sTitle%></th>
		</tr>
		<col class="fTxt"><col class="fTxt"><col class="fTxt">
		<tr class="hdr">
			<% If isCli Then %>
				<td nowrap colspan="2">Nome Cliente</td>
			<% Else %>
				<td nowrap>Nome Trassato</td>
			<% End If %>
			<td nowrap>Contratto</td>
			<% If Not isCli Then %>
				<td nowrap>Nome Cliente</td>
			<% End If %>
		</tr>
	<%
	lastId = "" 
	lastNome = ""
	lastTra = ""
	lastCoIdc = ""
	skipLine = false
	Do While Not APPCloop.atEnd
		If isCli Then 
			APPCrecv "coOrg","coTPro","coIdC","cliId","cliNome"
		Else
			APPCrecv "coOrg","coTPro","coIdC","cliId","cliNome","traCognome","traNome"
		End If
		
		If ReturnCode = 50 Then
			APPCclose
  		%><script>location.href = "ricerca.asp?<%=PackIdInfo()%>&oldSQuery=<%=sQuery%>&oldPos=<%=Pos%>&sType=<%=sType%>&oldSQueryCognome=<%=sQueryCognome%>&oldSQueryNome=<%=sQueryNome%>&SearchResult=1";</script><%
  			Response.End
	  	End If
		
		If cliId <> lastcliId Then 
			lastcliId = cliId
			lastcliNome = cliNome
			wantLine = True
			lastidC = "<a href=""../xt_nodeEnter.asp?ID__=" & Id_User & "&TO__=POSIZIONE" & _
			            "&FW__coOrg=" & coOrg & _
			            "&FW__coTPro=" & coTPro & _
			            "&FW__coIdC=" & coIdC & _
			            "&SF__Org=" & Org & _
			            "&SF__IdUra=" & IdUra & _
			            "&ST__sQuery=" & sQuery & _
			            "&ST__Pos=" & Pos & _
			            "&ST__searchBy=" & searchBy & _
			            "&ST__sType=" & sType &""">" & coOrg & "&nbsp;" & coTPro & "&nbsp;" & coIdC & "</a>"
			lastTra = trim(traNome)	
			skipLine = false
		Else
			
			skipLine = false
			if (not isCli) and (lastTra = trim(traNome)) and (lastCoIdc = coIdc) then 
				skipLine = true 
				lastidC = ""
			else 
				skipLine = false
				lastidC = "<a href=""../xt_nodeEnter.asp?ID__=" & Id_User & "&TO__=POSIZIONE" & _
			            "&FW__coOrg=" & coOrg & _
			            "&FW__coTPro=" & coTPro & _
			            "&FW__coIdC=" & coIdC & _
			            "&SF__Org=" & Org & _
			            "&SF__IdUra=" & IdUra & _
			            "&ST__sQuery=" & sQuery & _
			            "&ST__Pos=" & Pos & _
			            "&ST__searchBy=" & searchBy & _
			            "&ST__sType=" & sType &""">" & coOrg & "&nbsp;" & coTPro & "&nbsp;" & coIdC & "</a>"
				lastCoIdc = coIdc
			end if
			lastTra = trim(traNome)	
			lastcliNome = ""
			'lastidC = ""
			wantLine = False
		End If 
		
		if not skipLine then %>
		<tr> 
			<% If Not isCli Then %>
					<td<%If wantLine Then Response.Write(" style='border-top:1px solid #C0C0C0'")%>><%=traCognome & " " & traNome%></td>
			<% Else %>
					<td colspan="2" <%If wantLine Then Response.Write(" style='border-top:1px solid #C0C0C0'")%>><%=lastcliNome%></td>
			<% End If %>
			<td <%If wantLine Then Response.Write(" style='border-top:1px solid #C0C0C0'")%>><%=lastidC%></td>
			<% If Not isCli Then %>
					<td <%If wantLine Then Response.Write(" style='border-top:1px solid #C0C0C0'")%>><%=lastcliNome%></td>
			<% End If %>
		</tr>		
<%		end if
	Loop 
	%>
	</table>
	<%
	APPCclose
	
	ReturnUrl = "ricerca.asp?" & PackIdInfo() & "&oldSQuery=" & Replace(sQuery,"'","\'") & "&oldSQueryCognome=" & Replace(sQueryCognome,"'","\'")  & "&oldSQueryNome=" & Replace(sQueryNome,"'","\'")  & "&oldPos=" & Pos & "&sType=" & sType
	%>
	<!--#include virtual="/components/toolbox.asp"-->
	</body>
	</html>
<%
Else       
	%><script>location.href = "ricerca.asp?<%=PackIdInfo()%>&oldSQuery=<%=sQuery%>&oldSQueryCognome=<%=sQueryCognome%>&oldSQueryNome=<%=sQueryNome%>&oldPos=<%=Pos%>&sType=<%=sType%>&SearchResult=200";</script><%
	APPCclose
End If
%>