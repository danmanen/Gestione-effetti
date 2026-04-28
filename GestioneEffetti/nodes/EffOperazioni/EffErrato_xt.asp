<%
'§:  id:139 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' UPDEFFETTOERRATO	     S  06  01  20010917
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdC | listEff | Mode |
'*********************************************************************
' NODE: EFF_SET_ERRATO |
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

For Each thisIdEff In aIdEff
  If Mode = "LIST" Then
		ImportPackedVars thisIdEff, Array("coOrg","coTPro","coIdC","thisIdEff"), "|"
  End If
    
	APPCsend "S", "UPDEFFETTOERRATO", coOrg, coTPro, coIdC, thisIdEff, Addetto
	APPCrecv 
Next

APPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User)
%>