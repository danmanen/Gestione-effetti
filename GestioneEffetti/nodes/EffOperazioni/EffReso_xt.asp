<%
'§:  id:140 § cat:EXEC § help:0 § ver:1.6 
'*********************************************************************
' RENDIEFFETTO	     S  06  01  20010913
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdC | listEff | Mode |
' CheckNonCaricato | 
'*********************************************************************
' NODE: EFF_SET_RESO |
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

CheckNonCaricato = (CheckNonCaricato = 1)

For Each thisIdEff In aIdEff
  If Mode = "LIST" Then
		ImportPackedVars thisIdEff, Array("coOrg","coTPro","coIdC","thisIdEff"), "|"
  End If

	Confirm = True
	If CheckNonCaricato Then 
		APPCsend "S","GIVEEFFETTO", coOrg,coTPro,coIdC,thisIdEff
		APPCrecv null,"eStato",null,"eStatoIncasso"
		If eStato = "A" Or eStato = "H" Or eStatoIncasso = "C" Then Confirm = False
	End If   

	If Confirm Then    
		APPCsend "S", "RENDIEFFETTO", coOrg, coTPro, coIdC, thisIdEff, Addetto
		APPCrecv 
	End If
Next

APPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User)
%>