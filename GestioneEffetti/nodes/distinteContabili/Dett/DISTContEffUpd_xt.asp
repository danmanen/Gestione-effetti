<%
'§:  id:87 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' UPDSPESEEFFETTO   06  01  20010910
' GIVEDISTINTA      06  01  20011019
'*********************************************************************
' Id_User | Org | IdUra | IdDist | listSelEff |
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

aIdEff       = Split(listEffetti,", ")
aSpeseProt   = Split(listSpeseProt,", ")    
aSpeseInso   = Split(listSpeseInso,", ")    
aSpeseRich   = Split(listSpeseRich,", ")    
aCommissioni = Split(listCommissioni,", ")  
aCausale     = Split(listCausale,", ")

APPCopen
APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv null,null,null,null,null,null,null,_
         null,null,null,null,null,null,null,null,null,null,_
         "Div"
      

cntEff = 1
For Each thisIdEff In aIdEff
	ImportPackedVars thisIdEff, Array("eOrg","eTPro","eIdC","eIdV"), "|"

	APPCsend "S","UPDSPESEEFFETTO", eOrg,eTPro,eIdC,eIdV,Anno,Numero,_
									Request.Form("listCausale")(cntEff),Div,_
									ImportoAS400(Request.Form("listSpeseRich")(cntEff),Div),_
									ImportoAS400(Request.Form("listSpeseProt")(cntEff),Div),_
									ImportoAS400(Request.Form("listSpeseInso")(cntEff),Div),_
									ImportoAS400(Request.Form("listCommissioni")(cntEff),Div),Addetto
	APPCrecv 

	cntEff = cntEff + 1	
Next

APPCclose

'Response.Write("DistContDett.asp?" & PackIdInfo & "&IdDist=" & IdDist & "&Message=UPDOK&OpCount=" & cntEff-1)      
'Response.End
Response.Redirect("DistContDett.asp?" & PackIdInfo & "&IdDist=" & IdDist & "&Message=UPDOK&OpCount=" & cntEff-1)
%>