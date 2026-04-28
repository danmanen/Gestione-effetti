 <%
'§:  id:135 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' INSTRASSATO               S  06  01  20011003
' UPDTRASSATO               S  06  01  20011003
' UPDEFFETTOAGARANZIA       S  06  01  20011003
'*********************************************************************
' Id_User | Org | IdUra | eOrg | eTPro | eIdC | eIdV | 
' traNome | traVia | traCom | traLoc | traCap | traProv | 
' eScad | eImporto | eDiv | eABI | eCAB | 
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>

<%
DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen

APPCsend "S","INSTRASSATO", eOrg
APPCrecv "traId"
APPCsend "S","UPDTRASSATO", eOrg,traId,traNome,traVia,traCap,traLoc,traCom,traProv
APPCrecv

APPCsend "S","UPDEFFETTOGARANZIA", eOrg,eTPro,eIdC,eIdV,traId,eDiv,_
                                   ImportoAS400(eImporto,eDiv),_
                                   eABI,eCAB,DataAS400(eScad),Org,IdUra,Addetto
APPCrecv 

APPCclose
Response.Redirect("EffGarLista.asp?" & PackIdInfo & "&Message=UPDOK" )

%>


