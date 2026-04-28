<%
'§:  id:10037 § cat:PAGE § help:1 § ver:1.0
'*********************************************************************
'*********************************************************************
%>
<% Response.Expires = -1 %><!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %><html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css"><link rel="stylesheet" type="text/css" href="/effetti_style.css" media="print">
<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
</head>
<center>
<h2>STATISTICA LIBERA</h2>
<!--#include virtual="/components/alert.asp"-->
<br>
</center>
<form class="autoform" name="date" postcheck="0" action="RisultatoStatisticaLibera.asp">
<input type="hidden" name="Id_User" value="<%=Id_User%>">
<table class="riepilogo">
	<col class="t"><col><col class="t"><col>
	<tr class="ttl">
		<th colspan="2">Statistica Libera</th>
	</tr>
	<tr>
		<td align="left">data inizio: </td>
		<td><input type="text" class="in" val="dat" req="1" size="10" maxlength="10" name="dataInizio" label="Data Inizio"></td>
	</tr>
	<tr>	
		<td align="left">data fine: </td>
		<td><input type="text" class="in" val="dat" req="1" size="10" maxlength="10" name="dataFine" label="Data Fine"></td>
	</tr>
	<tr>	
		<td colspan="2" align="center" class="buttonbox"><input type="button" value="Avanti" onclick="avanti()"></td>
	</tr>	
</table>
</form>

<% ReturnUrl = "Menu.asp?" & "Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"--><script language="VBScript">
sub avanti()
	if document.all("dataInizio").checkVal() and document.all("dataFine").checkVal() then		diff = DateDiff("d",document.all("dataInizio").value,document.all("dataFine").value)		if diff < 0 then			msgbox("Attenzione: il campo Data Fine deve essere maggiore del campo Data Inizio")
		else			
			diff = DateDiff("d",document.all("dataInizio").value,document.all("dataFine").value)			if diff > 30 then				msgbox("Attenzione: La differenza tra le date è superiore a 30 giorni")
			else				'msgbox("ok!")			
				document.forms.date.submit()			end if					end if							end ifend sub</script>

</body>
</html>