<%
'§:  id:67 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' UPDTITOLARITACONTRATTO	S  06  01  20010913
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdC | newTitol |
'*********************************************************************
' NODE: CONT_TITOLARITA |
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

APPCopen

ImportPackedVars newTitol, Array("titoOrg","titoIdUra"), "|"

 
APPCsend "S", "UPDTITOLARITACONTRATTO", coOrg, coTPro, coIdC, titoOrg, titoIdUra, Addetto
APPCrecv 

APPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User)
%>