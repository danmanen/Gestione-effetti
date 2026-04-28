<%
'§:  id:142 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' STORNAEFFETTICONTRATTO    S  06 01  20010913
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdC | 
'*********************************************************************
' NODE: EFF_STORNO_CONTRATTO |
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
                    
APPCsend "S", "STORNAEFFETTICONTRATTO", coOrg, coTPro, coIdC, Addetto
APPCrecv 

APPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User)
%>