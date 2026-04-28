<%
'§:  id:78 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' GIVEBRUCIANTIINDISTINTA    M  06  01  20010905
' INSDISTINTAEFFETTI         S  06  01  20010905
' UPDDISTINTAPRESENTAZ       S  06  01  20010905
' INSRIGADISTINTA            S  06  01  20010905
' DELRIGADISTINTA            S  06  01  20011022
' GIVEEFFETTIINDISTINTA      M  06  01  20010905
' UPDDISTINTAINVIAGGIO       S  06  01  20010905
'*********************************************************************
' Id_User | Org | IdUra | IdDist | DatiUraDest
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars

ImportPackedVars IdDist, Array("Anno","Numero"), "|"

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen

'controlla se ci sono effetti brucianti in questa distinta di accompagnamento

APPCsend "M","GIVEBRUCIANTIINDISTINTA",	Anno,Numero
If Not APPCloop.atEnd Then
  
	'recupera la lista degli effetti brucianti e li divide per distinta
	Set listEffBruc = Server.CreateObject("Scripting.Dictionary")    
	cntEUR = 0 : cntLIT = 0	
	Do While Not APPCloop.atEnd 
		APPCrecv "presOrg","presTPro","presIdC","presIdV","presDiv"

		listEffBruc.Add presOrg & "|" & presTPro & "|" & presIdC & "|" & presIdV	, presDiv
		If presDiv = "LIT" Then : cntLIT = cntLIT + 1 : Else : cntEUR = cntEUR + 1 : End If
	Loop

	'crea uno o due distinte di pres a seconda delle divise degli effetti brucianti
	brucResult = ""
	If cntLIT > 0 Then 
		APPCsend "S", "INSDISTINTAEFFETTI" , Addetto
		APPCrecv "presAnnoLIT","presNumeroLIT"

		'APPCsend "S", "UPDDISTINTAPRESENTAZ", presAnnoLIT,presNumeroLIT,Org,IdUra,"LIT","","","","101",Addetto
		APPCsend "S", "UPDDISTINTAPRESENTAZ", presAnnoLIT,presNumeroLIT,Org,IdUra,"LIT","","","","001",Addetto
		APPCrecv
		brucResult = brucResult & "&presDistLIT=" & presAnnoLIT & "|" & presNumeroLIT
	End If
	If cntEUR > 0 Then 
		APPCsend "S", "INSDISTINTAEFFETTI" , Addetto
		APPCrecv "presAnnoEUR","presNumeroEUR"
		
		APPCsend "S", "UPDDISTINTAPRESENTAZ", presAnnoEUR,presNumeroEUR,Org,IdUra,"EUR","","","","101",Addetto
		APPCrecv
		brucResult = brucResult & "&presDistEUR=" & presAnnoEUR & "|" & presNumeroEUR
	End If
		
	'inserisce ogni effetti bruciante nella distinta di pres della rispettiva divisa, rimuove tali effetti da questa distinta
	For Each effBruc In listEffBruc
		ImportPackedVars effBruc, Array("presOrg","presTPro","presIdC","presIdV"), "|"	

		APPCsend "S", "DELRIGADISTINTA" , presOrg,presTPro,presIdC,presIdV,Anno,Numero,Addetto
		APPCrecv 

    If listEffBruc(effBruc) = "LIT" Then
			APPCsend "S","INSRIGADISTINTA", presOrg,presTPro,presIdC,presIdV,presAnnoLIT,presNumeroLIT,"B",Addetto
		Else
			APPCsend "S","INSRIGADISTINTA", presOrg,presTPro,presIdC,presIdV,presAnnoEUR,presNumeroEUR,"B",Addetto
		End If
		APPCrecv
	Next

Else
	brucResult = ""
End If

'controlla che vi siano ancora effetti presenti in distinta
APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv null,null,null,null,null,null, _
		     null,null,null,null,null,null, _
     		 null,null,null, "dNumAlleg"
If Int(dNumAlleg) = 0  Then
	APPCClose
  noEff = "&noeffDist=" & Anno & "|" & "Numero"
  Response.Redirect("DISTAccLista.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra & noeffDist & brucResult & "&LastOp=SEND")
End If

'infine invia la distinta
APPCsend "S", "UPDDISTINTAINVIAGGIO" , Anno,Numero,Addetto
APPCrecv

APPCclose
Response.Redirect("DISTAccLista.asp?Id_User=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra & brucResult & "&LastOp=SEND")
%>