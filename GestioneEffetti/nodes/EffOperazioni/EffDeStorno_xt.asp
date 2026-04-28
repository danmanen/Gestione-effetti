<%
'§:  id:178 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' STORNAEFFETTO    S  06 01  20010913
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdC | listEff | Mode | 
' AvoidRepeat |
'*********************************************************************
' NODE: EFF_CLEAR_STORNATO |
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

OpCount = 0
TotCount = 0   
M50 = ""
For Each thisIdEff In aIdEff 
  If Mode = "LIST" Then
		ImportPackedVars thisIdEff, Array("coOrg","coTPro","coIdC","thisIdEff"), "|"
  End If
  
	APPCsend "S", "DESTORNAEFFETTO", coOrg, coTPro, coIdC, thisIdEff, Addetto
	APPCrecv 

	If Not ReturnCode = 50 Then 
		OpCount = OpCount+1
	Else 
		M50 = Mex50
	End If
	TotCount = TotCount+1
Next

APPCclose

Message = "&RE__Message=" 
If TotCount = 0 Then 
	Message = Message & "DESTORNOZERO"
Else
	If OpCount = 0 Then 
		Message = Message & "DESTORNONO&RE__TotCount=" & TotCount & "&RE__OpReason=" & M50
	Else 
		Message = Message & "DESTORNOOK&RE__TotCount=" & TotCount & "&RE__OpCount=" & OpCount & "&RE__OpReason=" & M50
	End If
End If
Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User & Message )
%>