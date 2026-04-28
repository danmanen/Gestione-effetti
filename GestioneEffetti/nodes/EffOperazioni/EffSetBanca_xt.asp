<%
'§:  id:141 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' UPDEFFETTOBCAAPPOGGIO     S  06  01  20010917
'*********************************************************************
' Id_User | Org | IdUra | listEff | bABI | bCAB | PackMode |
'*********************************************************************
' NODE: EFF_SET_BANCA |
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

APPCopen

aIdEff = Split(listEff,", ")

'APPCsend "S","EXISTABICAB", bABI,bCAB
'APPCrecv "ExistABICAB" 

'If Not ExistABICAB = 1 Then  
	opCount = 0

	For Each thisIdEff In aIdEff
		If PackMode = "PACKED" Then
			ImportPackedVars thisIdEff, Array("coOrg","coTPro","coIdC","thisIdEff"), "|"
		End If
	  
		APPCsend "S","UPDEFFETTOBCAAPPOGGIO", coOrg,coTPro,coIdC,thisIdEff,bABI,bCAB,Addetto
		APPCrecv 
		
		opCount = opCount + 1
	Next                                                      

	sMsg = "&RE__Message=UPDBCAOK&RE__OpCount=" & OpCount
'Else 
'	sMsg = "&RE__Message=UPDBCANOTEXIST"
'End If

APPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User & sMsg )
%>