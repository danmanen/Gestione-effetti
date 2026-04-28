<%
'§:  id:268 § cat:PAGE § help:1 § ver:1.5 
'*********************************************************************
' EXISTCONTRATTO             S  06  01  20010912
' GIVECONTRATTO              S  06  01  20010912
' GIVEDATICONTRATTO          S  06  01  20010912
' GIVEEFFETTICONTRATTO       M  06  01  20010912
' GIVEUFFICI                 M  06  01  20010914
'*********************************************************************
' Id_User | Org | IdUra | coOrg | coTPro | coIdc | 
' Message | OpCount | TotCount |
'*********************************************************************
' NODE : POSIZIONE |
' NODE_TO : EFF_SET_RESO | EFF_SET_STORNATO | EFF_STORNO_CONTRATTO | 
'           CONT_TITOLARITA | CODA | CODA_DEL_EFF | EFF_SET_BANCA |
'           EFF_CLEAR_STORNATO | 
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_DB_NSR.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars 
   If Not ValidateUser Then RedirectLogin 
   bDoSAMORedirect = false 
   ERRORISAMOINDIRIZZOAMBIGUO = false
   ERRORISAMOINDIRIZZOINESISTENTE = false
   ERRORISAMOCF = ""
%>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="/effetti_style.css">

    <script>
    function ConvalidaModuloSoloNome() 
    {
        if (ValidateEmpty(frmDiagNome.TcognomeNUOVO, "Cognome") == false) {frmDiagNome.TcognomeNUOVO.focus(); return false;}
        if (ValidateEmpty(frmDiagNome.TnomeNUOVO, "Nome") == false) {frmDiagNome.TnomeNUOVO.focus(); return false;}
        return true;
    }
    function ConvalidaModulo() 
    {
        if (ValidateEmpty(frmDiag.Tcognome, "Cognome") == false) {frmDiag.Tcognome.focus(); return false;}
        if (ValidateEmpty(frmDiag.Tnome, "Nome") == false) {frmDiag.Tnome.focus(); return false;}
        if (ValidateEmpty(frmDiag.TCodiceFiscale, "Codice Fiscale") == false) {frmDiag.TCodiceFiscale.focus(); return false;}
        if (ValidateEmpty(frmDiag.Tluogonascita, "Luogo di Nascita") == false) {frmDiag.Tluogonascita.focus(); return false;}    
        if (ValidateEmpty(frmDiag.Tprovincianascita, "Provincia di Nascita") == false) {frmDiag.Tprovincianascita.focus(); return false;}
        if (IsSoloLettere(frmDiag.Tprovincianascita, "Provincia di Nascita") == false) {frmDiag.Tprovincianascita.focus(); return false;}
        if (ValidateEmpty(frmDiag.Tnumerodoc, "Nr. Documento") == false) {frmDiag.Tnumerodoc.focus(); return false;}
        if (ValidateEmpty(frmDiag.Tluogorilascio, "Luogo di Rilascio") == false) {frmDiag.Tluogorilascio.focus(); return false;}
        if (ValidateEmpty(frmDiag.tVia_residenza, "Indirizzo Residenza") == false) {frmDiag.tVia_residenza.focus(); return false;}
        if (ValidateEmpty(frmDiag.Tcap_Residenza, "CAP Residenza") == false) {frmDiag.Tcap_Residenza.focus(); return false;}
        if (IsNumero(frmDiag.Tcap_Residenza, "CAP Residenza") == false) {frmDiag.Tcap_Residenza.focus(); return false;}
        if (ValidateEmpty(frmDiag.Tlocalita_Residenza, "Località Residenza") == false) {frmDiag.Tlocalita_Residenza.focus(); return false;}
        if (ValidateEmpty(frmDiag.Tcomune_Residenza, "Comune Residenza") == false) {frmDiag.Tcomune_Residenza.focus(); return false;}
        if (ValidateEmpty(frmDiag.Tprovincia_Residenza, "Provincia Residenza") == false) {frmDiag.Tprovincia_Residenza.focus(); return false;}
        if (ValidateEmpty(frmDiag.Ttel_Residenza, "Telefono Residenza") == false) {frmDiag.Ttel_Residenza.focus(); return false;}
	    if (IsNumero(frmDiag.Ttel_Residenza, "Telefono Residenza") == false) {frmDiag.Ttel_Residenza.focus(); return false;}
        return true;
    }
    function keyup(what, dove) 
    {
      var maxKeys = 900
      var str = new String(what.value);
      var len = str.length;
      var showstr = "&nbsp;" + len + " caratteri inseriti su " + maxKeys + " possibili";
      if (len > maxKeys) showstr += '<br>Superato il limite massimo di caratteri.';
      txtshow(showstr,dove);
    }

    function trim(str){
	    return str.replace(/^\s*|\s*$/g,"");
    }
        function IsSoloLettere(field, fieldname) {
        var re = /[^a-zA-Z]+/;
        field.value = field.value.trim();
        if (re.exec(field.value) != null) { alert("Errore: " + fieldname + " e' un campo che puo' contenere solo lettere"); return false; }
        return true;
    }
    function ValidateEmpty(field, fieldname) {
        field.value = field.value.trim();
        if ( field.value.length == 0 ) {alert("Errore: " + fieldname + " e' un campo obbligatorio"); return false;}
        return true;
    }
    function IsNumero(field, fieldname) {
        var re = /[^0-9]+/;
        field.value = field.value.trim();
        if (re.exec(field.value) != null) { alert("Errore: " + fieldname + " e' un campo numerico"); return false; }
        return true;
    }	
    String.prototype.trim = function() 
    {
    at = this.replace(/^\s+/, '');
    return at.replace(/\s+$/, '');
    };
    
    function impostaINDIRIZZOsamo(i1,i2,i3,i4)
    {
        frmDiag.tVia_residenza.value=i1;        
        frmDiag.Tcap_Residenza.value=i2;
        frmDiag.Tcomune_Residenza.value=i3;
        frmDiag.Tprovincia_Residenza.value=i4;
    }
    function OpenPopup() {
        popup("/components/popups/CFestero_popup.asp");
    }
    function popup(url) {
        var width = 600;
        var height = 400;
        var left = (screen.width - width) / 2;
        var top = (screen.height - height) / 2;
        var params = 'width=' + width + ', height=' + height;
        params += ', top=' + top + ', left=' + left;
        params += ', directories=no';
        params += ', location=no';
        params += ', menubar=no';
        params += ', resizable=yes';
        params += ', scrollbars=yes';
        params += ', status=no';
        params += ', toolbar=no';
        newwin = window.open(url, 'windowsCFestero', params);
        if (window.focus) { newwin.focus() }
        return false;
    }
    </script>

    <script type="text/javascript" src="\lib\calendarDateInput.js">
    /***********************************************
    * Jason's Date Input Calendar- By Jason Moon http://calendar.moonscript.com/dateinput.cfm
    * Script featured on and available at http://www.dynamicdrive.com
    * Keep this notice intact for use.
    ***********************************************/
    </script>

</head>

<script src="/lib/lib_script_common.js" defer></script>

<!--#include virtual="/components/selbox.asp"-->
<body>
    <%'---------------------------------------- s: DATI TRASSATO --------------------------------%>
    <%
NSR_DBopen
APPCopen

APPCsend "S","GIVECONTRATTO", coOrg, coTPro, coIdC
APPCrecv "ccliId","ccliNome","cOrg","cIdUra","cisPro"

eUffRespNome = GetNomeUfficio(cOrg,cIdUra,"Descrizione ufficio non disponibile (" & cOrg & " / " & cIdUra & ")")

If getUfficio(Org,IdUra) <> "INC" And (Int(cOrg) <> Int(Org) Or Int(cIdUra) <> Int(IdUra)) Then 
	APPCclose
	%>
    <script>location.href="/nodes/xt_nodeExit.asp?Id_User=<%=Id_User%>&RE__searchResult=<%=12%>"</script>
    <%
	Response.End  	                                  
Else
	%>
    <h2>
        Dati Trassato</h2>
    <h4>
        <%=coOrg%>
        &nbsp;<%=coTPro%>&nbsp;<%=coIdC%>&nbsp;<%=ccliNome%></h4>
    <!--#include virtual="/components/alert.asp"-->
    <br>
    <%
    APPCsend "S","GIVEEFFETTO", eOrg,eTPro,eIdC,eIdV
    APPCrecv "eTipo","eStato","eDataVarStato","eStatoInc","eIdTras",_
         "eDivisa","eImporto","eABI","eCAB","eDataEmiss","eDataScad",_
         "eOrgDest","eIdUraDest",_
         "eDivisaSpese","eImpSpCommiss","eImpSpInsoluto","eImpSpProtesto","eImpSpRichiamo",_
         "eisBruc","eisDecur","eAdto","eIdEE","eIdProgOrig",_
         "eIdAff","eImpSpePresCliente","eTipoTrassato"
         

    if eTipoTrassato = "D" then
    
        if salva = "MODIFICA DATI TRASSATO" then
            
            '# POSTBACK
            'todo impostazione variabili
        
            '### INIZIO - verifica SAMO indirizzo e CF
            APPCclose
            %><!--#include virtual="/lib/lib_APPC_CCL.asp"--><%
            APPCopen_CCL
            bSamoIndirizzo = false
            bSamoCF = false            
            APPCsend_CCL "M","GETINDIRIZZISAMO", tVia_residenza, tCAP_residenza, tComune_residenza, tProvincia_residenza	
            If Not APPCLoop_CCL.atEnd Then
                tabellaINDsamo = "<table width=""570px"">"
                tabellaINDsamo = tabellaINDsamo & "<tr bgcolor=gainsboro><td></td><td>Indirizzo</td><td>CAP</td><td>Comune</td><td>Provincia</td></tr>"
                Do While Not APPCLoop_CCL.atEnd
		            APPCrecv_CCL "samo_Indirizzo", "samo_CAP", "samo_Comune", "samo_Provincia"
		            if iTotRighe_CCL > 1 then
		                tabellaINDsamo = tabellaINDsamo & "<tr><td><input type=""radio"" onclick=""impostaINDIRIZZOsamo('"&samo_Indirizzo&"','"&samo_CAP&"','"&samo_Comune&"','"&samo_Provincia&"')"" /></td>"
		                tabellaINDsamo = tabellaINDsamo & "<td>"&samo_Indirizzo&"</td><td>"&samo_CAP&"</td><td>"&samo_Comune&"</td><td>"&samo_Provincia&"</td></tr>"
		            end if
		        Loop
		        tabellaINDsamo = tabellaINDsamo & "</table>"
		        if iTotRighe_CCL = 1 then bSamoIndirizzo = true else ERRORISAMOINDIRIZZOAMBIGUO = true
		    else
                ERRORISAMOINDIRIZZO = true
		    End if
		    if iTotRighe_CCL = 0 then ERRORISAMOINDIRIZZOINESISTENTE = true
		    
            TdatanascitaSamo = right(Tdatanascita,2) & mid(Tdatanascita,5,2) & left(Tdatanascita,4)
            APPCsend_CCL "S","GETCODICEFISCALESAMO", ucase(TCodiceFiscale), ucase(Tcognome), ucase(Tnome), TdatanascitaSamo, ucase(Tsesso), ucase(Tluogonascita), ucase(Tprovincianascita)
		    APPCrecv_CCL "samo_Descrizione"
            APPCclose_CCL
            if ReturnCode = 0 then bSamoCF = true else ERRORISAMOCF = ErroreCCL
            if bSamoIndirizzo AND bSamoCF then bDoSAMORedirect = true
            APPCopen
            
            if ERRORISAMOINDIRIZZOINESISTENTE or ERRORISAMOINDIRIZZOAMBIGUO or ERRORISAMOCF <> "" then %>
                <div style="border:solid 1px red; width:670px;"> 
                <div style="background-color:red;color:white;">ESITO VERIFICHE SAMO su INDIRIZZO e CODICE FISCALE</div>
                    <div align="left"><ul><%
                if ERRORISAMOINDIRIZZOINESISTENTE then %>
                    <li>l'indirizzo fornito non è esiste / non è stato trovato</li><%
                end if
                if ERRORISAMOINDIRIZZOAMBIGUO then %>
                    <li>l'indirizzo fornito risulta ambiguo; indirizzi possibili forniti da SAMO:<%=tabellaINDsamo%><br />
                    <span>(cliccare sul pallino per impostare i dati oppure copiare e incollare il valore fornito nella tabella;
                    RICORDARSI di aggiungere il numero civico)</span></li><%
                end if 
                if ERRORISAMOCF <> "" then %>
                    <li>il codice fiscale non risulta corretto; SAMO ha restituito l'errore <u><%=ERRORISAMOCF%></u></li><%
                end if %>
                </ul></div>
                </div><%
                
            end if
            '### FINE - verifica SAMO indirizzo e CF
            
        else
            
            '### primo accesso alla pagina
            APPCsend "S","GIVETRAENTE", eIdTras
            APPCrecv "tIdStruttura", "tCognome", "tNome", "tTipologia", "tSesso", "tCodiceFiscale", _
                "tDataNascita", "tLuogoNascita", "tProvinciaNascita", _
                "tTipoDocumento", "Tnumerodoc", "Tdatarilascio", "tLuogoRilascio", "tEnteRilascio", _
                "tVia_residenza", "tCAP_residenza", "tLocalita_residenza", "tComune_residenza", _
                "tProvincia_residenza", "tNazione_residenza", "tTel_residenza", "tAddettoIns"
        
        end if
        
    if len(trim(tCodiceFiscale)) <> 16 then
        'modifica nome e cognome trassato solo per vecchi dati pre QAA/compliance%>
    
    <form name="frmDiagNome" action="UPDnomeTrassato_xt.asp" onsubmit="return ConvalidaModuloSoloNome()">
        <input type="hidden" name="traId" value="<%=eIdTras%>">
        <input type="hidden" name="Id_User" value="<%=Id_User%>">
        <input type="hidden" name="coOrg" value="<%=coOrg%>">
        <input type="hidden" name="coTPro" value="<%=coTPro%>">
        <input type="hidden" name="coIdC" value="<%=coIdC%>">
        <input type="hidden" name="Org" value="<%=Org%>">
        <input type="hidden" name="IdUra" value="<%=IdUra%>">
        <input type="hidden" name="eIdV" value="<%=eIdV%>">
        <input type="hidden" name="eOrg" value="<%=eOrg%>">
        <input type="hidden" name="eIdC" value="<%=eIdC%>">
        <input type="hidden" name="eTPro" value="<%=eTPro%>">
        <table class="riepilogo">
            <tr>
                <td>
                    Cognome:</td>
                <td>
                    <input type="Text" name="TcognomeNUOVO" id="Text1" value="<%=Tcognome%>" maxlength="32"
                        size="20" />
                </td>
                <td>
                    Nome:</td>
                <td>
                    <input type="Text" name="TnomeNUOVO" id="Text2" value="<%=Tnome%>" maxlength="32" size="20" />
                </td>
                <td><input type="submit" name="salvaNome" value="MODIFICA NOME E COGNOME"></td>
            </tr>
       </table>        
    </form>
    <%end if %>
    <form name="frmDiag" onsubmit="return ConvalidaModulo()">
        <input type="hidden" name="traId" value="<%=eIdTras%>">
        <input type="hidden" name="Id_User" value="<%=Id_User%>">

        <input type="hidden" name="coOrg" value="<%=coOrg%>">
        <input type="hidden" name="coTPro" value="<%=coTPro%>">
        <input type="hidden" name="coIdC" value="<%=coIdC%>">
        <input type="hidden" name="Org" value="<%=Org%>">
        <input type="hidden" name="IdUra" value="<%=IdUra%>">
        <input type="hidden" name="eIdV" value="<%=eIdV%>">
        <input type="hidden" name="eOrg" value="<%=eOrg%>">
        <input type="hidden" name="eIdC" value="<%=eIdC%>">
        <input type="hidden" name="eTPro" value="<%=eTPro%>">

        <table class="riepilogo">
            <col class="t">
            <col>
            <col class="t">
            <col>
            <tr>
                <td>
                    Cognome:</td>
                <td>
                    <input type="Text" name="Tcognome" id="Tcognome" value="<%=Tcognome%>" maxlength="32"
                        size="20" />
                </td>
                <td>
                    Nome:</td>
                <td>
                    <input type="Text" name="Tnome" id="Tnome" value="<%=Tnome%>" maxlength="32" size="20" />
                </td>
            </tr>
            <tr>
                <td>
                    Sesso:</td>
                <td>
                    <select name="Tsesso" id="Tsesso">
                        <option value="M" <%if Tsesso = "M" then response.write " selected"%>>Maschio</option>
                        <option value="F" <%if Tsesso = "F" then response.write " selected"%>>Femmina</option>
                    </select>
                </td>
                <td>
                    Codice Fiscale:</td>
                <td>
                    <input type="text" name="TCodiceFiscale" value="<%=TCodiceFiscale%>" id="TCodiceFiscale" maxlength="16"
                        size="20" />
                </td>
            </tr>
            <tr>
                <td>
                    Data di nascita:</td>
                <td>
                    <% if tDataNascita <> "" then %>
                    <script>DateInput('Tdatanascita', true, 'YYYYMMDD','<%=tDataNascita%>')</script>
                    <% else %>
                    <script>DateInput('Tdatanascita', true, 'YYYYMMDD','<%=dataAS400(DateAdd("yyyy",-45,date())) %>')</script>
                    <% end if %>
                </td>
                <td>
                    Luogo di Nascita:</td>
                <td>
                    <input type="text" name="Tluogonascita" value="<%=Tluogonascita%>" id="Tluogonascita"
                        maxlength="30" size="20" />
                </td>
            </tr>
            <tr>
                <td>
                    Provincia di Nascita:</td>
                <td>
                    <input type="text" name="Tprovincianascita" id="Tprovincianascita" value="<%=tProvinciaNascita %>"
                        maxlength="2" size="2" />
                </td>
                <td>
                    Tipo Documento:</td>
                <td>
                    <select id="Ttipo" name="Ttipo">
                        <%	Set rs = NSR_DBc.Execute("select * from TipoDocTrassato")
	                    while not rs.eof %>
                            <option value="<%=ucase(rs("codice"))%>" <%if TtipoDocumento=rs("codice") OR Ttipo=rs("codice") then Response.Write("SELECTED") end if %>>
                                <%=rs("descrizione")%>
                            </option>
                        <%  rs.movenext
	                    wend %>
                    </select>
                </td>
            </tr>
            <tr>
                <td>
                    Numero Documento:</td>
                <td>
                    <input type="text" name="Tnumerodoc" value="<%=Tnumerodoc%>" id="Tnumerodoc" maxlength="15"
                        size="20" />
                </td>
                <td>
                    Data Rilascio:</td>
                <td>
                    <% if Tdatarilascio <> "" then %>
                    <script>DateInput('Tdatarilascio', true, 'YYYYMMDD','<%=Tdatarilascio%>')</script>
                    <% else %>
                    <script>DateInput('Tdatarilascio', true, 'YYYYMMDD')</script>
                    <% end if %>
                </td>
            </tr>
            <tr>
                <td>
                    Ente Rilascio:</td>
                <td>
                    <select id="Tente" name="Tente">
                <%	Set rs = NSR_DBc.Execute("select * from TipoEnteRilascioDoc")
	                while not rs.eof %>
                        <option value="<%=ucase(rs("codice"))%>" <%if Tenterilascio=rs("codice") then Response.Write("SELECTED") end if %>>
                            <%=rs("descrizione")%>
                        </option>
                <%      rs.movenext
	                wend %>
                    </select>
                </td>
                <td>
                    Luogo Rilascio:</td>
                <td>
                    <input type="text" name="Tluogorilascio" value="<%=Tluogorilascio%>" id="Tluogorilascio"
                        maxlength="30" size="20" />
                </td>
            </tr>
            <tr><td colspan="4">Se il trassato è nato all'esterno, <a href="javascript:void(0);" onclick="OpenPopup()">seleziona i dati corretti per il calcolo del codice fiscale</a>
                    <br /> (il popup imposta la nazione scelta e il codice nazione come luogo e provincia di nascita).</td></tr>
            <tr>
                <td colspan="4" style="border-bottom: 1px solid white; color: white; font-weight: bold;">
                    Residenza</td>
            </tr>
            <tr>
                <td>
                    Indirizzo:</td>
                <td>
                    <input type="Text" name="tVia_residenza" value="<%=tVia_residenza%>" id="tVia_residenza"
                        maxlength="32" size="20" />
                </td>
                <td>
                    CAP:</td>
                <td>
                    <input type="Text" name="Tcap_Residenza" value="<%=Tcap_Residenza%>" id="Tcap_Residenza" maxlength="5"
                        size="5" />
                </td>
            </tr>
            <tr>
                <td>
                    Località:</td>
                <td>
                    <input type="Text" name="Tlocalita_Residenza" value="<%=Tlocalita_Residenza%>" id="Tlocalita_Residenza"
                        maxlength="20" size="20" />
                </td>
                <td>
                    Comune:</td>
                <td>
                    <input type="Text" name="Tcomune_Residenza" value="<%=Tcomune_Residenza%>" id="Tcomune_Residenza" maxlength="20"
                        size="20" />
                </td>
            </tr>
            <tr>
                <td>
                    Provincia:</td>
                <td>
                    <input type="Text" name="Tprovincia_Residenza" value="<%=Tprovincia_Residenza%>" id="Tprovincia_Residenza"
                        maxlength="2" size="2" />
                </td>
                <td>
                    Telefono:</td>
                <td>
                    <input type="Text" name="Ttel_Residenza" value="<%=Ttel_Residenza%>" id="Ttel_Residenza"
                        maxlength="14" size="14" />
                </td>
            </tr>
            <tr>
                <td>
                    Nazione:</td>
                <td colspan="3">
                    <select id="tNazione_residenza" name="tNazione_residenza">
                        <%  Set xmlDoc = CreateObject("Msxml2.DOMDocument" )
                        xmlDoc.Async = "False"
                        xmlDoc.Load(server.MapPath("/lib/ISO3166aplha3.xml"))
                        Set colNodes = xmlDoc.selectNodes("/ROOT/Country")
                        For Each objNode in colNodes
	                        if objNode.getAttribute("Alpha3") = "ITA" or objNode.getAttribute("Alpha3") = tNazione_residenza then
	                            response.write "<option value='" & objNode.getAttribute("Alpha3") & "' selected>" & objNode.getAttribute("Name") & "</option>"
	                        else
    	                        response.write "<option value='" & objNode.getAttribute("Alpha3") & "'>" & objNode.getAttribute("Name") & "</option>"
    	                    end if
                        Next %>
                    </select>
                </td>
            </tr>
        </table>
        <%'---------------------------------------- e: DATI TRASSATO --------------------------------%>
        <br>
        <table>
            <tr align="center">
                <td>
                    <input type="submit" name="salva" value="MODIFICA DATI TRASSATO">
                    <!--http://saresvil.fiditalia.it:6693/nodes/xt_nodeEnter.asp?ID__=152&TO__=UPD_TRASSATO&SF__coOrg=001&SF__coTPro=015&SF__coIdC=0010153000009100&SF__Org=101&SF__IdUra=178&SF__eIdV=500&SF__eOrg=001&SF__eIdC=0010153000009100&SF__eTPro=015-->
                </td>
            </tr>
        </table>
    </form>
<%  else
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
            <td colspan="4" align="center">
                Il trassato dell'effetto è <b>
                    <%=ucase(decodificaNSR(eTipoTrassato,"TipoTraente")) %>
                </b>del contratto.<br />
                <b>NESSUNA</b> modifica è possibile.</td>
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
    <%  '---------------------------------------- e1: DATI TRASSATO NOTO --------------------------------
    end if
APPCclose
NSR_DBclose
    %>
    <!--#include virtual="/components/toolbox.asp"-->
</body>
</html>
<%
end if
if bDoSAMORedirect then
%>  <script>
    document.forms['frmDiag'].action="UPDTrassato_xt.asp";
    document.forms['frmDiag'].submit();
    </script> <%
end if
%>
