<%
'§:  id:94 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
'	UPDDISTINTACONTABILE        S  06  01  20010925
'*********************************************************************
' Id_User | Org | IdUra | IdDist | dIdBanca | dNumAlleg |
' dTotAlleg | dTotSpeseBanca | dTotSpesePro | dTotCommissioni | 
' dTotSpesePost | dDiv |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars

ImportPackedVars IdDist,Array("Anno","Numero"),"|"
ImportPackedVars dIdBanca,Array("bABI","bCAB","bConto","organ"),"|"

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen
APPCsend "S","UPDDISTINTACONTABILE", Anno,Numero,bABI,bCAB,bConto,ImportoAS400(dTotAlleg,dDiv), _
									                    ImportoAS400(dTotSpeseBanca,dDiv),ImportoAS400(dTotSpesePro,dDiv), _
									                    ImportoAS400(dTotCommissioni,dDiv), ImportoAS400(dTotSpesePost,dDiv),_
									                    DataAS400(dDataVal), dNumAlleg,dDiv, organ, Addetto
APPCrecv
APPCclose

Response.Redirect("/nodes/xt_nodeExit.asp?Id_User=" & Id_User & "&RE__Message=EDITOK")
%>