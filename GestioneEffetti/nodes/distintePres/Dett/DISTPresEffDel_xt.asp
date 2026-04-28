<%
'§:  id:96 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' DELRIGADISTINTA       S  06  01  20010904
'*********************************************************************
' Id_User | Org | IdUra | IdDist | IdEff | isErr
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

aIdEff = Split(IdEff,", ")

cntEff = 0 
For Each thisIdEff In aIdEff
	ImportPackedVars thisIdEff, Array("eOrg","eTPro","eIdC","eIdV"), "|"
	
	APPCsend "S","DELRIGADISTINTA", eOrg,eTPro,eIdC,eIdV,Anno,Numero,Addetto
	APPCrecv 
	
	If isErr Then 
		' da modificare in STORNA EFFETTO
		APPCsend "S","UPDEFFETTOERRATO", eOrg,eTPro,eIdC,eIdV,Addetto
		APPCrecv 
	End If
	
	cntEff = cntEff + 1	
Next

APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv null,null,null,null,null,null, _
         null,null,null,null,null,null, null,null,null, _
         "dNumAlleg"
APPCclose

If dNumAlleg = 0 Then 
	Response.Redirect("../Gest/DistPresDel_xt.asp?" & PackIdInfo & "&IdDist=" & IdDist & _
	                  "&DelNoEff=1&DelNoEffCnt=" & cntEff)
End If

If isErr Then: msg = "&Message=DELEFFERROK" :Else: msg = "&Message=DELEFFOK" :End If

Response.Redirect("DistPresDett.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra & "&IdDist=" & IdDist & _
                  msg & "&OpCount=" & cntEff)
%>