 <%
'§:  id:132 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' EXISTCONTRATTO            S  06  01  20011003
' EXISTCONTRATTOCARDPAC     S  06  01  20011003
' GIVECONTRATTOCARDPAC      S  06  01  20011003
' EXISTCONTRATTO            S  06  01  20011003
' GIVECONTRATTO
'*********************************************************************
' Id_User | Org | IdUra | cOrg | cTPro | cIdC | cTipo |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>

<%
DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

If Len(cOrg) = 0 Or Len(cTPro) = 0 Then
	If cIdC < 7 Then cIdC = "0000000" & cIdC
	cOrg = Left(cIdC,3) : cTPro = Mid(cIdC,4,3) 
End If

APPCopen
APPCsend "S","EXISTCONTRATTOCARDPAC", cOrg,cTPro,cIdC
APPCrecv "existCP"   
If ReturnCode = 1 Then
	APPCclose
	Response.Redirect("CAMBcontr.asp?" & PackIdInfo & "&Message=1" & _ 
	                  "&cOrg=" & cOrg & "&cTPro=" & cTPro & "&cIdC=" & cIdC & "&cTipo=" & cTipo)
End If

APPCsend "S","EXISTCONTRATTO", cOrg,cTPro,cIdC
APPCrecv "existCO"   
If ReturnCode = 1 Then
	APPCsend "S","INSCONTRATTO", cOrg,cTPro,cIdC,Org,IdUra,Addetto 
  APPCrecv	
  exCo = ""
Else
	If GetUfficio(Org,IdUra) <> "INC" Then
		APPCsend "S","GIVECONTRATTO", cOrg,cTPro,cIdC
		APPCrecv null,null,"caOrg","caIdUra"
		If Not (Int(caOrg) = Int(Org) And Int(caIdUra) = Int(IdUra)) Then
			Response.Redirect("CAMBcontr.asp?" & PackIdInfo & "&cOrg=" & cOrg & "&cTPro=" & cTPro & "&cIdC=" & cIdC & "&Message=NOAUTH")
		End If
	End If 
	exCo = "&exCo=1"
End If

If cTipo = "B" Then 
	Response.Redirect("CAMBins.asp?" & PackIdInfo & "&cOrg=" & cOrg & "&cTPro=" & cTPro & "&cIdC=" & cIdC & exCo)
Else 
	Response.Redirect("CAMBvistains.asp?" & PackIdInfo & "&cOrg=" & cOrg & "&cTPro=" & cTPro & "&cIdC=" & cIdC & exCo)
End If
%>


