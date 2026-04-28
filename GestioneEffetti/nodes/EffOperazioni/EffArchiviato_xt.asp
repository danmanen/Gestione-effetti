<%
'§:  id:136 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' UPDEFFETTOARCHIVIATO    S  06 01  20010917
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdC | listEff | Mode |  
' CheckErrato |
'*********************************************************************
' NODE: EFF_SET_ARCHIVIATO |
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

CheckErrato = (CheckErrato = 1)

For Each thisIdEff In aIdEff 
  If Mode = "LIST" Then
		ImportPackedVars thisIdEff, Array("coOrg","coTPro","coIdC","thisIdEff"), "|"
  End If

	Confirm = True
	If CheckErrato Then 
		APPCsend "S","GIVEEFFETTO", coOrg,coTPro,coIdC,thisIdEff
		APPCrecv null,"eStato"
		If eStato <> "F" Then Confirm = False
	End If   

	If Confirm Then 
		APPCsend "S", "UPDEFFETTOARCHIVIATO", coOrg, coTPro, coIdC, thisIdEff, Addetto
		APPCrecv 
	End If	
Next

APPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User)
%>