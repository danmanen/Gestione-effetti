<%
'§:  id:240 § cat:CODE § help:1 § ver:1.2
'*********************************************************************
'*********************************************************************
'   WantTabs | Id_User | Org | TipoProdotto | IdC |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_DB_NSR.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<!--#include virtual="/components/alert.asp"-->

<html>
<head>
    <link rel="stylesheet" type="text/css" href="/effetti_style.css">
    <script type="text/javascript" src="\lib\calendarDateInput.js">
    /***********************************************
    * Jason's Date Input Calendar- By Jason Moon http://calendar.moonscript.com/dateinput.cfm
    * Script featured on and available at http://www.dynamicdrive.com
    * Keep this notice intact for use.
    ***********************************************/
    </script>
</head>
<%
ImportGetPostVars
bDoSAMORedirect = false 
ERRORISAMOINDIRIZZO = false
ERRORISAMOCF = ""
If numTabs = "" Then numTabs = 4
%>
<style>
	.pxt { margin-top:2px; }
</style>
<script src="/lib/lib_script_common.js"></script>
<script src="/lib/lib_date.js"></script>
<script>
	initd = false;
	function init() { 
		selTab = -1; totTabs = <%=numTabs%>; initd = true; gRefTab = 0; 
		w = {w:null, abi:null, cab:null, banca:null, callback:null }; 
		<% if Inserisci = "INSERISCI" then  %>
		calcTot();
		<% end if %>
	}

	function blockEmpty(tab,block,ignore) { 
		if (ndef(ignore)) ignore=[];
		block = a(block+"_"+tab).all.tags("input"); 
		for (var i=0;i<block.length;i++) if (block[i].className == "in" && !ignore.have(block[i].id) && !block[i].isEmpty()) return false;
		return true;
	}  
	function blockValid(tab,block) {
		block = a(block+"_"+tab).all.tags("input"); 
		for (var i=0;i<block.length;i++) if (block[i].className == "in" && !block[i].checkVal()) return false;
		return true;
	}
	function canSwitch(from,to) { 
        if (blockEmpty(from,"gBA") && blockEmpty(from,"gRA",["dFrom"+from])) return true;
		if (!blockValid(from,"gBA") || !blockValid(from,"gRA")) return false;
		if (a('dFrom'+from).isEmpty()) { alert("Data Inizio è un campo obbligatorio."); a("dFrom"+from).focus(); return false; }
		if (a('dFrom'+from).value.readFlat().toJDate() <= new Date()) { alert("Data Inizio non può essere la data attuale oppure una data passata."); a("dFrom"+from).focus(); return false; }
		if (!checkBound("NCamb"+from,36)) { alert("Sono ammesse da 1 a 24 rate."); a("NCamb"+from).focus(); return false; }
		if (!checkBound("Freq"+from,12)) { alert("La frequenza ammessa è fra gli 1 e i 12 mesi."); a("Freq"+from).focus(); return false; }
		if (a("Rata"+from).value.toFl() <= 0) { alert("L'importo della rata deve essere maggiore di zero."); a("Rata"+from).focus(); return false; }
		return true;
	}

	function switchTab(tab) { 
		if (selTab==-1 || (tab!=selTab && canSwitch(selTab,tab))) {
			for (i=0;i<totTabs;i++) {
				sDisp(a("pan_"+i),false);
				a("tab_"+i).className = "";
			}
			
			sDisp(a("pan_"+tab),true);
			a("tab_"+tab).className = "sel";		
			selTab = tab;
		}    

		calcFrom(tab);
	} 

	function clearTab(tab) {
		tab = a("pan_"+tab).all.tags("input"); 
		for (var i=0;i<tab.length;i++) if (tab[i].className == "in") tab[i].value="";
	}   

	function copyBlock(tab,block,copy) {
		var oblock = a(block+"_"+tab).all.tags("input"); 
		for (var i=0;i<oblock.length;i++) 
			if (oblock[i].className == "in") oblock[i].value = (copy) ? a(oblock[i].name.replace(tab,0)).value : "";
		if (block=="gBA") a("BANK"+tab).innerText = a("BANK0").innerText;
	}   
	
	function checkBound(fld,b) { return (!a(fld).isEmpty() && a(fld).value > 0 && a(fld).value <= b) }
	function setTo(tab,val) { a("To"+tab).innerHTML = a("dTo"+tab).value = val; }
	function calcTo(tab,no_mode) {
		var o = {nomsg:true};
		if (!a('Freq'+tab).checkVal(o) || !a('NCamb'+tab).checkVal(o) || a('dFrom'+tab).isEmpty() || !a('dFrom'+tab).checkVal(o)) return setTo(tab,"");
		if (!checkBound("Freq"+tab,12) || !checkBound("NCamb"+tab,36) ) return setTo(tab,"");
		if (arguments.length==1) changeModes(tab);
		
		var d = a("dFrom"+tab).value.readFlat();
		d = d.addMonths((a("NCamb"+tab).value * a("Freq"+tab).value) - a("Freq"+tab).value, 
										radioSel(a('dt_mode_'+tab)).value);
		setTo(tab,d.disp("[G]/[M]/[AA]"));
	}			

	function calcFrom(tab) {
		if (tab==0 || !blockEmpty(tab,"gRA",["dFrom"+tab])) return;
		if (a('dTo'+(tab-1)).value == "") return;
		a('dFrom'+tab).value = a('dTo'+(tab-1)).value.readFlat().addMonths(1).disp("[G]/[M]/[AA]");
	}			

	function calcTot() { 
		var tr = 0;
		for (var i=0;i<totTabs;i++) 
			if (a('Rata'+i).checkVal({nomsg:true}) && a('NCamb'+i).checkVal({nomsg:true})) 
				tr += a('Rata'+i).value.toFl() * parseInt(a('NCamb'+i).value,10);
		a('Tot').innerHTML = tr.view(a('divbox'));
		a('hTot').value = tr;
	}

	function n_toD(to_d) {return (to_d=="EUR") ? Math.round(this/1937.26) : Math.round(this*19.3726)*100; }
  Number.prototype.toD = n_toD;

	function cur_View(div) {
		var n = String(this).substr(0,String(this).length-2); 
		var o = "";
		for (i=0;i<=n.length;i++)
			o = n.charAt(n.length-i) + ((i%3==1 && i!=1)?"'":"") + o;
		return (div=="LIT") ? o : ((o=="")?"0":o)+","+pad(String(this).substr(String(this).length-2),2);
	}
	Number.prototype.view = cur_View;
	Number.prototype.edit = new Function("div","return (div=='EUR') ? String(this/100).replace('.',',') : Math.round(this/100)");

	function str_toFl() { 
		var n = this.replace(/,/,".").split(/\./);     
		return (n==null||n.length<2) ? parseInt(n[0]+"00",10) : parseInt(n[0]+n[1]+((n[1].length<2)?"0":""),10);
	};
	String.prototype.toFl = str_toFl;

  Array.prototype.have = new Function("v","for (var i=0;i<this.length;i++) if (this[i]==v) return true; return false;");

	function changeDiv() {
		var d = a('divBox').value;
		if (a("Importo").isValid)
			a("Importo").value = a("Importo").value.toFl().toD(d).edit(d); 
		for (var i=0;i<totTabs;i++) 
			if (!a('Rata'+i).isEmpty() && a('Rata'+i).isValid)
				a("Rata"+i).value = a("Rata"+i).value.toFl().toD(d).edit(d);  ;
		calcTot();
	}

	function changeModes(tab) { 
		var i,sop;
		eval(a('dFrom'+tab).value.readFlat().disp("sop = availmodes([G],[M])"));
		var ops = ["D","E","T"];
		var cursel = radioSel(a('dt_mode_'+tab));
		
		for (i=0;i<ops.length;i++) a('dm_'+ops[i]+"_"+tab).disabled = true;
		for (i=0;i<sop.length;i++) a('dm_'+sop[i]+"_"+tab).disabled = false; 
		if (sop.length>0) if (cursel.disabled) a('dm_'+sop[0]+"_"+tab).checked=true;
	}
	
	function checkFinal(curTab) {
		if (!canSwitch(curTab,curTab)) return false;
		if (!checkBound("NCamb"+curTab,24)) { alert("Sono ammesse da 1 a 24 rate."); a("NCamb"+curTab).focus(); return false; }
		if (!checkBound("Freq"+curTab,12)) { alert("La frequenza ammessa è fra gli 1 e i 12 mesi."); a("Freq"+curTab).focus(); return false; }
		if (a('Importo').value.toFl() != parseInt(a('hTot').value,10)) { alert("Il totale della cambializzazione deve corrispondere al totale delle rate inserite."); return false;	}
       	if (!checkTrassato()) return false;	
	}
	function checkTrassato() {
	    
	    if (Main.cbTrassato.item(1).checked)
	    {
            if (ValidateEmpty(Main.Tcognome, "Cognome") == false) {Main.Tcognome.focus(); return false;}
            if (ValidateEmpty(Main.Tnome, "Nome") == false) {Main.Tnome.focus(); return false;}
            if (ValidateEmpty(Main.TCodiceFiscale, "Codice Fiscale") == false) {Main.TCodiceFiscale.focus(); return false;}
            if (ValidateEmpty(Main.Tluogonascita, "Luogo di Nascita") == false) {Main.Tluogonascita.focus(); return false;}    
            if (ValidateEmpty(Main.Tprovincianascita, "Provincia di Nascita") == false) {Main.Tprovincianascita.focus(); return false;}
            if (IsSoloLettere(Main.Tprovincianascita, "Provincia di Nascita") == false) {Main.Tprovincianascita.focus(); return false;}
            if (ValidateEmpty(Main.Tnumerodoc, "Nr. Documento") == false) {Main.Tnumerodoc.focus(); return false;}
            if (ValidateEmpty(Main.Tluogorilascio, "Luogo di Rilascio") == false) {Main.Tluogorilascio.focus(); return false;}
            if (ValidateEmpty(Main.tVia_residenza, "Indirizzo Residenza") == false) {Main.tVia_residenza.focus(); return false;}
            if (ValidateEmpty(Main.Tcap_Residenza, "CAP Residenza") == false) {Main.Tcap_Residenza.focus(); return false;}
            if (IsNumero(Main.Tcap_Residenza, "CAP Residenza") == false) {Main.Tcap_Residenza.focus(); return false;}
            if (ValidateEmpty(Main.Tlocalita_Residenza, "Località Residenza") == false) {Main.Tlocalita_Residenza.focus(); return false;}
            if (ValidateEmpty(Main.Tcomune_Residenza, "Comune Residenza") == false) {Main.Tcomune_Residenza.focus(); return false;}
            if (ValidateEmpty(Main.Tprovincia_Residenza, "Provincia Residenza") == false) {Main.Tprovincia_Residenza.focus(); return false;}
            if (ValidateEmpty(Main.Ttel_Residenza, "Telefono Residenza") == false) {Main.Ttel_Residenza.focus(); return false;}
	        if (IsNumero(Main.Ttel_Residenza, "Telefono Residenza") == false) {Main.Ttel_Residenza.focus(); return false;}
        }
        return true;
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
        Main.tVia_residenza.value=i1;        
        Main.Tcap_Residenza.value=i2;
        Main.Tcomune_Residenza.value=i3;
        Main.Tprovincia_Residenza.value=i4;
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
<script language="JScript">
function popAbiCab(pars) { 
	w.w = window.open("/nodes/AbiCab/AbiCab/searchbox.asp?<%=PackIdInfo%>");
	w.abi = a(pars.abi); w.cab = a(pars.cab); w.banca = a(pars.banca);
	w.callback = pars.callback;
} 

function refbanca() { var tab=gRefTab; a("BANK"+tab).innerText = a("tmpNomeBanca"+tab).value + " (" + a("ABI"+tab).value + " / " + a("CAB"+tab).value + ")"; }
</script>
<body onload="init(); switchTab(0);">
<h2>Inserimento Cambializzazione</h2>
<h4><%=cOrg%>, <%=cTPro%>, <%=cIdC%></h4>
<%
If exCo = 1 Then
	InsertAlert "Su questo contratto sono gi&agrave; state inserite delle cambializzazioni.","I"
	InsertAlert "ATTENZIONE, questa pagina consente l'inserimento dei trassati SENZA effettuare i controlli sullo stradario SAMO (i controlli sul codice fiscale vengono invece comunque eseguiti)","E"
End If

APPCopen
'cliente
APPCsend "S","GIVECLIENTECONTRATTO",cOrg,cTPro,cIdC
APPCrecv "tIdCliente", "tNomeCliente"
trassatoCLI = "<option value='A|" & tIdCliente & "'>CLIENTE (" & tNomeCliente & ")</option>"
'garanti
APPCsend "M","GIVEDATIGARANTE",cOrg,cTPro,cIdC
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd
		APPCrecv "gNomeGar","gViaResGar","gCapResGar",_
            "gComuneResGar","gProvResGar","gTelGar","gCodFiscGar",_
		    "gDataNascitaGar","gLuogoNascitaGar","gIdGarante"
		if (IdTrassato) = ("B|" & gIdGarante) then selezionato = " selected" else selezionato = ""
		trassatoGAR = trassatoGAR & "<option value='B|" & gIdGarante & "'" & selezionato & ">GAR: " & gNomeGar & " - " & gCodFiscGar & "</option>"
    Loop
End If
'coobbligati
APPCsend "M","GIVEDATICOOBBLIGATI",cOrg,cTPro,cIdC
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd
		APPCrecv "cNomeCoo","cViaResCoo","cCapResCoo",_
           "cComuneResCoo","cProvResCoo","cTelCoo","cCodFiscCoo",_
           "cDataNascitaCoo","cLuogoNascitaCoo","cIdCoobbligato"
		if cNomeCoo <> "" then
		    if (IdTrassato) = ("C|" & cIdCoobbligato) then selezionato = " selected" else selezionato = ""
	        trassatoCOO = trassatoCOO & "<option value='C|" & cIdCoobbligato & "'" & selezionato & ">COO: " & cNomeCoo & " - " & cCodFiscCoo & "</option>"
        end if
    Loop
End If
APPCclose
NSR_DBopen

if Inserisci = "INSERISCI" then '(il bottone si chiama Insersci... pensa te..)
    if cbTrassato <> "NOTO" then           
        '# POSTBACK
        '### INIZIO - verifica SAMO indirizzo e CF su trassati NON noti
        %><!--#include virtual="/lib/lib_APPC_CCL.asp"--><%
        APPCopen_CCL
        bSamoIndirizzo = false
        bSamoCF = false 
'        APPCsend_CCL "M","GETINDIRIZZISAMO", tVia_residenza, tCAP_residenza, tComune_residenza, tProvincia_residenza	
'        If Not APPCLoop_CCL.atEnd Then
'            tabellaINDsamo = "<table width=""570px"">"
'            tabellaINDsamo = tabellaINDsamo & "<tr bgcolor=gainsboro><td></td><td>Indirizzo</td><td>CAP</td><td>Comune</td><td>Provincia</td></tr>"
'            Do While Not APPCLoop_CCL.atEnd
'                APPCrecv_CCL "samo_Indirizzo", "samo_CAP", "samo_Comune", "samo_Provincia"
'                if iTotRighe_CCL > 1 then
'                    tabellaINDsamo = tabellaINDsamo & "<tr><td><input type=""radio"" onclick=""impostaINDIRIZZOsamo('"&samo_Indirizzo&"','"&samo_CAP&"','"&samo_Comune&"','"&samo_Provincia&"')"" /></td>"
'                    tabellaINDsamo = tabellaINDsamo & "<td>"&samo_Indirizzo&"</td><td>"&samo_CAP&"</td><td>"&samo_Comune&"</td><td>"&samo_Provincia&"</td></tr>"
'                end if
'            Loop
'            tabellaINDsamo = tabellaINDsamo & "</table>"
'            if iTotRighe_CCL = 1 then bSamoIndirizzo = true else ERRORISAMOINDIRIZZO = true
'        else
'            ERRORISAMOINDIRIZZO = true
'        End if

        '### sblocco SAMO manuale
        ERRORISAMOINDIRIZZO = false
        bSamoIndirizzo = true
        
        TdatanascitaSamo = right(Tdatanascita,2) & mid(Tdatanascita,5,2) & left(Tdatanascita,4)
        APPCsend_CCL "S","GETCODICEFISCALESAMO", ucase(TCodiceFiscale), ucase(Tcognome), ucase(Tnome), TdatanascitaSamo, ucase(Tsesso), ucase(Tluogonascita), ucase(Tprovincianascita)
        APPCrecv_CCL "samo_Descrizione"
        APPCclose_CCL
        if ReturnCode = 0 then bSamoCF = true else ERRORISAMOCF = ErroreCCL
        if bSamoIndirizzo AND bSamoCF then bDoSAMORedirect = true
        
        if ERRORISAMOINDIRIZZO or ERRORISAMOCF <> "" then %>
            <div style="border:solid 1px red; width:670px;"> 
            <div style="background-color:red;color:white;">ESITO VERIFICHE SAMO su INDIRIZZO e CODICE FISCALE</div>
                <div align="left"><ul><%
            if ERRORISAMOINDIRIZZO then %>
                <li>l'indirizzo fornito non è corretto oppure risulta ambiguo<br /><br /></li><%
            end if
            if iTotRighe_CCL > 1 then %>
                <li>possibili indirizzi forniti da SAMO in base ai parametri inseriti:
                <%=tabellaINDsamo%>
                <span>1. cliccare sul pallino per impostare i dati oppure copiare e incollare il valore fornito nella tabella
                <br />2. AGGIUNGERE IL NUMERO CIVICO</span>
                <br /><br /></li> <%
            end if 
            if ERRORISAMOCF <> "" then %>
                <li>il codice fiscale non risulta corretto; SAMO ha restituito l'errore <u><%=ERRORISAMOCF%></u></li><%
            end if %>
            </ul></div>
            </div><%
            
        end if
        '### FINE - verifica SAMO indirizzo e CF
    else
        bDoSAMORedirect = true
    end if
end if
%>
<form name="Main" method="POST" onsubmit="return checkFinal(selTab)" autocomplete="off">

<table class="riepilogo">
	<col class="t"><col><col class="t"><col>
	<tr><th colspan="4">Dati Cambializzazione</th></tr>
	<tr>
		<td nowrap>Data Cambializzazione</td>
		<td nowrap> 
		    <% if data = "" then data = ConvertiData(Date()) %>
			<input type="text" class="in" req="1" val="dat" name="Data" maxlength="10" size="10" value="<%=data%>" label="Data Cambializzazione">
		</td>
		<td nowrap>Importo Cambializzazione</td>
		<td nowrap> 
			<input type="text" class="in" req="1" val="cur" divi="divBox" name="Importo" value="<%=importo %>" maxlength="12" size="12" label="Importo Cambializzazione" value="0">
			<select name="Divisa" onchange="changeDiv()" onfocus="if (initd) a('Importo').checkVal({nomsg:true})" id="divBox">
				<option value="EUR" SELECTED>EUR</option>
				<!--<option value="LIT">LIT</option>-->
			</select>
		</td>
	</tr>       
	<tr> 
		<td nowrap>Importo Totale Rate</td>
		<td colspan="3">
			<b><div id="Tot">0</div></b>
			<% if hTot = "" then hTot = 0 %>
			<input type="hidden" name="hTot" id="hTot" value="<%=hTot %>">
		</td>
	</tr>
</table>

<table>
	<tr>
		<td>
			<table class="tabstrip">
				<tr>
					<%For x = 0 To numTabs -1%>
					<td id="tab_<%=x%>" onclick="switchTab(<%=x%>)">Gruppo <%=x+1%></td>
					<%Next%>
				</tr>
			</table>
			<%
			For x = 0 To numTabs - 1
			%>
			<div id="pan_<%=x%>" style="display:none">
				<table class="riepilogo pxt" id="gBA_<%=x%>" width="100%">
					<col class="t"><col><col class="t"><col><col class="t"><col>
					<tr><th colspan="6">Banca di appoggio</th></tr>
					<tr> 
						<td nowrap>ABI</td>
						<td><input type="text" maxlength="5" class="in" val="num" group="BA" name="ABI<%=x%>" value="<%=eval("ABI"&x)%>" size="5" label="ABI" req="1" tabindex="7"></td>
						<td nowrap>CAB</td>
						<td><input type="text" maxlength="5" class="in" val="num" group="BA" name="CAB<%=x%>" value="<%=eval("CAB"&x)%>" size="5" label="CAB" req="1" tabindex="8"></td>
						<td colspan="2" class="aC"><input type="button" style="width:120px" value="Ricerca ABI/CAB" onclick='gRefTab=<%=x%>; popAbiCab({abi:"ABI<%=x%>",cab:"CAB<%=x%>",banca:"tmpNomeBanca<%=x%>",callback:refbanca})' tabindex="9"></td>
					</tr>
					<tr>
						<td nowrap>Banca</td>
						<td colspan="5" valign="top"<% If x = 0 Then Response.Write(" rowspan='2'")%>><span id="BANK<%=x%>"></span></td>
					</tr>
					<tr>
					<% If x <> 0 Then %>                               
						<td colspan="6" class="aR">                          
								<input type="button" tabIndex="-1" onclick='copyBlock(<%=x%>,"gBA",true)' value="Copia"> o                       
								&nbsp;<input type="button" tabIndex="-1" onclick='copyBlock(<%=x%>,"gBA",false)' value="Svuota"> dati banca.</td>                                            
						</td>                                            
					<% Else %>
						<td>&nbsp;</td>			
					<% End If %>                                       
					</tr>
				</table>                                             
				<table class="riepilogo pxt" id="gRA_<%=x%>" width="100%">
					<col class="t"><col><col class="t"><col><col class="t"><col>
					<tr><th colspan="6">Rate</th></tr>
					<tr>                                               
						<td nowrap>N° Cambiali </td>                     
						<td><input type="text" class="in" val="num" req="1" name="NCamb<%=x%>" size="12" label="N° Cambiali"
							         onblur='calcTo(<%=x%>,true); calcTot();' value="<%=eval("NCamb"&x)%>" tabindex="11"></td>
						<td>Data Inizio</td>                                     
						<td><input type="text" class="in" val="dat" name="dFrom<%=x%>" id="dFrom<%=x%>" value="<%=eval("dFrom"&x)%>" size="10" maxlength="10" label="Dal" tabindex="14" 
							         onblur='calcTo(<%=x%>)'></td> 
						<td>di tipo</td>
						<td rowspan="3" style="border-left:1px solid #B1C1CF" nowrap>
							<input type="radio" name="dt_mode_<%=x%>" <% if eval("dt_mode_"&x) = "D" then response.write " checked" %> id="dm_D_<%=x%>" value="D" CHECKED onclick="calcTo(<%=x%>,true)"> Data fissa<br>
							<input type="radio" name="dt_mode_<%=x%>" <% if eval("dt_mode_"&x) = "E" then response.write " checked" %> id="dm_E_<%=x%>" value="E" onclick="calcTo(<%=x%>,true)"> Fine mese<br>
							<input type="radio" name="dt_mode_<%=x%>" <% if eval("dt_mode_"&x) = "T" then response.write " checked" %> id="dm_T_<%=x%>" value="T" onclick="calcTo(<%=x%>,true)"> 30 del mese<br>
						</td>
					</tr>                                              
					<tr>                                               
                        <td nowrap>Frequenza</td>
						<td width="40%"><input type="text" class="in" val="num" req="1" name="Freq<%=x%>" size="12" label="Frequenza" 
							         onblur='calcTo(<%=x%>,true); calcTot();' tabindex="12" value="<%=eval("Freq"&x)%>"></td>
						<td>Data Fine</td>
						<td width="60%" colspan="2"><b><span value="" id="To<%=x%>"></span></b><input type="hidden" name="dTo<%=x%>" value="<%=eval("dTo"&x)%>"></td>
					</tr>
					<tr>
						<td nowrap>Importo Rata </td>
						<td><input type="text" class="in" val="cur" req="1" divi="divBox" name="Rata<%=x%>" value="<%=eval("Rata"&x)%>" size="12" label="Importo Singola Rata" onblur="calcTot()" tabindex="13" blurChk="0"></td>
						<td colspan="3"><input type="button" value="Svuota" onclick='clearTab(<%=x%>)' tabindex="-1"> tutto il gruppo <%=x+1%>.</td>
					</tr>
				</table>
				
				<input type="hidden" name="TotRata<%=x%>" value="<%=eval("TotRata"&x)%>">
				<input type="hidden" name="tmpNomeBanca<%=x%>" value="<%=eval("tmpNomeBanca"&x)%>">
			</div>
			<%
				Next
			%>
			<div>
			    <table class="riepilogo pxt" id="Trassato">
				    <col class="t"><col><col class="t"><col>
					<tr><th colspan="4">Firmatario</th></tr>
					<tr>
					    <td colspan="4">
                            <input name="cbTrassato" type="radio" value="NOTO" <% if cbTrassato = "" or cbTrassato = "NOTO" then response.write "checked" %> />
                            TRASSATO NOTO (cliente/garante/coobbligato)</td>
					</tr>
					<tr>
					    <td colspan="4">
			                <select name="IdTrassato">
                                <%=trassatoCLI%>
                                <%=trassatoCOO%>
                                <%=trassatoGAR%>
		                    </select>
					    </td>
					</tr>
					<tr>
					    <td colspan="4"><hr size="1" />
					    <input name="cbTrassato" type="radio" value="NUOVO" <% if cbTrassato = "NUOVO" then response.write "checked" %>  />
					    NUOVO TRASSATO</td>
					</tr>
					<tr>
                        <td>Cognome:</td>
                        <td>
                            <input type="Text" name="Tcognome" id="Tcognome" value="<%=Tcognome%>" maxlength="32" size="20" />
                        </td>
                        <td>Nome:</td>
                        <td>
                            <input type="Text" name="Tnome" id="Tnome" value="<%=Tnome%>" maxlength="32" size="20" />
                        </td>
                    </tr>
                    <tr>
                        <td>Sesso:</td>
                        <td>
                            <select name="Tsesso" id="Tsesso">
                                <option value="M" <%if Tsesso = "M" then response.write " selected"%>>Maschio</option>
                                <option value="F" <%if Tsesso = "F" then response.write " selected"%>>Femmina</option>          
                            </select>
                        </td>
                        <td>Codice Fiscale:</td>
                        <td>
                            <input type="text" name="TCodiceFiscale" id="TCodiceFiscale" value="<%=TCodiceFiscale%>" maxlength="16" size="20" />
                        </td>
                    </tr>
                    <tr>
                        <td>Data di nascita:</td>
                        <td>
                            <% if tDataNascita <> "" then %>
                            <script>DateInput('Tdatanascita', true, 'YYYYMMDD','<%=tDataNascita%>')</script>
                            <% else %>
                            <script>DateInput('Tdatanascita', true, 'YYYYMMDD','<%=dataAS400(DateAdd("yyyy",-45,date())) %>')</script>
                            <% end if %>
                        </td>
                        <td>Luogo di Nascita:</td>
                        <td>
                            <input type="text" value="<%=Tluogonascita%>" name="Tluogonascita" id="Tluogonascita" maxlength="30" size="20" />
                        </td>
                    </tr>
                    <tr>
                        <td>Provincia di Nascita:</td>
                        <td>
                            <input type="text" name="Tprovincianascita" id="Tprovincianascita" maxlength="2" size="2" value="<%=tProvinciaNascita %>" />
                        </td>
                        <td>Tipo Documento:</td>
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
                        <td>Numero Documento:</td>
                        <td>
                            <input type="text" name="Tnumerodoc" id="Tnumerodoc" value="<%=Tnumerodoc%>" maxlength="15" size="20" />
                        </td>
                        <td>Data Rilascio:</td>
                        <td>
                            <% if tDataDocumento <> "" then %>
                            <script>DateInput('Tdatarilascio', true, 'YYYYMMDD','<%=tDataDocumento%>')</script>
                            <% else %>
                            <script>DateInput('Tdatarilascio', true, 'YYYYMMDD')</script>
                            <% end if %>
                        </td>           
                    </tr>
                    <tr>
                        <td>Ente Rilascio:</td>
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
                        <td>Luogo Rilascio:</td>
                        <td>
                            <input type="text" name="Tluogorilascio" id="Tluogorilascio" value="<%=Tluogorilascio%>" maxlength="30" size="20" />
                        </td>
                    </tr>
                    <tr><td colspan="4">Se il trassato è nato all'esterno, <a href="javascript:void(0);" onclick="OpenPopup()">seleziona i dati corretti per il calcolo del codice fiscale</a>
                    <br /> (il popup imposta la nazione scelta e il codice nazione come luogo e provincia di nascita).</td></tr>
                    <tr><td colspan="4" style="border-bottom:1px solid white;color:white;">Residenza</td></tr>
                    <tr>
                        <td>Indirizzo:</td>
                        <td>
                            <input type="Text" name="tVia_residenza" value="<%=tVia_residenza%>" id="tVia_residenza"
                                maxlength="32" size="20" />
                        </td>
                        <td>CAP:</td>
                        <td>
                            <input type="Text" name="Tcap_Residenza" value="<%=Tcap_Residenza%>" id="Tcap_Residenza" maxlength="5"
                                size="5" />
                        </td>    
                    </tr>
                    <tr>
                        <td>Località:</td>
                        <td>
                            <input type="Text" name="Tlocalita_Residenza" value="<%=Tlocalita_Residenza%>" id="Tlocalita_Residenza"
                                maxlength="20" size="20" />
                        </td>
                        <td>Comune:</td>
                        <td>
                            <input type="Text" name="Tcomune_Residenza" value="<%=Tcomune_Residenza%>" id="Tcomune_Residenza" maxlength="20"
                                size="20" />
                        </td>    
                    </tr>
                    <tr>
                        <td>Provincia:</td>
                        <td>
                            <input type="Text" name="Tprovincia_Residenza" value="<%=Tprovincia_Residenza%>" id="Tprovincia_Residenza"
                                maxlength="2" size="2" />
                        </td>
                        <td>Telefono:</td>
                        <td>
                            <input type="Text" name="Ttel_Residenza" value="<%=Ttel_Residenza%>" id="Ttel_Residenza"
                                maxlength="14" size="14" />
                        </td>    
                    </tr>
                    <tr>
                        <td>Nazione:</td>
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
			</div>
			
	        <br>
			<input type="hidden" name="Id_User" value="<%=Id_User%>">
			<input type="hidden" name="Org" value="<%=Org%>">
			<input type="hidden" name="IdUra" value="<%=IdUra%>">

			<input type="hidden" name="cOrg" value="<%=cOrg%>">
			<input type="hidden" name="cTPro" value="<%=cTPro%>">
			<input type="hidden" name="cIdC" value="<%=cIdC%>">
			<input type="hidden" name="countVals" value="<%=numTabs%>">
		</td>
	</tr>
</table>
<div class="aC">
	<table class="riepilogo" width="50%">
		<tr class="buttonbox aC">
			<td><input type="Submit" name="Inserisci" value="INSERISCI" tabindex="15"> questa cambializzazione</td>
	  </tr>
	</table>
</div>    

</form>

<%
NSR_DBclose
ReturnUrl = "CAMBcontr.asp?" & PackIdInfo & "&cOrg=" & cOrg & "&cTPro=" & cTPro & "&cIdC=" & cIdC & "&cTipo=B" %>
<!--#include virtual="/components/toolbox.asp"-->
</body>
</html>
<%
if bDoSAMORedirect then
%>  
<script>
    document.forms[0].action="CAMBins_xt.asp";
    document.forms[0].submit();
</script> 
<%
end if
%>