<%
'§:  id:91 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' INSDISTINTAEFFETTI       S  06  01  20010924
' UPDDISTINTACONTABILE     S  06  01  20010924
'*********************************************************************
' Id_User | Org | IdUra | dTotAlleg | dNumAlleg | dDiv |
' dTotSpese | dTotSpesePost | dTotCommissioni | dIdBanca | dDataVal |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars
ImportPackedVars dIdBanca, Array("dABI","dCAB","dConto","organ"), "|"

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen

APPCsend "S","INSDISTINTAEFFETTI", Addetto
APPCrecv "Anno","Numero"

'Response.Write("organ:" & organ)
'Response.End

APPCsend "S","UPDDISTINTACONTABILE", Anno,Numero,dABI,dCAB,dConto,ImportoAS400(dTotAlleg,dDiv), _
                                     ImportoAS400(dTotSpeseBanc,dDiv), ImportoAS400(dTotSpesePro,dDiv), _
                                     ImportoAS400(dTotCommissioni,dDiv), ImportoAS400(dTotSpesePost,dDiv), _
                                     DataAS400(dDataVal), dNumAlleg,dDiv, organ, Addetto
APPCrecv 

APPCclose

Response.Redirect("DistContLista.asp?" & PackIdInfo & "&Message=NEWOK")
%>