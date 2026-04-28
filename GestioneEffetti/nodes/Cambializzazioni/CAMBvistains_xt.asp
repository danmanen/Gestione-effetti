<%
'§:  id:180 § cat:EXEC § help:0 § ver:1.1
'*********************************************************************
'	EXISTCONTRATTO      S	08	01	20011210				  
'	INSCONTRATTO        S	08	01	20011210				  
'	INSTRASSATO					S	08	01	20011210			
'	UPDTRASSATO         S	08	01	20011210
'	INSEFFETTICAMB      S	08	01	20011210
'*********************************************************************
'  Org | TipoProdotto | IdC | IdAff | Id_User | 
'  Data | Importo | Divisa | TipoVal | StatoValore |
'  NumRic | DataRic | CapitaleRic | SpeseRic | 
'  StatoIncasso | ContoVers | DataVers | 
'  AssABI | AssCAB | AssConto |
'  EffProto | EffData |
'  RicData | RicTipo | RicEmitt | RicNum |
'  valTab | CountVals |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars()
DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBopen_Sistemi

APPCopen

If Importo > 0 Then 
	
	APPCsend "S","EXISTCONTRATTO", cOrg,cTPro,cIdC
	APPCrecv "contExist"
	If ReturnCode = 1 Then
		APPCsend "S","INSCONTRATTO", cOrg,cTPro,cIdC,Org,IdUra,Addetto 
	  APPCrecv	
	End If

	APPCsend "S","INSTRASSATO", cOrg 
	APPCrecv "traId"

	APPCsend "S","UPDTRASSATO", cOrg, traId, UCase(firNome), UCase(firVia), firCap, _
                               UCase(firLoc),UCase(firCom),UCase(firProv) 
	APPCrecv
	
	APPCsend "S","INSEFFETTICAMB",cOrg,cTPro,cIdC,Org,IdUra,traId, _
								"00000000", 1, 1, _
								Divisa, ImportoAS400(Importo, Divisa), _
								ABI, CAB, "A", Addetto, Addetto  
	OpCount = OpCount+1 																		
	APPCrecv
	
End If

If Importo > 0 Then : sMsg = "&Message=VISTAINSOK" : Else : sMsg = "&Message=VISTAINSNO" : End If
Response.Redirect("CAMBcontr.asp?" & PackIdInfo & sMsg & "&cOrg=" & cOrg & "&cTPro=" & cTPro & "&cIdC=" & cIdC & "&cTipo=B")
%>