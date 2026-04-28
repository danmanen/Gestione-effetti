<%
'§:  id:138 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' DELEFFETTOCODARESO	    S  06  01  20010913
' DELEFFETTOCODARICHIAMO	S  06  01  20010913
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdC | listEff | Coda |
'*********************************************************************
' NODE: EFF_DEL_CODA |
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

aIdEff = Split(listEff,", ")

Select Case Coda
Case "RES": Coda = "RESO" 
Case "RIC": Coda = "RICHIAMO"
End Select

For Each thisIdEff In aIdEff
	  
	APPCsend "S", "RENDIEFFETTO" + Coda, coOrg, coTPro, coIdC, thisIdEff, Addetto
	APPCrecv 
Next

APPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User)
%>