<%
'§:  id:60 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
'*********************************************************************
'	Id_User | NotFound | 
'   SearchNome | SearchSpor | SearchCom | 
'   WhereNome | WhereSpor | WhereCom |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script src="/lib/lib_script_common.js" DEFER ></script>
<body>
<h2>Ricerca ABI e CAB</h2>
<%
%><!--#include virtual="/components/alert.asp"--><%
If NotFound = 1 Then
	InsertAlert "La vostra ricerca non ha generato alcun risultato.","E"
End If
If TooMany = 1 Then
	InsertAlert "La vostra ricerca ha generato un numero troppo alto di risultati. Si consiglia di utilizzare dei criteri di ricerca più restittivi.","E"
End If
%>
<form action="resultbox.asp?<%=PackIdInfo%>" method="post">
	<table class="riepilogo">
	<col class="t"><col><col class="t"><col>
		<tr>
			<td>Nome Banca</td>
			<td><input type="text" name="searchBanca" value="<%=searchBanca%>"></td>
			<td>Posizione</td>
			<td>
				<select name="whereBanca">
					<option value="B" <%If WhereBanca = "B" Then Response.Write(" SELECTED")%>>Inizio parola</option>
					<option value="C" <%If WhereBanca <> "B" And WhereBanca <> "F" Then Response.Write(" SELECTED")%>>Centro parola</option>
					<option value="F" <%If WhereBanca = "F" Then Response.Write(" SELECTED")%>>Fine parola</option>
				</select>
			</td>
		</tr>
		<tr>
			<td>Nome Sportello</td>
			<td><input type="text" name="searchSpor" value="<%=searchSpor%>"></td>
			<td>Posizione</td>
			<td>
				<select name="whereSpor">
					<option value="B" <%If WhereSpor = "B" Then Response.Write(" SELECTED")%>>Inizio parola</option>
					<option value="C" <%If WhereSpor <> "B" And WhereSpor <> "F" Then Response.Write(" SELECTED")%>>Centro parola</option>
					<option value="F" <%If WhereSpor = "F" Then Response.Write(" SELECTED")%>>Fine parola</option>
				</select>
			</td>
		</tr>
		<tr>
			<td>Comune Sportello</td>
			<td><input type="text" name="searchCom" value="<%=searchCom%>"></td>
			<td>Posizione</td>
			<td>
				<select name="whereCom">
					<option value="B" <%If WhereCom = "B" Then Response.Write(" SELECTED")%>>Inizio parola</option>
					<option value="C" <%If WhereCom <> "B" And WhereCom <> "F" Then Response.Write(" SELECTED")%>>Centro parola</option>
					<option value="F" <%If WhereCom = "F" Then Response.Write(" SELECTED")%>>Fine parola</option>
				</select>
			</td>
		</tr>
		<tr>
			<td colspan="4" class="buttonbox">
				<input type="submit" value="Inizia la ricerca">
				<input type="button" value="Annulla" onclick="window.opener.w.w.close()">
				<input type="hidden" name="id_user" value=<%=id_user%>
			</td>
		</tr>	
	</table>
</form>	
</body>
</html>
