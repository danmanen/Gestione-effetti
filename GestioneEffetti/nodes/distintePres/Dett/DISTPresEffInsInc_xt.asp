<%
'§:  id:97 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA            06  01  20010912
' UPDSCADENZAINDISTINTA   06  01  20011024
'*********************************************************************
' Id_User | Org | IdUra | IdDist | listScad | NewDist |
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

APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv null,null,null,null,null,null,_
				 null,null,null,null,null,null,_
				 null,null,null,_
         null,null,"dDivisa",null,null,null,null,"scadenzaAttuale"

APPCsend "S","GIVEDISTINTAPRESENTAZIONE", Anno,Numero
APPCrecv "dOrgApparten"

aScad = Split(listScad,", ")
cntScad = 0
For Each Scad In aScad
	cntScad = cntScad+1
	APPCsend "S","UPDSCADENZAINDISTINTA", Anno,Numero,dDivisa,Scad,Addetto
	APPCrecv
Next

if not scadenzaAttuale = listScad then
	APPCsend "S","UPDVALUTADISTINTAPRES", Anno,Numero,listScad,Addetto
	APPCrecv
end if

APPCclose	

If NewDist <> 1 Then
	Response.Redirect("DistPresDett.asp?" & PackIdInfo & "&IdDist=" & IdDist & "&Message=INSSCADDISTOK&OpCount=" & cntScad)
Else  
	Response.Redirect("../Gest/DistPresLista.asp?" & PackIdInfo & "&Message=INSSCADDISTOK&OpCount=" & cntScad)	
End If
%>