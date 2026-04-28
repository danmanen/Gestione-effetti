<%
'§:  id:143 § cat:EXEC § help:0 § ver:1.5
'*********************************************************************
' STORNAEFFETTO    S  06 01  20010913
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdC | listEff | Mode | 
' AvoidRepeat |
'*********************************************************************
' NODE: EFF_SET_STORNATO |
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

AvoidRepeat = (AvoidRepeat = 1)

For Each thisIdEff In aIdEff 
	If Mode = "LIST" Then
		ImportPackedVars thisIdEff, Array("coOrg","coTPro","coIdC","thisIdEff"), "|"
	End If
  
	Confirm = True
	If AvoidRepeat Then 
		APPCsend "S","GIVEEFFETTO", coOrg,coTPro,coIdC,thisIdEff
		APPCrecv null,null,null,"eStatoInc", _
						 null,null,null,null,null,  _
						 null, "eDataScad" 
						 

		'ecco, ora ho i dettagli dell'effetto						 
						 
						 
		If eStatoInc <> "A" Then
			Confirm = False
		Else 
			Confirm = True
		End If
	End If
			
	If Confirm Then
		APPCsend "S", "STORNAEFFETTO", coOrg, coTPro, coIdC, thisIdEff, Addetto
		APPCrecv 
	End If
Next

APPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User)
%>