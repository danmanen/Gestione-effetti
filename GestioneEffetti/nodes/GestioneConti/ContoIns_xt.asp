<%
'§:  id:146 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' EXISTABICAB   06  01  20011029
' INSBANCAPRES  06  01  20011029
' UPDBANCAPRES  06  01  20011029
'*********************************************************************
' Id_User | bABI | bCAB | bOrg | bNomeBanca | bCommDiv | bCommImp |
' bConto | bNote | bNomeBanca | bViaBanca | bCapBanca | bComuneBanca |
'*********************************************************************
%>                 
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<%
APPCopen
APPCsend "S","EXISTABICAB", bABI,bCAB
APPCrecv "ExistABICAB" 
If ExistABICAB = 1 Then
	APPCclose
	Response.Redirect("ContoIns.asp?" & _
										"Id_User=" & Id_User & "&bABI=" & bABI & "&bCAB=" & bCAB & "&bOrg=" & bOrg & _
										"&bCommDiv=" & bCommDiv & "&bCommImp=" & bCommImp & _
										"&bConto=" & bConto & "&bNote=" & bNote & "&bNomeBanca=" & bNomeBanca & _
										"&bViaBanca=" & bViaBanca & "&bCapBanca=" & bCapBanca & "&bComuneBanca=" & bComuneBanca & _
										"&Message=NOABICAB" & "&BancaPres=" & BancaPres & "&GValutaPres=" & GValutaPres & "&GValutaAccr=" & GValutaAccr & "&CodConCog=" & CodConCog)
Else 

	if BancaPres = "on" then
		FlagPres = "S"
	else
		FlagPres = "N"
	end if


	DBopen_sistemi 
	Addetto = ReadAddetto(Id_User)
	DBclose_sistemi

	
	APPCsend "S","INSBANCAPRES", bOrg,bABI,bCAB,Addetto
	APPCrecv 
	APPCsend "S","UPDBANCAPRES", bOrg,bABI,bCAB, _
	                             ImportoAS400(bCommImp,bCommDiv),bCommDiv, _
	                             bNomeBanca,bNote,bConto,CodConCog,GValutaPres,GValutaAccr,FlagPres,Addetto
	APPCrecv
	APPCclose
	Response.Redirect("ContoLista.asp?Id_User=" & Id_User & "&Message=INSOK")
End If
%>




