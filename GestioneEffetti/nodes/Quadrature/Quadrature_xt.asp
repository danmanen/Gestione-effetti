<%
'§:  id:66 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************

'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars 

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

'Response.Write(Id_User & "<br>")
'Response.Write(Addetto)
'Response.End

APPCopen

APPCsend "S","AGGIORNAQUADRATURE", Addetto
APPCrecv

APPCclose
Response.Redirect("Quadrature.asp?Id_User=" & Id_User)
%>
