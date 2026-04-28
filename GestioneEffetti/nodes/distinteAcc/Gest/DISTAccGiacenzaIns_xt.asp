<%
'*********************************************************************
' INSDISTINTAEFFETTI    S  06  01  20010904
' UPDDISTINTAACCOMP     S  06  01  20010904
' UPDCARICATIADDINDISTINTA
' UPDCARICATIAE/EINDISTINTA
' UPDCARICATIADDE/EINDISTINTA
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

if IdDist = "new" then
	APPCsend "S", "INSDISTINTAEFFETTI" , Addetto
	APPCrecv "Anno","Numero"
	
	APPCsend "S", "UPDDISTINTAACCOMP" , Anno,Numero,Org,IdUra,Addetto
	APPCrecv 
else
	ImportPackedVars IdDist, Array("Anno","Numero"), "|"
end if

'inserisco ogni effetto...
aEff = Split(itemID,",")
select case tipoRicerca
case 0 
	funzioneCobol = "UPDCARICATIADDINDISTINTA"
	For Each Eff In aEff
		ImportPackedVars Eff, Array("eOrg","eTPro","eIdC","eIdTrassato"), "|"
		APPCsend "S", funzioneCobol, eOrg,eTPro,eIdC,Org,IdUra,eIdTrassato,AdtoValidazione,Anno,Numero,Addetto
		APPCrecv 
	Next
case 1
	funzioneCobol = "UPDCARICATIE/EINDISTINTA"
	For Each Eff In aEff
		ImportPackedVars Eff, Array("eOrg","eTPro","eIdC","eIdTrassato"), "|"
		APPCsend "S", funzioneCobol, eOrg,eTPro,eIdC,Org,IdUra,eIdTrassato,IdEE,Anno,Numero,Addetto
		APPCrecv 
	Next
case 2
	funzioneCobol = "UPDCARICATIADDE/EINDISTINTA"
	For Each Eff In aEff
		ImportPackedVars Eff, Array("eOrg","eTPro","eIdC","eIdTrassato"), "|"
		APPCsend "S", funzioneCobol, eOrg,eTPro,eIdC,Org,IdUra,eIdTrassato,AdtoValidazione,IdEE,Anno,Numero,Addetto
		APPCrecv 
	Next
end select
APPCclose
'baseLinkDett = "/nodes/xt_nodeEnter.asp?ID__=" & Id_User & "&TO__=DIST_ACC_DETT&SF__Org=" & Org & "&SF__IdUra=" & IdUra & "&FW__IdDist=" & Anno & "|" & Numero
baseLinkDett = "/nodes/distinteAcc/Dett/DISTAccDett.asp?Id_user=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra & "&IdDist=" & Anno & "|" & Numero
Response.Redirect(baseLinkDett)
%>