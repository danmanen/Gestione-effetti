<%
'§:  id:103 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' INSDISTINTAEFFETTI         S  06  01  20010906
' UPDDISTINTAPRESENTAZ       S  06  01  20010906
' UPDBRUCIANTIINDISTINTA     S  06  01  20010906
'*********************************************************************
' Id_User | Org | IdUra | DivDist | OrgApparten |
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

'Response.Write("OrgApparten=" & Org)

APPCopen

APPCsend "S","INSDISTINTAEFFETTI", Addetto
APPCrecv "Anno","Numero"

If getUfficio(Org,IdUra)<>"INC" Then
	'APPCsend "S","UPDDISTINTAPRESENTAZ", Anno,Numero,Org,IdUra,DivDist,"","","",Org,Addetto
	APPCsend "S","UPDDISTINTAPRESENTAZ", Anno,Numero,Org,IdUra,DivDist,"","","","001",Addetto
	APPCrecv 

	APPCsend "S","UPDBRUCIANTIINDISTINTA", Org,IdUra,Anno,Numero,DivDist,Addetto
	APPCrecv
Else
	'APPCsend "S","UPDDISTINTAPRESENTAZ", Anno,Numero,Org,IdUra,DivDist,"","","",OrgApparten,Addetto
	APPCsend "S","UPDDISTINTAPRESENTAZ", Anno,Numero,Org,IdUra,DivDist,"","","","001",Addetto
	APPCrecv 
End If 

APPCclose

If getUfficio(Org,IdUra) = "INC" Then
	Response.Redirect("../Dett/EffListaInc.asp?" & PackIdInfo & "&NewDist=1" & "&IdDist=" & Join(Array(Anno,Numero),"|") )
Else
	Response.Redirect("DistPresLista.asp?" & PackIdInfo & "&Message=INSDISTOK")
End If
%>