<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
Server.ScriptTimeOut = gLongTimeout
Dim valori_upd()
dim nv
			
Anno    =  request.Form("Anno")
Numero  =  request.Form("Numero")
Addetto = "DSIf"

APPCopen
	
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
   
For Each packed In listCont 
    ImportPackedVars packed,Array("cOrg","cTPro","cIdC","cIdVal"),"|"
  
    APPCsend "S","GIVEINSOLUTICONTRATTOCAMB", cOrg,cTPro,cIdC,cIdVal
    APPCrecv "cNumIns","cNumPro","cNumProCons","flagAlert"
    
    If Int(cNumProCons) >= 3 or showAlert Then
	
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

APPCclose

Response.Write("<h1><i>Operazione Conclusa con successo per distinta " & Anno & "/" & Numero & "!</i></h1>")
Response.Write("<hr /><a href='fix3.asp'>lavora ulteriore distinta</a>")

'if "OLDcode00" = "oldCODE11" then
'
	'APPCsend "M","GIVEEFFETTIINDISTINTA", Anno,Numero  
	'Set listCont = Server.CreateObject("Scripting.Dictionary")
'	
	'Do While Not APPCloop.atEnd 
  	  'APPCrecv null,null,null,null,null,"cOrg","cTPro","cIdC","cIdVal"
  	  'packed = Join(Array(cOrg,cTPro,cIdC,cIdVal),"|")
  	  'If listCont.Exists(packed) Then
	  	'listCont(packed) = listCont(packed)+1 
	  'Else
	  	'listCont.Add packed,1
	  'End if
	'Loop  
'  
  'For Each packed In listCont 
	  'ImportPackedVars packed,Array("cOrg","cTPro","cIdC","cIdVal"),"|"
'	  
	  'APPCsend "S","GIVEINSOLUTICONTRATTOCAMB", cOrg,cTPro,cIdC,cIdVal
		'APPCrecv "cNumIns","cNumPro","cNumProCons"
'    
    'If Int(cNumProCons) >= 3 Then
'    	
'			
			'APPCsend "M", "GIVEVALORICONTRATTO", cOrg,cTPro, CIdC
'			
			'nv=-1
'			
		'Do While Not APPCloop.atEnd 
'			
  				'APPCrecv "IdValore","TipoValore", "DescTipovalore", "StatoValore", _
  						'"StatoIncasso","ImportoValore","Quotacapitale", _
  						'"Quotaspese","Quotaeccedente","QuotaeccedentenonProvv", _
  						'"DivisaValore","Titoloinsoluto","IdAffid","IdEEE","RagioneSociale", _
  						'"IdDistintaValori","IdDistintaIncasso","AnnoIncasso","TipoAffidamento", _
  						'"Statoannullo","Causaleinsoluto"
'  						
  						'' A=protestato, B=insoluto
'  						
  						'if  len(trim(Statoannullo))=0 AND (Causaleinsoluto="A" or Causaleinsoluto="B") then
  							'nv=nv+1
  							'redim preserve valori_upd(nv)
  							'valori_upd(nv)=IdValore
  						'end if							
			'Loop   
'			
'
'			
			'dim n
			'for n=0 to nv
'			
				'APPCsend "S", "UPDANNULLONOSOST", cOrg, cTpro,cIdC,valori_upd(n),Addetto
				'APPCrecv
'				
				'APPCsend "S", "UPDMOVME/EVALORE", cOrg, cTpro,cIdC,valori_upd(n),DataAS400(Date()),Addetto
				'APPCrecv
'				
			'next
'
			'APPCsend "S","UPDPRESENZAPROTESTATI", cOrg,cTPro,cIdC,Addetto
			'APPCrecv
'			
			'APPCsend "S","STORNAEFFETTICONTRATTOCAMB", cOrg,cTPro,cIdC,cIdVal,Addetto
			'APPCrecv
		'End If
	'Next
'
    'Response.Write("<h1><i>Operazione Conclusa con successo!</i></h1>")
'end if

%>