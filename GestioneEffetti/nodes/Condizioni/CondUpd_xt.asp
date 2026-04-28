<%
'§:  id:66 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
'  UPDCONDEFFETTI    06  01  20011010
'*********************************************************************
' Id_User | Org | IdUra | Message | cggLimiteBrucFidi | cggValutaFidi |
' cggLimiteBrucSoge | cggValutaSoge | 
' cggArchivioSoge | cggArchivioFidi |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars 

APPCopen

APPCsend "S","UPDCONDEFFETTI", "001",cggLimiteBrucFidi,cggValutaFidi,cggArchivioFidi
APPCrecv

APPCsend "S","UPDCONDEFFETTI", "101",cggLimiteBrucFidi,cggValutaFidi,cggArchivioFidi
APPCrecv

'APPCsend "S","UPDCONDEFFETTI", "101",cggLimiteBrucSoge,cggValutaSoge,cggArchivioSoge
'APPCrecv

APPCclose

Response.Redirect("CondUpd.asp?Id_User=" & Id_User & "&Message=1")
%>
