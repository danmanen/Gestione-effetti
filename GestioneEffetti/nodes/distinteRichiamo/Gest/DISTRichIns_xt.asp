<%
'§:  id:122 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' INSDISTINTAEFFETTI    S  06  01  20010919
' UPDDISTINTARICHIAMO   S  06  01  20011001
' UPDEFFETTIDARESO      S  01  01  20010219  
'*********************************************************************
' Id_User | Org | IdUra | IdDest | idBanca |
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

ImportPackedVars IdDest, Array("OrgDest","IdUraDest"), "|"
ImportPackedVars idBanca, Array("bABI","bCAB"), "|"

APPCopen

APPCsend "S", "INSDISTINTAEFFETTI" , Addetto
APPCrecv "Anno","Numero"

APPCsend "S", "UPDDISTINTARICHIAMO" , Anno,Numero,bABI,bCAB,Addetto
APPCrecv 

APPCsend "S","UPDEFFETTIDARICH", "A",bABI,bCAB,Anno,Numero,Addetto
APPCrecv 

APPCclose

Response.Redirect("DistRichLista.asp?" & PackIdInfo)
%>