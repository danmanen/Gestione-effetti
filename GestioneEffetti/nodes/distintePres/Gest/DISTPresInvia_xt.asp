<%
'§:  id:104 § cat:EXEC § help:0 § ver:1.8 
'*********************************************************************
' UPDDISTINTAPRESENTATA    S  06  01  20010910
'*********************************************************************
' Id_User | Org | IdUra | IdDist | DataRic | 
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

APPCsend "S","GIVEDISTINTARIFBANCA", Riferimento
APPCrecv "AnnoCheck","NumeroCheck"

if not (int(AnnoCheck) = 0 and int(NumeroCheck) = 0) then
	sResult = "&Message=RIFESISTENTE"
	APPCclose
	Response.Redirect("DISTPresLista.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra & sResult & "&Riferimento" & Riferimento)
end if


APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv null,"dStato"

If dStato = "B" Then 
	APPCsend "S","UPDDISTINTAPRESENTATA", Anno,Numero,DataAS400(DataRic),Riferimento,ImportoAS400(SpesePres,"EUR"),Addetto
	APPCrecv 
	sResult = ""
Else 
	sResult = "&Message=COMPSTATO"
End If
	
APPCclose
Response.Redirect("DISTPresLista.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra & sResult)

%>