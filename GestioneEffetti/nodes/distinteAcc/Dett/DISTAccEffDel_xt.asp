<%
'§:  id:73 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' DELRIGADISTINTA       S  06  01  20010904
'*********************************************************************
' Id_User | Org | IdUra | IdDist | IdEff |
'*********************************************************************
' NODE: DIST_EFF_DEL |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
Server.ScriptTimeOut = gLongTimeout 

ImportGetPostVars

ImportPackedVars IdDist, Array("Anno","Numero"), "|"

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen

aIdEff = Split(IdEff,", ")

For Each thisIdEff In aIdEff
	ImportPackedVars thisIdEff, Array("eOrg","eTPro","eIdC","eIdV"), "|"
	
	APPCsend "S", "DELRIGADISTINTA" , eOrg,eTPro,eIdC,eIdV,Anno,Numero,Addetto
	APPCrecv 
	
Next

APPCclose

Response.Redirect("DistAccDett.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra & "&IdDist=" & IdDist)
%>