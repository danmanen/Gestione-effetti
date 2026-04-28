
<%
'§:  id:50 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEFFETTO        S  06  01  20010904
' GIVECONTRATTO     S  06  01  20010904
' GIVETRAENTE
' GIVESPORTELLOBCA	S  06  01  20010904
' EXISTABICAB       S  06  01  20010904
'*********************************************************************
'*********************************************************************
' POPUP_STYLE
'*********************************************************************
%>
<%
' WANT_LIBS:
' /lib/lib_Globals.asp
' /lib/lib_DB.asp
' /lib/lib_APPC.asp [APPCopen]
' /lib/lib_Utils.asp
'
' WANT_PARS:
' Org | IdUra | eOrg | eTPro | eIdC | eIdV |
%>
<%
If Not USE_POPUP_AS_INCLUDE Then
	%>
	<!--#include virtual="/lib/lib_Globals.asp"-->
	<!--#include virtual="/lib/lib_Utils.asp"-->
	<!--#include virtual="/lib/lib_DB.asp"-->
	<!--#include virtual="/lib/lib_DB_NSR.asp"-->
	<!--#include virtual="/lib/lib_APPC.asp"-->		

	<html>
	<head>
	<link rel="stylesheet" type="text/css" href="/effetti_style.css">
	<script src="/lib/lib_script_common.js"></script>
	<script>
	function storico()
	{
		sDisp(a('storico'),a('storico').style.display=='none');
	}
	</script>
	</head>
	
	<body onload="window.focus()">
	
	<h2>Dettaglio Effetto</h2>	
	<%
	ImportGetPostVars
	
	ImportPackedVars IdEff, Array("eOrg","eTPro","eIdC","eIdV"), "|"
	epartIdC = Mid(eIdC,7)
	
	APPCopen
	
	APPCsend "S","GIVECONTRATTO", eOrg,eTPro,eIdC
	APPCrecv null,"eNomeCliente"
	%>
	<h4><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=epartIdC%>&nbsp;<%=eIdV%>&nbsp;<%=eNomeCliente%></h4>	
	<%
End If
NSR_DBopen
%>
<%'---------------------------------------- s: DATI EFFETTO --------------------------------%>
<%
APPCsend "S","GIVEEFFETTO", eOrg,eTPro,eIdC,eIdV
APPCrecv "eTipo","eStato","eDataVarStato","eStatoInc","eIdTras",_
         "eDivisa","eImporto","eABI","eCAB","eDataEmiss","eDataScad",_
         "eOrgDest","eIdUraDest",_
         "eDivisaSpese","eImpSpCommiss","eImpSpInsoluto","eImpSpProtesto","eImpSpRichiamo",_
         "eisBruc","eisDecur","eAdto","eIdEE","eIdProgOrig",_
         "eIdAff","eImpSpePresCliente","eTipoTrassato"
         
APPCsend "S","GIVEEFFETTOENTEESTERNO", eOrg,eTPro,eIdC,eIdV
APPCrecv "IdE","RagioneSociale"

APPCsend "S","GIVEREFEFFETTO", eOrg,eTPro,eIdC,eIdV
APPCrecv "DataCarico","DataArchiviazione","AnnoDistintaAccompagnamento","IdDistintaAccompagnamento","StatoDistintaAccompagnamento","ImportoDistintaAccompagnamento","DivisaDistintaAccompagnamento","DataPresentazione","AnnoDistintaPresentazione","IdDistintaPresentazione","StatoDistintaPresentazione","ImportoDistintaPresentazione","DivisaDistintaPresentazione","DataStorno","DataRichiamo","AnnoDistintaRichiamo","IdDistintaRichiamo","StatoDistintaRichiamo","ImportoDistintaRichiamo","DivisaDistintaRichiamo","DataAccredito","DataInsoluto","AnnoDistintaContabile","IdDistintaContabile","StatoDistintaContabile","ImportoDistintaContabile","DivisaDistintaContabile","DataReso","AnnoDistintaReso","IdDistintaReso","StatoDistintaReso","ImportoDistintaReso","DivisaDistintaReso"


if (AnnoDistintaReso <> "" and IdDistintaReso <> "") then
    APPCsend "S","GIVEDISTINTAEFFETTOGEN", eOrg,eTPro,eIdC,eIdV,"C"
    APPCrecv "DstResoAnno","DstResoID","DstResodPreparazione","DstResoDescrizioneCluster"
    DstResoDescrizioneCluster = trim(DstResoDescrizioneCluster)
end if     

'response.write "APPCsend S GIVEEFFETTOURAOLD " & "$" & eOrg  & "$" & eTPro & "$" & eIdC & "$" & eIdV
APPCsend "S","GIVEEFFETTOURAOLD", eOrg,eTPro,eIdC,eIdV
APPCrecv "oldOrgUra", "oldIdUra", "oldDescUra"


DBopen
eTipo = Decodifica(eTipo,"EFFtipo")
eStato = Decodifica(eStato,"EFFstato")
eStatoInc = Decodifica(eStatoInc,"EFFstatoinc")
StatoDistintaAccompagnamento = Decodifica(StatoDistintaAccompagnamento,"DISTstato")
StatoDistintaPresentazione = Decodifica(StatoDistintaPresentazione,"DISTstato")
StatoDistintaContabile = Decodifica(StatoDistintaContabile,"DISTstato")
StatoDistintaRichiamo = Decodifica(StatoDistintaRichiamo,"DISTstato")
StatoDistintaReso = Decodifica(StatoDistintaReso,"DISTstato")
DBclose
                                          
NoSpese = (eImpSpCommiss = 0 And eImpSpInsoluto = 0 And eImpSpProtesto = 0 And eImpSpRichiamo = 0)
                                          
ebDescBanca = GetNomeBanca(eABI,eCAB,"Descrizione banca non disponibile")
eOrgDestDesc = GetNomeUfficio(eOrgDest,eIdUraDest,"Descrizione ufficio non disponibile") & "&nbsp;(" & eOrgDest & "&nbsp;" & eIdUraDest & ")"
if len(oldDescUra) > 0 then
	eOrgDestDescOld = oldDescUra & " (" & oldOrgUra & " " & oldIdUra & ")"
else
	eOrgDestDescOld = "Descrizione ufficio non disponibile" & " (" & oldOrgUra & " " & oldIdUra & ")"
end if

isScad = (eDataScad < DataAS400(Date())) 
%>
<table class="riepilogo">
	<col class="t"><col><col class="t"><col><col class="t"><col>
	<th colspan="6">Dati Generici Effetto</th>
	<tr>
		<td nowrap>Tipo</td>
		<td nowrap class="fTxt"><%=eTipo%></td>
		<td nowrap>Stato</td>
		<td nowrap class="fTxt"><%=eStato%></td>
		<td nowrap>Stato Incasso</td>
		<td nowrap class="fTxt"><%=eStatoInc%></td>
	</tr>
	<tr>
		<td nowrap>Decurtato ?</td>
		<td nowrap class="fTxt"><%If eisDecur="S" Then: Response.Write("s&#236;") :Else: Response.Write("no") :End If%></td>
		<td nowrap>Scade il</td>
		<td nowrap class="fDat"><%=SistemaData(eDataScad)%></td>
		<% If Not isScad Then %>
			<td nowrap>Bruciante ?</td>
			<td nowrap class="fTxt"><%If eisBruc="S" Then: Response.Write("s&#236;") :Else: Response.Write("no") :End If%></td>
		<% Else %>
			<td nowrap>Scaduto ?</td>
			<td nowrap>s&#236;</td>		
		<% End If %>
	</tr>
	<tr>
		<td nowrap>Validato da</td>
		<td nowrap colspan="5" class="fTxt"><%=eOrgDestDesc%></td>
	</tr>
	<tr>
		<td nowrap>URA di origine</td>
		<td nowrap colspan="5" class="fTxt"><%=eOrgDestDescOld%></td>
	</tr>
	<tr>
		<td nowrap>Banca appoggio</td>
		<td colspan="4" rowspan="1" class="fTxt"><%=ebDescBanca%></td>
		<td nowrap class="fTxt" rowspan="1" valign="bottom">(<%=eABI%>&nbsp;<%=eCAB%>)</td>
	</tr>
	<!--<tr><td>&nbsp;</td></tr>-->
	<tr>
		<td nowrap>Importo Effetto</td>
		<td nowrap class="fCur"><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
		<td nowrap>Bollo Minimo
		<%
		impBol = 0
		If eDivisa = "LIT" Then impBol = Int(eImporto) / 100
		If eDivisa = "EUR" Then impBol = CDbl(eImporto) / 100
		impBol = Replace(Replace(CStr(FormatNumber((impBol * 12) / 1000 , 2)),".",""),",","")
		%></td>
		<td nowrap class="fCur"><%=SistemaCont(impBol,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
		<td nowrap>Spese pres.</td>
		<td nowrap class="fCur"><%=SistemaCont(eImpSpePresCliente,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
	</tr>
	<% If Not NoSpese Then %>
	<tr>
		<td nowrap>Spese richiamo</td>
		<td nowrap class="fCur"><%=SistemaCont(eImpSpRichiamo,eDivisaSpese)%>&nbsp;<%=OutDiv(eDivisaSpese)%></td>
		<td nowrap>Spese insoluto</td>
		<td nowrap class="fCur"><%=SistemaCont(eImpSpInsoluto,eDivisaSpese)%>&nbsp;<%=OutDiv(eDivisaSpese)%></td>
		<td nowrap>Spese protesto</td>
		<td nowrap class="fCur"><%=SistemaCont(eImpSpProtesto,eDivisaSpese)%>&nbsp;<%=OutDiv(eDivisaSpese)%></td>
	</tr>
	<tr>
		<td nowrap>Commissioni</td>
		<td nowrap class="fCur"><%=SistemaCont(eImpSpCommiss,eDivisaSpese)%>&nbsp;<%=OutDiv(eDivisaSpese)%></td>
		<td></td><td></td><td></td><td></td>
	</tr>
	<% Else %>
		<tr>
			<td nowrap>Spese </td>
			<td nowrap class="fTxt" colspan="5">non ci sono spese associate a questo effetto</td>
		</tr>
	<% End If %>
</table>
<%'---------------------------------------- e: DATI EFFETTO --------------------------------%>
<br>
<%
if eTipoTrassato = "D" then
'---------------------------------------- s: DATI TRASSATO --------------------------------%>
<%
APPCsend "S","GIVETRAENTE", eIdTras
APPCrecv "tIdStruttura", "tCognome", "tNome", "tTipologia", "tSesso", "tCodiceFiscale", _
    "tDataNascita", "tLuogoNascita", "tProvinciaNascita", _
    "tTipoDocumento", "tNrDocumento", "tDataDocumento", "tLuogoRilascio", "tEnteRilascio", _
    "tVia_residenza", "tCAP_residenza", "tLocalita_residenza", "tComune_residenza", _
    "tProvincia_residenza", "tNazione_residenza", "tTel_residenza", "tAddettoIns"
%>
<table border="0">
<tr>
	<td>
		<table class="riepilogo">
			<col class="t"><col><col class="t"><col><col class="t"><col>
			<th colspan="6">Dati Trassato</th>
			<tr>
				<td nowrap>Cognome</td>
				<td nowrap><%=tCognome%></td>
				<td nowrap>Nome</td>
				<td nowrap><%=tNome%></td>
				<td nowrap>Sesso</td>
				<td nowrap><%=tSesso%></td>
			</tr>
			<tr>
				<td nowrap>Codice Fiscale</td>
				<td nowrap><%=tCodiceFiscale%></td>
				<td nowrap>Data di Nascita</td>
				<td nowrap><%=sistemadata(tDataNascita)%></td>
				<td nowrap>Luogo di nascita</td>
				<td nowrap><%=tLuogoNascita%></td>
			</tr>
			<tr>
				<td nowrap>Tipo Documento</td>
				<td nowrap><%=decodificaNSR(tTipoDocumento,"TipoDocTrassato")%></td>
				<td nowrap>Nr.Documento</td>
				<td nowrap><%=tNrDocumento%></td>
				<td nowrap>Data Documento</td>
				<td nowrap><%=sistemadata(tDataDocumento)%></td>
			</tr>
			<tr>
				<td nowrap>Ente Rilascio</td>
				<td nowrap><%=decodificaNSR(tEnteRilascio,"TipoEnteRilascioDoc")%></td>
				<td nowrap>Luogo dis Rilascio</td>
				<td nowrap colspan="3"><%=tLuogoRilascio%></td>
			</tr>
			<tr>
				<td nowrap>Via Residenza</td>
				<td nowrap><%=tVia_residenza%></td>
				<td nowrap>CAP Residenza</td>
				<td nowrap><%=tCAP_residenza%></td>
				<td nowrap>Località Residenza</td>
				<td nowrap><%=tLocalita_residenza%></td>
			</tr>
			<tr>
				<td nowrap>Comune Residenza</td>
				<td nowrap><%=tComune_residenza%></td>
				<td nowrap>Provincia Residenza</td>
				<td nowrap><%=tProvincia_residenza%></td>
				<td nowrap>Telefono Residenza</td>
				<td nowrap><%=tTel_residenza%></td>				
			</tr>
			<tr>
				<td nowrap>Nazione Residenza</td>
				<td nowrap colspan="5"><%=tNazione_residenza%></td>
			</tr>			
		</table>
<%'---------------------------------------- e: DATI TRASSATO --------------------------------
else
  '---------------------------------------- e1: DATI TRASSATO NOTO --------------------------------%>
    <!--#include virtual="/lib/lib_APPC_HUB.asp"-->
    <%  APPCsend "S","GIVEINFOCLIENTE", left(eIdTras,3), eIdTras
        APPCrecv "cliCognome","cliNome",null, null, "cliCF", null, "cliDataNascita","cliLuogoNascita",null,"cliProvinciaNascita", "cliPIVA"
        
        APPCopen_HUB
        APPCsend_HUB "S","GIVERESIDENZACLIENTE", left(eIdTras,3), eIdTras
        APPCrecv_HUB "cliIndirizzo","cliLocalita","cliComune","cliProvincia","cliCAP","cliNazione"
    %> 
        <table class="riepilogo">
		<th colspan="4">Dati Trassato</th>
		<tr>
            <td colspan="4" align="center">Il trassato dell'effetto è <b><%=ucase(decodificaNSR(eTipoTrassato,"TipoTraente")) %></b> del contratto.</td>
        </tr>
		<col class="t"><col><col class="t"><col>
		<tr>
			<td nowrap>Cognome</td>
			<td nowrap><%=cliCognome%></td>
			<td nowrap>Nome</td>
			<td nowrap><%=cliNome%></td>
		</tr>
		<tr>	    
			<td nowrap>Data di Nascita</td>
			<td nowrap><%=sistemadata(cliDataNascita)%></td>
			<td nowrap>Luogo di nascita</td>
			<td nowrap><%=cliLuogoNascita%></td>
		</tr>
		<tr>			
			<td nowrap>Provincia di nascita</td>
			<td nowrap><%=cliProvinciaNascita%></td>			
			<td nowrap>C.F. / P. IVA</td>
			<td nowrap><%=cliCF & " / " & cliPIVA%></td>
		</tr>
		<tr><td colspan="4">RESIDENZA</td></tr>
		<tr>
			<td nowrap>Via Residenza</td>
			<td nowrap><%=cliIndirizzo%></td>
			<td nowrap>CAP Residenza</td>
			<td nowrap><%=cliCAP%></td>
		</tr>
		<tr>
			<td nowrap>Comune Residenza</td>
			<td nowrap><%=cliComune%></td>
            <td nowrap>Località Residenza</td>
			<td nowrap><%=cliLocalita%></td>
		</tr>
		<tr>
			<td nowrap>Provincia Residenza</td>
			<td nowrap><%=cliProvincia%></td>		
			<td nowrap>Nazione Residenza</td>
			<td nowrap><%=cliNazione%></td>	
		</tr>

<%  
    APPCsend_HUB "S","GIVEDOMICILIOCLIENTE", left(eIdTras,3), eIdTras
    APPCrecv_HUB "DcliIndirizzo","DcliPresso","DcliLocalita","DcliComune","DcliProvincia","DcliCAP","DcliNazione","DcliIndirizzoAlternativo"
    APPCclose_HUB
%>		
	    <tr><td colspan="4">DOMICILIO</td></tr>
		<tr>
			<td nowrap>Presso</td>
			<td nowrap><%=DcliPresso%></td>		
		</tr>
		<tr>
			<td nowrap>Via Domicilio</td>
			<td nowrap><%=DcliIndirizzo%></td>
			<td nowrap>CAP Domicilio</td>
			<td nowrap><%=DcliCAP%></td>
		</tr>
		<tr>
			<td nowrap>Comune Domicilio</td>
			<td nowrap><%=DcliComune%></td>
            <td nowrap>Località Domicilio</td>
			<td nowrap><%=DcliLocalita%></td>
		</tr>
		<tr>
			<td nowrap>Provincia Domicilio</td>
			<td nowrap><%=DcliProvincia%></td>		
			<td nowrap>Nazione Domicilio</td>
			<td nowrap><%=DcliNazione%></td>	
		</tr>
	</table> 
    <br />
<%'---------------------------------------- e1: DATI TRASSATO NOTO --------------------------------
end if
%>
	</td>
</tr>
<tr>
	<td align="center" valign="middle" colspan="6">
		<input class="button "type="button" value="Storico Effetto" onclick="storico()" id=button1 name=button1>
	</td>
</tr>
</table>
<%
'------------------------------------------- storico --------------------------------------%>
<%	


	if int(IdDistintaAccompagnamento) = 0 then 
		riga1 = "style='display: none'"
	end if
	
	if int(IdDistintaPresentazione) = 0 then 
		riga2 = "style='display: none'"
	end if
	
	if int(IdDistintaRichiamo) = 0 then 
		riga3 = "style='display: none'"
	end if
	
	if int(IdDistintaContabile) = 0 then 
		riga4 = "style='display: none'"
	end if
	
	if int(IdDistintaReso) = 0 then 
		riga5 = "style='display: none'"
	end if
%>
<table class="riepilogo" id="storico" style="display: none">
	<col class="t"><col><col class="t"><col><col class="t"><col><col class="t"><col><col class="t"><col>
	<th colspan="10">Storico Effetto</th>
	<tr>
		<td colspan="5" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Ente Esterno</td><td colspan="5" align="center"><%=RagioneSociale%></td>
	</tr>	
	<tr>
		<td colspan="5" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Data Carico</td><td colspan="5" align="center"><%=SistemaData(DataCarico)%></td>
	</tr>	
	<tr>
		<td colspan="5" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Data Storno</td><td colspan="5" align="center"><%=SistemaData(DataStorno)%></td>
	</tr>	
	<tr>
		<td colspan="5" align="left">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Data Accredito</td><td colspan="5" align="center"><%=SistemaData(DataAccredito)%></td>
	</tr>	
	<tr <%=riga1%>>
		<td colspan="10" align="center" bgcolor="#D6D1C5">Distinta di Accompagnamento</td>
	</tr>
	<tr <%=riga1%>>
		<td>Data Archiviazione</td><td><%=SistemaData(DataArchiviazione)%></td>
		<td>Anno</td><td><%=AnnoDistintaAccompagnamento%></td>
		<td>Id</td><td align="right"><%=int(IdDistintaAccompagnamento)%></td>
		<td>Stato</td><td><%=StatoDistintaAccompagnamento%></td>
		<td>Importo</td><td align="right"><%=SistemaCont(ImportoDistintaAccompagnamento,DivisaDistintaAccompagnamento)%>&nbsp;<%=OutDiv(DivisaDistintaAccompagnamento)%></td>
	</tr>
	<tr <%=riga2%>>
		<td colspan="10" align="center" bgcolor="#D6D1C5">Distinta di Presentazione</td>
	</tr>
	<tr <%=riga2%>>
		<td>Data Presentazione</td><td><%=SistemaData(DataPresentazione)%></td>
		<td>Anno</td><td><%=AnnoDistintaPresentazione%></td>
		<td>Id</td><td align="right"><%=int(IdDistintaPresentazione)%></td>
		<td>Stato</td><td><%=StatoDistintaPresentazione%></td>
		<td>Importo</td><td align="right"><%=SistemaCont(ImportoDistintaPresentazione,DivisaDistintaPresentazione)%>&nbsp;<%=OutDiv(DivisaDistintaPresentazione)%></td>
	</tr>
	<tr <%=riga3%>>
		<td colspan="10" align="center" bgcolor="#D6D1C5">Distinta di Richiamo</td>
	</tr>
	<tr <%=riga3%>>
		<td>Data Richiamo</td><td><%=SistemaData(DataRichiamo)%></td>
		<td>Anno</td><td><%=AnnoDistintaRichiamo%></td>
		<td>Id</td><td align="right"><%=int(IdDistintaRichiamo)%></td>
		<td>Stato</td><td><%=StatoDistintaRichiamo%></td>
		<td>Importo</td><td align="right"><%=SistemaCont(ImportoDistintaRichiamo,DivisaDistintaRichiamo)%>&nbsp;<%=OutDiv(DivisaDistintaRichiamo)%></td>
	</tr>
	<tr <%=riga4%>>
		<td colspan="10" align="center" bgcolor="#D6D1C5">Distinta Contabile</td>
	</tr>	
	<tr <%=riga4%>>
		<td>Data Insoluto</td><td><%=SistemaData(DataInsoluto)%></td>
		<td>Anno</td><td><%=AnnoDistintaContabile%></td>
		<td>Id</td><td align="right"><%=int(IdDistintaContabile)%></td>
		<td>Stato</td><td><%=StatoDistintaContabile%></td>
		<td>Importo</td><td align="right"><%=SistemaCont(ImportoDistintaContabile,DivisaDistintaContabile)%>&nbsp;<%=OutDiv(DivisaDistintaContabile)%></td>
	</tr>
	<tr <%=riga5%>>
		<td colspan="10" align="center" bgcolor="#D6D1C5">Distinta di Reso
		<%if DstResoDescrizioneCluster <> "" then  %>
		    &nbsp;<b>
		    <span style="background-color:red;color:White;">&nbsp;Cluster Cessione:&nbsp;</span><span style="background-color:lightsalmon;">&nbsp;<%=DstResoDescrizioneCluster%>&nbsp;</span>
		    </b>
		<%end if  %>
		</td>
	</tr>	
	<tr <%=riga5%>>
		<td>Data Reso</td><td><%=SistemaData(DataReso)%></td>
		<td>Anno</td><td><%=AnnoDistintaReso%></td>
		<td>Id</td><td align="right"><%=int(IdDistintaReso)%></td>
		<td>Stato</td><td><%=StatoDistintaReso%></td>
		<td>Importo</td><td align="right"><%=SistemaCont(ImportoDistintaReso,DivisaDistintaReso)%>&nbsp;<%=OutDiv(DivisaDistintaReso)%></td>
	</tr>
</table>
<%'------------------------------------------- e: storico --------------------------------------%>
<%
If Not USE_POPUP_AS_INCLUDE Then
	APPCclose
	%>
	</body>
	</html>
	<%
End If
NSR_DBclose
%>