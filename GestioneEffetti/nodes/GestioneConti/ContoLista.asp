<%
'§:  id:147 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEBANCHEPRES  06  01  20011026
'*********************************************************************
' Id_User | 
'*********************************************************************
' NODE: GEST_CONTI |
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

<body>
<h2>Gestione Banche</h2>
<!--#include virtual="/components/alert.asp"-->
<%
Select Case Message
Case "INSOK": InsertAlert "Nuova Banca di Presentazione correttamente inserita.","O"
Case "DELOK": InsertAlert "Banca di Presentazione correttamente eliminata.","O"
Case "UPDOK": InsertAlert "Banca di Presentazione correttamente modificata.","O"
End Select
%>
<form method="POST" id="fCont">

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="10">Lista Banche Fiditalia</th>
	</tr>
	<col class="aC"><col class="fTxt"><col class="fId"><col class="fTxt"><col class="fCur">
	<col class="fNum"><col class="fTxt"><col class="fTxt">
	<tr class="hdr">
		<td nowrap>&nbsp;</td>
		<td nowrap>Organizz</td>
		<td nowrap>ABI/CAB</td>		<td nowrap>Attiva</td>
		<td nowrap>Spese di Presentazione</td>
		<td nowrap>Conto</td>
		<td nowrap>Nome</td>
		<td nowrap>Sportello</td>
	</tr>
</thead>
<%
DBopen
APPCopen       

APPCsend "M", "GIVEBANCHEPRESADMIN"
If Not APPCloop.atEnd Then
	isFirst = True
	Do While Not APPCloop.atEnd
		APPCrecv "bpOrg","bpABI","bpCAB","bpCommDiv","bpCommImp", _
						 "bpDesc","bpNote","bpConto",_
						 "bpNome","bpSport","bpSportCAP","bpSportLoc","attiva"
		%>
		<tr> 		
			<td nowrap><input type="radio" name="IdBanca" value="<%=bpOrg & "|" & bpABI & "|" & bpCAB%>"<%If isFirst Then Response.Write(" CHECKED")%>></td>
			<td nowrap><%If bpOrg = 101 Then : Response.Write("SogeFactor") : Else : Response.Write("Fiditalia") : End If%></td>
			<td nowrap><%=bpABI%> / <%=bpCAB%></td>			<td nowrap align="center"><%if attiva = "S" then%>SI<%else%>NO<%end if%></td>
			<td nowrap align="right"><%If bpCommImp<>0 Then %><%=SistemaCont(bpCommImp,bpCommDiv)%>&nbsp;<%=OutDiv(bpCommDiv)%><% End If %></td>
			<td nowrap><%=bpConto%></td>
			<td nowrap><%=bpNome%></td>
			<td nowrap><%=bpSport%>, <%=bpSportCAP%>&nbsp;<%=bpSportLoc%></td>
		</tr>
		<%
		isFirst = False
	Loop
	%>
	<tr>
		<td colspan="9" class="buttonbox aL">

			<!--<input type="submit" value="Elimina" onclick="if (confirm('Siete sicuri di voler eliminare questa banca di presentazione ?')) a('fCont').action='ContoDel_xt.asp'; else return false; "> o-->
			<input type="submit" value="Modifica" onclick="a('fCont').action='ContoUpd.asp'"> la banca selezionata.
		</td>
	</tr>
	<%
Else
%>
	<tr><td colspan="9" class="aC">Non sono presenti banche</td></tr>
<%
End If
%>
	<tr>
		<td colspan="9" class="buttonbox aL">
			<input type="hidden" name="Id_User" value="<%=Id_User%>">
			<input type="submit" value="Inserisci" onclick="a('fCont').action='ContoIns.asp?Id_User=<%=Id_User%>';"> una nuova banca.
		</td>
	</tr>
</table>
</form>
<%
APPCclose
DBclose
%>

<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




