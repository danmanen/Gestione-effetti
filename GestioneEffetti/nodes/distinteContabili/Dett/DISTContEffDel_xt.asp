<%
'§:  id:83 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' RESETEFFETTOPRESENTATO       S  06  01  20010926
'*********************************************************************
' Id_User | Org | IdUra | IdDist | listEffetti | 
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

aIdEff = Split(listEffetti,", ")

cntEff = 0
For Each thisIdEff In aIdEff
	ImportPackedVars thisIdEff, Array("eOrg","eTPro","eIdC","eIdV"), "|"

	APPCsend "S","RESETEFFETTOPRESENTATO", eOrg,eTPro,eIdC,eIdV,Anno,Numero,Addetto
	APPCrecv

	cntEff = cntEff + 1 
Next

APPCclose

mexres = "&Message="
If cntEff = 0 Then : mexres = mexres & "DELNOSEL" : Else : mexres = mexres & "DELOK&OpCount=" & cntEff : End If

Response.Redirect("DistContDett.asp?" & PackIdInfo & "&IdDist=" & IdDist & mexres)
%>