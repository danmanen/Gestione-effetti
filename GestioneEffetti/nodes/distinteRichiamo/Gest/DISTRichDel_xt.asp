<%
'§:  id:121 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' SVUOTADISTINTA          S  06  01  20010919
' DELDISTINTA             S  06  01  20010919
'*********************************************************************
' Id_User | Org | IdUra | IdDist |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars

ImportPackedVars IdDist,Array("Anno","Numero"),"|"

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen

APPCsend "S", "SVUOTADISTINTA" , Anno,Numero,Addetto
APPCrecv 

APPCsend "S", "DELDISTINTA" , Anno,Numero,Addetto
APPCrecv

APPCclose

Response.Redirect("DistRichLista.asp?" & PackIdInfo )
%>