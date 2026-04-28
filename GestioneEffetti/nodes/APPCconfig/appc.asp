<%
'§: id:61 § help:1 § cat:PAGE § ver:1.0
'**********************************************************************
'**********************************************************************
'   Id_User |   
'**********************************************************************
%>
<!--#INCLUDE VIRTUAL="/lib/lib_Globals.asp" -->
<!--#INCLUDE VIRTUAL="/lib/lib_DB.asp"-->
<!--#INCLUDE VIRTUAL="/lib/lib_Utils.asp"-->
<%
ImportGetPostVars()
If Not ValidateUser Then RedirectLogin 
%>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>

<body>
<h2>Configurazione APPC</h2>
<%
DBopen
Set Recordset = DBc.Execute("SELECT * FROM APPC")
%>
<center>
<form action="appc_post.asp?Id_User=<%=Id_Iser%>" method="post">
<table class="riepilogo">
	<col class="t"><col><col class="t"><col>
	<th colspan="4">Parametri APPC</th>
	<tr>
		<td>TPName</td>
		<td><input type=text name=Tpname value="<%=Trim(Recordset("TPName"))%>" maxlength="255" size="30">
		<td>Log level</td>
		<td>
			<select name=LogLevel>
			<option value="<%=Trim(Recordset("LogLevel"))%>"><%=Trim(Recordset("LogLevel"))%></option>
			<option value="NONE">NONE</option>
			<option value="TRACE">TRACE</option>
			<option value="DEBUG">DEBUG</option>
		</select>
		</td>
	</tr>
	<tr>
		<td>Local LU ALias</td>
		<td><input type=text name=LocalLUALias value="<%=Trim(Recordset("LocalLUALias"))%>" maxlength="20" size="20">
		<td>Log Name</td>
		<td><input type=text name=LogName value="<%=Trim(Recordset("LogName"))%>" maxlength="255" size="20">
	</tr>
	<tr>
		<td>Partner LU</td>
		<td><input type=text name=PartnerLU value="<%=Trim(Recordset("PartnerLU"))%>" maxlength="20" size="20">
		<td>TimeOut</td>
		<td><input type=text name=TimeOut value="<%=Trim(Recordset("TimeOut"))%>" maxlength="4" size="4">
	</tr>
	<tr>
		<td>Mode Name</td>
		<td><input type=text name=ModeName value="<%=Trim(Recordset("ModeName"))%>" maxlength="20" size="20">
		<td>Buf Length</td>
		<td><input type=text name=BufLen value="<%=Trim(Recordset("BufLen"))%>" maxlength="4" size="4">
	</tr>
	<tr>
		<td>User ID</td>
		<td><input type=text name=UserID value="<%=Trim(Recordset("UserID"))%>" maxlength="15" size="30">
		<td>Password</td>
		<td><input type=password name=Passwd value="<%=Trim(Recordset("Passwd"))%>" maxlength="15" size="30">
	</tr>
	<tr>
		<td class="buttonbox" colspan="4">
			<input type="submit" value="Modifica i Parametri">
			<input type="hidden" name="Id_User" value="<%=Id_User%>">
		</td>
	</tr>
</table>
</form>

<%
DBclose
%>


<!--#include virtual="/components/toolbox.asp"-->
