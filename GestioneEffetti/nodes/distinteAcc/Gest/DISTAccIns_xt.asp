<%
'§:  id:77 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' INSDISTINTAEFFETTI    S  06  01  20010904
' UPDDISTINTAACCOMP     S  06  01  20010904
' UPDEFFETTIINDISTINTA	S  01  01  20010216  
'*********************************************************************
' Id_User | Org | IdUra | 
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

APPCsend "S", "INSDISTINTAEFFETTI" , Addetto
APPCrecv "Anno","Numero"

APPCsend "S", "UPDDISTINTAACCOMP" , Anno,Numero,Org,IdUra,Addetto
APPCrecv 

APPCsend "S", "UPDEFFETTIINDISTINTA", Org,IdUra,Anno,Numero,"A",Addetto
APPCrecv 

APPCclose

Response.Redirect("DistAccLista.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra)
%>