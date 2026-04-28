<%
'§:  id:85 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' UPDEFFETTORESTITUITO   06  01  20010910
'*********************************************************************
' Id_User | Org | IdUra | IdDist | listSelEff | Div |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%

Server.ScriptTimeOut = gLongTimeout

ImportGetPostVars

ImportPackedVars IdDist, Array("Anno","Numero"), "|"

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen

Div = CStr(Div)

aIdEff       = Split(listEffetti,", ")
aSpeseProt   = Split(listSpeseProt,", ")    
aSpeseInso   = Split(listSpeseInso,", ")    
aSpeseRich   = Split(listSpeseRich,", ")    
aCommissioni = Split(listCommissioni,", ")  
aCausale     = Split(listCausale,", ")

cntEff = 1

'se listCausale= D devo cambiare lo stato incasso in RICHIAMATO


For Each thisIdEff In aIdEff
	ImportPackedVars thisIdEff, Array("eOrg","eTPro","eIdC","eIdV"), "|"

	APPCsend "S","UPDEFFETTORESTITUITO", eOrg,eTPro,eIdC,eIdV,Anno,Numero,_
										 Request.Form("listCausale")(cntEff),Div,_
	                                     ImportoAS400(Request.Form("listSpeseRich")(cntEff),Div),_
	                                     ImportoAS400(Request.Form("listSpeseProt")(cntEff),Div),_
	                                     ImportoAS400(Request.Form("listSpeseInso")(cntEff),Div),_
 	                                     ImportoAS400(Request.Form("listCommissioni")(cntEff),Div),Addetto
	APPCrecv 
	cntEff = cntEff + 1	
Next

APPCclose

'copiare anche nella pagina di update!!!!
'cntEff = 1
'For Each thisIdEff In aIdEff
'	if Request.Form("listCausale")(cntEff) = "D" then
		'Response.Write("UPDATESTATOINCASSO a RICHIAMATO")
		'Response.End
		'UPDATE STATO INCASSO A RICHIAMATO
'	end if
'	cntEff = cntEff + 1	
'Next
' ma se gli ricambio la causale??????????????
' quale stato incasso devo mettere
' attenzione a cosa succede quando COMPLETO LA DISTINTA!!!!!!



Response.Redirect("DistContDett.asp?" & PackIdInfo & "&IdDist=" & IdDist & "&Message=EDITOK&OpCount=" & cntEff-1)
%>