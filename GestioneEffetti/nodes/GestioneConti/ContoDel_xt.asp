<%
'§:  id:144 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' DELBANCAPRES   06  01  20011029
'*********************************************************************
' Id_User | IdBanca |
'*********************************************************************
%>                 
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<%
ImportPackedVars IdBanca,Array("bOrg","bABI","bCAB"),"|"

DBopen_sistemi 
Addetto = ReadAddetto(Id_User)
DBclose_sistemi

APPCopen
APPCsend "S","DELBANCAPRES", bOrg,bABI,bCAB,Addetto
APPCrecv
APPCclose

Response.Redirect("ContoLista.asp?Id_User=" & Id_User & "&Message=DELOK")
%>




