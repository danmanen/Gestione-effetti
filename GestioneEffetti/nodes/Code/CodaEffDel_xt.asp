<%
'§:  id:64 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' DELEFFETTOCODARICHIAMO    S  06  01  20010914
' DELEFFETTOCODARESO        S  06  01  20010914
'*********************************************************************
' Id_User | Org | IdUra | listEff | nomeCoda | 
' PackMode | coOrg | coTPro | coIdC |
'*********************************************************************
' NODE: CODA_DEL_EFF
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars
APPCopen

cntEff = 0
aIdEff = Split(listEff,", ")
For Each thisIdEff In aIdEff 
	If PackMode = "ONLYVAL" Then
		effOrg = coOrg : effTPro = coTPro : effIdC = coIdC : effIdV = thisIdEff
	Else '(PackMode = "ALLPACKED")
		ImportPackedVars thisIdEff,Array("effOrg","effTPro","effIdC","effIdV"),"|"
	End If

	Select Case nomeCoda
	Case "RIC": APPCsend "S", "DELEFFETTOCODARICHIAMO", effOrg,effTPro,effIdC,effIdV
	Case "RES": APPCsend "S", "DELEFFETTOCODARESO",     effOrg,effTPro,effIdC,effIdV
	Case  Else: APPCsend "S", "DELEFFETTOCODARESO",     effOrg,effTPro,effIdC,effIdV : NomeCoda = "RES"
	End Select

	APPCrecv 	
	cntEff = cntEff + 1
Next

APPCclose

Response.Redirect("/nodes/xt_nodeExit.asp?Id_User=" & Id_User & "&RE__Message=EFFDEL" & NomeCoda & "&RE__OpCount=" & cntEff)
%>