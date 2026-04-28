<%
'§:  id:90 § cat:EXEC § help:0 § ver:1.6 
'*********************************************************************
' GIVEDISTINTA                S  06  01  20010926
' GIVETOTEFFETTIINDISTINTA    S  06  01  20010926
' UPDDISTCONTARCHIVIATA       S  06  01  20010926
' GIVEINSOLUTICONTRATTO       S  09  01  20020508
'*********************************************************************
' Id_User | Org | IdUra | IdDist | 
'*********************************************************************
%>                 
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
Server.ScriptTimeOut = gLongTimeout
Dim valori_upd()
dim nv
			
ImportGetPostVars

ImportPackedVars IdDist, Array("Anno","Numero"), "|"

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

APPCopen

APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv null,null,null,null, null,null,null,null, null,null,null,null, null,null,null,_
         "dNumEff","dTotEff","dDiv","dTotSpeseBanc","dTotSpeseProt","dTotCommiss"

APPCsend "S","GIVETOTEFFETTIINDISTINTA", Anno,Numero
APPCrecv "eDiv","eNumEff","eTotEff","eTotSpeseBanc","eTotSpeseProt","eTotCommiss"

Set errs = Server.CreateObject("Scripting.Dictionary")
Set listStorn = Server.CreateObject("Scripting.Dictionary")

If eDiv          <> dDiv          Then errs.Add "Divisa"   ,1
If Int(eNumEff)  <> Int(dNumEff)  Then errs.Add "Numero Effetti"   ,1
If eTotEff       <> dTotEff       Then errs.Add "Totale Effetti"   ,1
If eTotSpeseBanc <> dTotSpeseBanc Then errs.Add "Spese Bancarie",1
If eTotSpeseProt <> dTotSpeseProt Then errs.Add "Spese Protesto",1
If eTotCommiss   <> dTotCommiss   Then errs.Add "Commissioni"  ,1

If errs.Count = 0 Then

    APPCsend "S","UPDDISTCONTARCHIVIATA", Anno,Numero,Addetto
    APPCrecv
	
	APPCsend "M","GIVEEFFETTIINDISTINTA", Anno,Numero  
	Set listCont = Server.CreateObject("Scripting.Dictionary")
	Do While Not APPCloop.atEnd 
  	  APPCrecv null,null,null,null,null,"cOrg","cTPro","cIdC","cIdVal"
  	  packed = Join(Array(cOrg,cTPro,cIdC,cIdVal),"|")
  	  If listCont.Exists(packed) Then
	  	listCont(packed) = listCont(packed)+1 
	  Else
	  	listCont.Add packed,1
	  End if
	Loop  
  
    '30/11/2007 - definisce se mostrare o no l'alert sui contratti per i quali esistono 3 insoluti 
    'consecutivi ma il successivo è in stato accreditato
    showAlert = false 
    Set listaPraticheAlert = Server.CreateObject("Scripting.Dictionary")
  
    For Each packed In listCont 
        ImportPackedVars packed,Array("cOrg","cTPro","cIdC","cIdVal"),"|"
	  
	    APPCsend "S","GIVEINSOLUTICONTRATTOCAMB", cOrg,cTPro,cIdC,cIdVal
	    APPCrecv "cNumIns","cNumPro","cNumProCons","flagAlert", "iNumEffProtNoSost","IdOrgURA", "iNumLimProtConsecPrec","iNumLimProtConsecCont"
    
        '30/11/2007 - alert 3x eff ins + 1x eff accr consecutivi
        'if Int(cNumProCons) = 0 and flagAlert = "S" then 
		if flagAlert = "S" then 
            showAlert = true
            If not listaPraticheAlert.Exists(cIdC) Then listaPraticheAlert.Add cIdC, cIdC
        else
            showAlert = false
        end if
    
        'If Int(cNumProCons) >= 3 or showAlert Then 
        'If (cint(IdOrgURA) = 1 and (Int(cNumProCons) >= cint(iNumLimProtConsecPrec))) or (cint(IdOrgURA) > 1 and (Int(cNumProCons) >= cint(iNumLimProtConsecCont))) or showAlert Then
    	If showAlert Then 
		
    	    listStorn.Add packed,Int(cNumProCons)
		    APPCsend "M", "GIVEVALORICONTRATTO", cOrg,cTPro, CIdC
		    nv=-1
		
    		Do While Not APPCloop.atEnd 
			
			    APPCrecv "IdValore","TipoValore", "DescTipovalore", "StatoValore", _
					    "StatoIncasso","ImportoValore","Quotacapitale", _
					    "Quotaspese","Quotaeccedente","QuotaeccedentenonProvv", _
					    "DivisaValore","Titoloinsoluto","IdAffid","IdEEE","RagioneSociale", _
					    "IdDistintaValori","IdDistintaIncasso","AnnoIncasso","TipoAffidamento", _
					    "Statoannullo","Causaleinsoluto"
    					
					    ' A=protestato, B=insoluto
    					
			    if  len(trim(Statoannullo))=0 AND (Causaleinsoluto="A" or Causaleinsoluto="B") then
				    nv=nv+1
				    redim preserve valori_upd(nv)
				    valori_upd(nv)=IdValore
			    end if							
		    Loop   
			
			'APPCsend "S", "GIVEVALORESOST", cOrg, cTpro,cIdC,cIdVal
			'APPCrecv "vStatoAnnullo"
			
			dim n
			for n=0 to nv
			
				APPCsend "S", "UPDANNULLONOSOST", cOrg, cTpro,cIdC,valori_upd(n),Addetto
				APPCrecv
				
				APPCsend "S", "UPDMOVME/EVALORE", cOrg, cTpro,cIdC,valori_upd(n),DataAS400(Date()),Addetto
				APPCrecv
				
			next

			APPCsend "S","UPDPRESENZAPROTESTATI", cOrg,cTPro,cIdC,Addetto
			APPCrecv
			
			APPCsend "S","STORNAEFFETTICONTRATTOCAMB", cOrg,cTPro,cIdC,cIdVal,Addetto
			APPCrecv
		End If
	Next
	
End If

APPCclose

retPars = "" 
If errs.Count > 0 Then 
	retPars = retPars & "&Mismatch="
	For Each e In errs : retPars = retPars & e & "|" : Next
	retPars = Mid(retPars,1,Len(retPars)-1)
End If

If listStorn.Count > 0 Then 
	retPars = retPars & "&Storn="
	For Each packed In listStorn : retPars = retPars & packed & "§" : Next
	retPars = Mid(retPars,1,Len(retPars)-1)
End If

if showAlert then
    For Each pAlert In listaPraticheAlert 
        session("listaPraticheAlert") = listaPraticheAlert.Item(pAlert) & ", "
    next
    session("listaPraticheAlert") = left(session("listaPraticheAlert"), len(session("listaPraticheAlert"))-2)
end if

Response.Redirect("DISTContLista.asp?" & PackIdInfo & "&IdDist=" & IdDist & retPars)
%>