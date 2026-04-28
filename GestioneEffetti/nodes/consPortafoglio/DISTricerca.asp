 <%
'§:  id:69 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
'*********************************************************************
' Id_User | Org | IdUra | dsAnno | dsNumero |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<%
Function goBack(Message) 
	Response.Redirect("ricerca.asp?" & PackIdInfo & "&dsAnno=" & dsAnno & _
	                  "&dsNumero=" & dsNumero & "&DISTsearchResult=" & Message)
End Function

APPCopen
APPCsend "S","EXISTDISTINTA", dsAnno,dsNumero
APPCrecv "dsExist"
If dsExist = 1 Then 
	APPCclose
	goBack("DISTNOTFOUND")
End If

Org = Int(Org)
IdUra = Int(IdUra)

APPCsend "S","GIVEDISTINTA", dsAnno,dsNumero
APPCrecv "dsTipo","dsStato","dsOrg","dsIdUra","dsOrgDest","dsIdUraDest"
APPCclose
dsOrg = Int(dsOrg)     : dsOrgDest = Int(dsOrgDest)    
dsIdUra = Int(dsIdUra) : dsIdUraDest = Int(dsIdUraDest)

Select Case dsTipo
Case "A": 'distinta di accompagnamento
	If dsStato = "A" Or dsStato = "B" Or dsStato = "C" Then 
		'24/9/2007: If getUfficio(Org,IdUra) = "INC" Then	goBack("DISTNOAUTH")		
		'24/9/2007: If Org <> dsOrg Or IdUra <> dsIdUra Then goBack("DISTNOAUTH")		
		Response.Redirect("/nodes/xt_nodeEnter.asp?" & PackIdInfoNodes & "&TO__=DIST_ACC_DETT&FW__IdDist=" & dsAnno & "|" & dsNumero)			
	End If 
	'24/9/2007: If Org <> dsOrg Or IdUra <> dsIdUra Then goBack("DISTNOAUTH")		
	Response.Redirect("/nodes/xt_nodeEnter.asp?" & PackIdInfoNodes & "&TO__=DIST_ACC_DETT&FW__IdDist=" & dsAnno & "|" & dsNumero)				
Case "B": 'distinta di presentazione
	If Org <> dsOrg Or IdUra <> dsIdUra Then goBack("DISTNOAUTH")
	Response.Redirect("/nodes/xt_nodeEnter.asp?" & PackIdInfoNodes & "&TO__=DIST_PRES_DETT&FW__IdDist=" & dsAnno & "|" & dsNumero)				
Case "C": 'distinta di reso
	If dsStato = "A" Or dsStato = "B" Or dsStato = "C" Then 
		If getUfficio(Org,IdUra) <> "INC" Then goBack("DISTNOAUTH")		
		Response.Redirect("/nodes/xt_nodeEnter.asp?" & PackIdInfoNodes & "&TO__=DIST_RESO_DETT&FW__IdDist=" & dsAnno & "|" & dsNumero)			
	End If 
	'24/9/2007: If Org <> dsOrgDest Or IdUra <> dsIdUraDest Then goBack("DISTNOAUTH")		
    Response.Redirect("/nodes/xt_nodeEnter.asp?" & PackIdInfoNodes & "&TO__=DIST_RESO_DETT&FW__IdDist=" & dsAnno & "|" & dsNumero)				
Case "D": 'distinta di richiamo
	If getUfficio(Org,IdUra) <> "INC" Then goBack("DISTNOAUTH")
	Response.Redirect("/nodes/xt_nodeEnter.asp?" & PackIdInfoNodes & "&TO__=DIST_RICH_DETT&FW__IdDist=" & dsAnno & "|" & dsNumero)				
Case "E": 'distinta contabile
	If getUfficio(Org,IdUra) <> "INC" Then goBack("DISTNOAUTH")
	Response.Redirect("/nodes/xt_nodeEnter.asp?" & PackIdInfoNodes & "&TO__=DIST_CONT_DETT&FW__IdDist=" & dsAnno & "|" & dsNumero)				
Case Else:
	goBack("DISTNOTFOUND")
End Select

%>