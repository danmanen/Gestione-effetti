<%
'§:  id:101 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA                S  06  01  20010910
' GIVEDISTINTAPRESENTAZIONE   S  06  01  20011024
'	UPDDISTINTAPRESENTAZ        S  06  01  20010910
'	UPDDISTINTAINPRESENTAZIONE  S  06  01  20010910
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
ImportPackedVars IdBanca,Array("bABI","bCAB","bConto"),"|"

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen

APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv null,null,null,null,null,null,_
				 null,null,null,null,null,null,_
				 null,null,null,_
         null,null,"dDivisa"
APPCsend "S","GIVEDISTINTAPRESENTAZIONE", Anno,Numero
APPCrecv "dOrgAppart"

APPCsend "S","UPDDISTINTAPRESENTAZ", Anno,Numero,Org,IdUra,dDivisa,bABI,bCAB,bConto,"001",Addetto
APPCrecv

APPCsend "S","UPDDISTINTAINPRESENTAZIONE", Anno,Numero,Addetto
APPCrecv

APPCclose

Response.Redirect("DistPresLista.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra)
%>