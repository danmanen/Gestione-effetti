 <%
'§:  id:118 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' INSRIGADISTINTA   06	01	20010905
'*********************************************************************
' Id_User | Org | IdUra | IdDist | listSelEff |
'*********************************************************************
' NODE: DIST_EFF_INS |
' NODE_TO : EFF_LIST |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars

ImportPackedVars IdDist, Array("Anno","Numero"), "|"

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen

aEff = Split(listEffSel,", ")
For Each Eff In aEff

	ImportPackedVars Eff, Array("eOrg","eTPro","eIdC","eIdV"), "|"

	APPCsend "S","INSRIGADISTINTA", eOrg,eTPro,eIdC,eIdV,Anno,Numero,"D",Addetto
	APPCrecv
Next

APPCclose	

Response.Redirect("DistRichDett.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra & "&IdDist=" & IdDist)
%>