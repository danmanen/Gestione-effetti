


<%
'§:  id:7777 § cat:HELP § help:0 § ver:1.0 
'*********************************************************************
%>


<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
	<title>Help Sistema Effetti</title>
	<link rel="stylesheet" type="text/css" href="/effetti_style.css">
	<style>
		BODY { text-align:left; list-style-type:disc }
		TABLE { border:1px solid black; border-collapse:collapse; margin-bottom: 4px; }
		TD { border:1px solid gray; padding: 2px; margin: 0px;}
	</style>
</head>

<%
' Direzione Recupero
if Org = 99 and IdUra = 99 then
%>
<% 'Response.Write("SONO QUI!!!")%>
<% 'Response.End %>

<!--#include virtual="/help/StatisticheXDirezRecupero.asp"-->
<%end if%>

<%
' INC
if Org = 1 and IdUra = 1 then
%>
<!--#include virtual="/help/StatisticheXServIncassi.asp"-->
<%end if%>

<%
' UGC
if not(Org = 99 and IdUra = 99) and not (Org = 1 and IdUra = 1) then
%>
<!--#include virtual="/help/StatisticheXUgc.asp"-->
<%end if%>
</html>