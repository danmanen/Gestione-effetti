<%

'§:  id:131 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
'*********************************************************************
' Id_User | Org | IdUra | cOrg | cTPro | cIdC | retvars | Message |
'*********************************************************************
' NODE : CAMB_INS |
'*********************************************************************
%>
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
<script src="/lib/lib_script_common.js" DEFER ></script>
<body>
<h2>Nuova Cambializzazione</h2>
<%
%><!--#include virtual="/components/alert.asp"--><%
Select Case CStr(Message)
Case "1" : InsertAlert "Il contratto da voi specificato non esiste.","E"
Case "INSNO" : InsertAlert "Non &egrave; stata inserita nessuna cambializzazione in quanto nessun dato &egrave; stato specificato.","I"
Case "VISTAINSNO" : InsertAlert "Non &egrave; stata inserito nessun effetto a vista in quanto l'importo indicato era pari a zero.","I"
Case "INSOK" : InsertAlert OpCount & " gruppi di cambiali sono stati inseriti come da voi richiesto.","O"
Case "VISTAINSOK" : InsertAlert "L'Effetto a Vista &egrave; stato inserito con successo.","O"
Case "NOAUTH" : InsertAlert "Non siete autorizzati ad inserire Cambializzazioni o Effetti a Vista su questo contratto.","E"
End Select
%>
<form action="CAMBcontr_xt.asp?<%=PackIdInfo%>" method="POST" id="fContr" class="autoform">

<table class="riepilogo">
	<col class="t"><col>
	<tr class="ttl">
		<th colspan="2">Contratto</th>
	</tr>
	<tr>
		<td>Contratto</td><td><input class="in" type="text" val="num" req="1" name="cIdC" label="Organizzazione" size="16" maxlength="16" value="<%=cIdC%>"></td>
	</tr>
	<tr class="ttl">
		<th colspan="2">Cambializzazione</th>
	</tr>
	<tr>
		<td>Tipo</td>
		<td>
			<select name="cTipo">
				<!-- 
				<option value="A"<% If cTipo = "A" Then Response.Write(" SELECTED")%>>A Vista</option>
				-->
				<option value="B"<% If cTipo <> "A" Then Response.Write(" SELECTED")%>>A Scadenza</option>
			</select>
		</td>
	</tr>
	<tr>
		<td colspan="2" class="buttonbox aC"><input type="submit" value="Inserisci"> su questo contratto.</td>
	</tr>
</table>

</form>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




