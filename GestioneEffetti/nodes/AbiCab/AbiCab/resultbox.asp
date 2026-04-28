<%
'§:  id:59 § cat:PAGE § help:1 § ver:1.0
'*********************************************************************
'	GIVESPORTELLIBCA		M	12	01		20011004	
'*********************************************************************
'	Id_User | 
' SearchNome | SearchSpor | SearchCom | 
' WhereNome | WhereSpor | WhereCom |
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
<script language="JScript">
	function newsrc(keep) {
		if (keep) location.href = "searchbox.asp?<%=PackIdInfo%><%
								  %>&SearchBanca=<%=SearchBanca%>&SearchSpor=<%=SearchSpor%>&SearchCom=<%=SearchCom%><%
								  %>&WhereBanca=<%=WhereBanca%>&WhereSpor=<%=WhereSpor%>&WhereCom=<%=WhereCom%>";
        else location.href = "searchbox.asp?<%=PackIdInfo%>";
	}
</script>
<script src="/lib/lib_script_common.js" DEFER ></script>
<body>
<%
If SearchBanca = "" Then 
  SrcBanca = "%%"
Else
	If WhereBanca = "B" Then SrcBanca = UCase(SearchBanca) & "%"
	If WhereBanca = "C" Then SrcBanca = "%" & UCase(SearchBanca) & "%"
	If WhereBanca = "E" Then SrcBanca = "%" & UCase(SearchBanca) 
End If

If SearchSpor = "" Then 
  SrcSpor = "%%"
Else
	If WhereSpor = "B" Then SrcSpor = UCase(SearchSpor) & "%" 
	If WhereSpor = "C" Then SrcSpor = "%" & UCase(SearchSpor) & "%"
	If WhereSpor = "E" Then SrcSpor = "%" & UCase(SearchSpor)
End If

If SearchCom = "" Then 
  SrcCom = "%%"
Else
	If WhereCom = "B" Then SrcCom = UCase(SearchCom) & "%" 
	If WhereCom = "C" Then SrcCom = "%" & UCase(SearchCom) & "%"
	If WhereCom = "E" Then SrcCom = "%"  & UCase(SearchCom)
End If

APPCopen
APPCsend "M","GIVESPORTELLIBCA", SrcBanca,SrcSpor,SrcCom
If APPCloop.ReturnCode = 50 Then
	%>
		<script language="JScript">	
			location.href = "searchbox.asp?<%=PackIdInfo%>&TooMany=1<%
								  %>&SearchBanca=<%=SearchBanca%>&SearchSpor=<%=SearchSpor%>&SearchCom=<%=SearchCom%><%
								  %>&WhereBanca=<%=WhereBanca%>&WhereSpor=<%=WhereSpor%>&WhereCom=<%=WhereCom%>";
			
		</script>
	<%
Else
	If Not APPCloop.atEnd Then 
	%>
	<h2>Risultati Ricerca ABI/CAB</h2>
	<h4>Trovati <%=APPCloop.Rows%> possibil<%If APPCloop.Rows = 1 Then %>e banca\sportello.<%Else%>i banche\sportelli.<%End If%></h4>

	<form name=chks>
	<table class="lista">
		<thead>
			<tr class="ttl">
				<th colspan="5">Lista Banche</th>
			</tr>
			<col class="aC"><col class="fId"><col class="fTxt"><col class="fTxt">
			<tr class="hdr">
				<td nowrap>&nbsp;</td>
				<td nowrap>ABI/CAB</td>
				<td nowrap>Banca</td>
				<td nowrap colspan="2">Sportello</td>
			</tr>
		</thead>		
		<%
		b1st = True
		Do While Not APPCloop.atEnd 
			APPCrecv "ABI","CAB","banNome","banVia","banCAP","banCom"
			%>
			<tr>
				<td><input type="radio" name="ABICAB" abi="<%=ABI%>" cab="<%=CAB%>" banca="<%=banNome%>"
				                        via="<%=banVia%>" cap="<%=banCAP%>" comune="<%=banCom%>" <%If b1st Then: Response.Write(" CHECKED") : b1st=False :End If%>></td> 
				<td nowrap><%=ABI%>&nbsp;/&nbsp;<%=CAB%></td>
				<td nowrap><%=banNome%></td>
				<td nowrap><%=banVia%></td>
				<td nowrap><%=banCAP%>,<%=banCom%></td>
			</tr>	
			<%		
		Loop
		APPCclose
		%>
			<tr>
				<td class="buttonbox aL" colspan="5">
					<input type="button" value="Usa Banca Selezionata" onclick="useit()">&nbsp;&nbsp;<input type=button value="Nuova Ricerca" onclick="newsrc(0)">
					<input type="button" value="Annulla Ricerca" onclick="window.opener.w.w.close()">&nbsp;&nbsp;<input type=button value="Modifica Ricerca" onclick="newsrc(1)">
				</td>
			</tr>
		</table>
		</form>
		<script LANGUAGE=javascript>
			function getchk() {
				e = document.chks.elements;
				for (i=0; i<e.length; i++) if ((e[i].type == "radio") && (e[i].checked)) 
				return e[i];
			}
     
			function useit() {
				var sel = getchk();
				var tmp = ["abi","cab","banca","via","cap","comune"];
				for (var i in tmp) if (!ndef(window.opener.w[tmp[i]])) window.opener.w[tmp[i]].value = sel[tmp[i]];

				window.opener.w.callback();
				
				top.close();
			}
		</script>
	<%
	Else
		APPCclose
		%>
		<script language="JScript">	
			location.href = "searchbox.asp?<%=PackIdInfo%>&NotFound=1<%
								  %>&SearchBanca=<%=SearchBanca%>&SearchSpor=<%=SearchSpor%>&SearchCom=<%=SearchCom%><%
								  %>&WhereBanca=<%=WhereBanca%>&WhereSpor=<%=WhereSpor%>&WhereCom=<%=WhereCom%>";
			
		</script>
		<%
	End If
End If
%>

