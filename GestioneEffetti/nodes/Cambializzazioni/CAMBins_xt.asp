<%
'§:  id:241 § cat:EXEC § help:0 § ver:1.1
'*********************************************************************
'	EXISTCONTRATTO      S	08	01	20011210				  
'	INSCONTRATTO        S	08	01	20011210				  
'	INSTRAENTE
'	UPDTRAENTE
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
DBclose_Sistemi
APPCopen

Function T(fld,tab) : T = Eval(fld & tab) : End Function

bHaveVals = false
For i = 0 To countVals - 1
	If T("Rata",i) <> "" And T("ABI",i) <> "" Then bHaveVals = True
Next

OpCount = 0
If bHaveVals Then 
	
	APPCsend "S","EXISTCONTRATTO", cOrg,cTPro,cIdC
	APPCrecv "contExist"
	If ReturnCode = 1 Then
		APPCsend "S","INSCONTRATTO", cOrg,cTPro,cIdC,Org,IdUra,Addetto 
	    APPCrecv	
	End If
    
    'QAA - nuova gestione traenti/trassati
    if cbTrassato = "NUOVO" then
        'INSTRAENTE per il sistema GE
        APPCsend "S","INSTRAENTE", "9998", Addetto
        APPCrecv "traId"
        tipoTrassato = "D" 'D=trassato
        'UPDTRAENTE
        APPCsend "S","UPDTRAENTE", traId, ucase(Tcognome),ucase(Tnome),"1", ucase(Tsesso), _
            ucase(TCodiceFiscale),Tdatanascita,ucase(Tluogonascita),ucase(Tprovincianascita), _
            ucase(Ttipo),ucase(Tnumerodoc), Tdatarilascio, ucase(Tluogorilascio),ucase(Tente), _
            ucase(tVia_residenza),Tcap_Residenza, ucase(Tlocalita_Residenza), _
            ucase(Tcomune_Residenza), ucase(Tprovincia_Residenza), _
            ucase(tNazione_residenza),ucase(Ttel_Residenza), "0", ucase(Addetto)
	    APPCrecv
	else
	    tmpTrassato = split(IdTrassato,"|")
        tipoTrassato = tmpTrassato(0)
        traId = tmpTrassato(1)
	end if
	
	For i = 0 To countVals - 1
		If T("Rata",i) <> "" And T("ABI",i) <> "" Then 

			Select Case T("dt_mode_",i)
			Case "D": DtMode = "A"
			Case "T": DtMode = "B"
			Case "E": DtMode = "C"
			End Select
			
			APPCsend "S","INSEFFETTICAMB",cOrg,cTPro,cIdC,Org,IdUra, _
				traId, DataAS400(T("dFrom",i)), Int(T("NCamb",i)), _
				Int(T("Freq",i)), Divisa, ImportoAS400(T("Rata",i), _
				Divisa), T("ABI",i), T("CAB",i), "B", Addetto, Addetto, _
				DtMode, tipoTrassato
			OpCount = OpCount+1 																		
			APPCrecv
		End If		
	Next

End If

If OpCount > 0 Then : sMsg = "&Message=INSOK&OpCount="&OpCount : Else : sMsg= "&Message=INSNO" : End If
Response.Redirect("CAMBcontr.asp?" & PackIdInfo & sMsg & "&cOrg=" & cOrg & "&cTPro=" & cTPro & "&cIdC=" & cIdC & "&cTipo=B")
%>