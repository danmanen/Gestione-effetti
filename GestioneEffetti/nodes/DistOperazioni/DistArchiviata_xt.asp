<%
'§:  id:124 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' UPDDISTINTAARCHIVIATA     S  06 01  20010919
'*********************************************************************
' Id_User | Org | IdUra | listDist | 
'*********************************************************************
' NODE: DIST_SET_ARCHIVIATO |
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

aIdDist = Split(listDist,", ")

For Each thisIdDist In aIdDist
  ImportPackedVars thisIdDist, Array("dAnno","dNumero"), "|"
     
	APPCsend "S","UPDDISTINTAARCHIVIATA", dAnno,dNumero,Addetto
	APPCrecv 
	
Next

APPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User)
%>