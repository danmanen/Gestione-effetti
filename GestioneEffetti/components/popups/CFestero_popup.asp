<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<!--#include virtual="/lib/lib_APPC_HUB.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<html>
<head>
    <link rel="stylesheet" type="text/css" href="/effetti_style.css">
    <script src="/lib/lib_script_common.js"></script>
    <script>
	function SubmitPage() {
    	len = document.forms[0].sel.length;
    	chosen = "";
        for (i = 0; i <len; i++) 
        {
            if (document.forms[0].sel[i].checked) chosen = document.forms[0].sel[i].value;
        }
        if (chosen == "") {
            if (!document.forms[0].sel.checked) {
                alert("ERRORE: selezionare una nazione!");
                return false;
            } else {
                chosen = document.forms[0].sel.value;
            }
        }
	    chosen = chosen.split("|");
	    nazione = chosen[0];
	    codice = chosen[1];
        window.opener.document.getElementById('Tluogonascita').value = nazione;
        window.opener.document.getElementById('Tprovincianascita').value = codice;
        this.close();
    }
    </script>

</head>
<body onload="window.focus()">
<form method="post">
    <h2>NAZIONE DI NASCITA per codice fiscale</h2>
<% 
ImportGetPostVars 
%>	
    <table width="570px">
    <tr>
        <td>Stringa di ricerca della nazione:</td>        
        <td><input id="nazione" name="nazione" value="<%=nazione %>" type="text" /></td>
        <td><input id="CERCA" name="CERCA" type="submit" value="CERCA" /></td>
    </tr>
    </table>
<% 
if CERCA = "CERCA" then 
    '# POSTBACK
    APPCopen_HUB 
    bSamoIndirizzo = false
    bSamoCF = false 
    strRicerca = ucase("%" & nazione & "%")
    APPCsend_HUB "M","GIVENAZIONEESTERA", strRicerca
    If Not APPCLoop_HUB.atEnd Then %>
        <table width="570px">
        <tr bgcolor=gainsboro>
            <td></td>
            <td>Nazione</td>
            <td>Codice Provincia</td>
        </tr><%
        Do While Not APPCLoop_HUB.atEnd
            APPCrecv_HUB "CAP", "Descrizione", "CF", "Provincia" %>
        <tr>
            <td>
                <input type="radio" name="sel" value="<%=trim(Descrizione) & "|" & trim(Provincia) %>" />
            </td>
            <td><%=trim(Descrizione)%></td>
            <td><%=trim(Provincia)%></td>
        </tr><%
        Loop %>
        <tr><td colspan="3" align="center" style="border:1px solid black"><input type="button" name="imposta" id="imposta" value="IMPOSTA DATI" onclick="SubmitPage()" /></td></tr>
        </table>
        <%
    end if
    APPCclose_HUB
end if %>
    <table width="570px">
    <tr>
        <td style="border-top:1px solid black">
        ISTRUZIONI:<br />
        1. effettuare una ricerca (o più)<br />
        2. selezionare la nazione di interesse tramite il pallino<br />
        3. premere il bottone "IMPOSTA DATI" per impostare la nazione selezionata nella pagina della cambializzazione<br />
        </td>
    </tr>
    </table>
</form>    
</body>
</html>
