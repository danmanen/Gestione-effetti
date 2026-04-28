<% Response.Expires = -1 %>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_DB_NSR.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% 
ImportGetPostVars
If Not ValidateUser Then RedirectLogin 
NSR_DBopen 
DBopen 
APPCopen 
%>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
<body >
<h2>Distinte di Accompagnamento</h2>
<form method="POST" id="fDist" action="DISTAccNewResult.asp">

<table class="lista" id="lDist">
<thead>
	<tr class="ttl">
		<th colspan="9">Ricerca Effetti in giacenza</th>
	</tr>
</table>
<br/><br/>
<%
listaEEs = ""
lastIDee = ""
APPCsend "M", "GIVEENTIESTERNIUGC" , IdUra
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd
		APPCrecv "eeID","eeRagSoc","eeAttivo"
		if (eeAttivo = "S") and (lastIDee <> eeID) then
			listaEEs = listaEEs + "<option value=""" & eeID & """>" & eeRagSoc & "</option>"
			lastIDee = eeID
		end if
	Loop
End If

listaOperatori = ""
set rs = NSR_DBc.execute("SELECT * FROM Utente WHERE (Struttura = 'ura pisa') ORDER BY Cognome")
while not rs.eof 
	listaOperatori = listaOperatori + "<option value=""" & rs("ID_Addetto") & """>" & rs("cognome") & ", " & rs("nome") & "</option>"
	rs.movenext
wend

%>
<table>
<tr>
	<td><input type="radio" name="tipoRicerca" id="r0" value="0" checked> <label for="r0">Sintesi per operatore:</label></td>
	<td colspan="2">
<%  if listaOperatori > "" then %>	
	<select name="rOperatore" id="rOperatore">
	<option value="*">Tutti gli operatori</option>
	<%=listaOperatori%>
	</select>
<% 	else
		response.write "nessuno operatore trovato."
	end if %>	
	</td>
</tr>
<tr>
	<td><input type="radio" name="tipoRicerca" id="r1" value="1"> <label for="r1">Sintesi per ente esterno:</label></td>
	<td colspan="2">
<%  if listaEEs > "" then %>		
	<select name="rEE" id="rEE">
	<option value="*">Tutti gli e/e</option>	
	<%=listaEEs%>
	</select>	
<% 	else
		response.write "nessuno e/e attivo disponibile."
	end if %>	
	</td>
</tr>
<tr>
	<td><input type="radio" name="tipoRicerca" id="r2" value="2"> <label for="r2">Sintesi per operatore ed ente esterno:</label></td>
<%  if listaEEs > "" AND listaOperatori > "" then %>
	<td>
	<select name="rOperatoreM" id="rOperatoreM">
	<option value="*">Tutti gli operatori</option>	
	<%=listaOperatori%>
	</select>
	</td>
	<td>/
	<select name="rEEM" id="rEEM">
	<option value="*">Tutti gli e/e</option>		
	<%=listaEEs%>
	</select>
	</td>
<% 	else
		response.write "<td colspan=""3"">Operatori e/o e/e attivi non disopnibili.</td>"
	end if %>		
</tr>
</table>
<hr size="1" width="500"/>
<table>
	<tr>
		<td class="aR">
			<input type="hidden" name="Id_User" value="<%=Id_User%>">
			<input type="hidden" name="Org" value="<%=Org%>">
			<input type="hidden" name="IdUra" value="<%=IdUra%>">
			<input type="submit" value="Prosegui">  
	</td>
</tr>
</table>
<br/>
<%
APPCclose
NSR_DBclose
DBclose
%>
</form>
<!--#include virtual="/components/toolbox.asp"-->
</body>
</html>




