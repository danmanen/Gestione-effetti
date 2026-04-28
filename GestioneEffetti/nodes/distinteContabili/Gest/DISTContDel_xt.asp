<%
'§:  id:89 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' RESETEFFETTIPRESENTATI    S  06  01  20010924
' RESETEFFETTIPRESENTATI    S  06  01  20010924
' DELDISTINTA               S  06  01  20010924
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

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen

Set listEff = Server.CreateObject("Scripting.Dictionary")
idx = 0
APPCsend "M","GIVEEFFETTIINDISTINTA", Anno,Numero
Do While Not APPCloop.atEnd
	APPCrecv null,null,null,null,null,"edOrg","edTPro","edIdC","edIdV"
	listEff.Add idx, Join(Array(edOrg,edTPro,edIdC,edIdV),"|")
	idx = idx+1
Loop

For Each idEff In listEff 
	ImportPackedVars listEff(idEff),Array("edOrg","edTPro","edIdC","edIdV"),"|"

	APPCsend "S","RESETEFFETTOPRESENTATO", edOrg,edTPro,edIdC,edIdV,Anno,Numero,Addetto
	APPCrecv
Next

APPCsend "S", "DELDISTINTA" , Anno,Numero,Addetto
APPCrecv

APPCclose

Response.Redirect("DistContLista.asp?" & PackIdInfo)
%>