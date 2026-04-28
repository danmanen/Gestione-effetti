<%
'§:  id:86 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEEFFETTO        S  06  01  20010926
' GIVERIGADISTINTA   S  06  01  20011011
' GIVEDISTINTA       S  06  01  20011019
'*********************************************************************
' Id_User | Org | IdUra | IdDist | srcImp | srcScad | srcDiv | 
' listEffetti |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<%
If listEffetti = "" Then
	Response.Redirect("DistContDett.asp?" & PackIdInfo & "&IdDist=" & IdDist & "&Message=EDITNOSEL")
End If

aEff = Split(listEffetti,", ")
%>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">

<script language="javascript">
function confirmSubmit(messaggio)
{
var agree=confirm(messaggio);
if (agree)
	return true ;
else
	return false ;
}
</script>

<script language="vbscript">
function controlla()
	DataScad = document.forms.FrmUpd.eDataScad.value
	oggi = date()
		
	if (document.forms.FrmUpd.listCausale.value = "D" and DateDiff("d",DateAdd("d",8,DataScad),oggi) > 0) then
		controlla = confirmSubmit("Si sta tendando di porre a decurtato un effetto scaduto da 8 o più giorni, procedere?")
	elseif (not (document.forms.FrmUpd.listCausale.value = "D") and not (DateDiff("d",DataScad,oggi) > 0)) then		
		controlla = confirmSubmit("Si sta tendando di porre a insoluto, protestato o richiamato un effetto non ancora scaduto, procedere?")
	else
		controlla = true	
	end if		
end function
</script>

</head>

<script src="/lib/lib_script_common.js" DEFER ></script>
<body>
<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"
%>
<h2>Modifica Spese su Effetti in Distinta Contabile</h2>
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h2>

<%
APPCopen
APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv null,null,null,null,null,null,null,_
         null,null,null,null,null,null,null,null,null,null,_
         "dDiv"
%>
<form action="DistContEffUpd_xt.asp?<%=PackIdInfo%>" method="POST" class="autoform" name="FrmUpd" onsubmit="return controlla()">
<input type="hidden" name="IdDist" value="<%=IdDist%>">

<table class="lista">
	<thead>
		<tr class="ttl">
			<th colspan="11" id="titles">Carica Spese</th>
		</tr>
		<col class="fId"><col class="fTxt"><col class="fCur">
		<col class="aL"><col class="aL"><col class="aL"><col class="aL"><col class="aL"><col class="aL">
		<tr class="hdr">
			<td nowrap colspan="3"></td>
			<td nowrap colspan="4">Spese (<%=OutDiv(dDiv)%>)</td>
			<td nowrap></td>
			<td nowrap></td>
		</tr>
		<tr class="hdr">
			<td nowrap>Effetto</td>
			<td nowrap>Trassato</td>
			<td nowrap>Importo</td>
			<td nowrap>Insoluto</td>
			<td nowrap>Protesto</td>
			<td nowrap>Richiamo</td>
			<td nowrap>Commiss.</td>
			<td nowrap>Causale</td>
			<td>&nbsp;</td>
		</tr>
	</thead>	                    
	<%
	APPCopen 
	For Each IdEffetto In aEff
		ImportPackedVars idEffetto,Array("eOrg","eTPro","eIdC","eIdV"),"|"
        
        APPCsend "S","GIVERIGADISTINTA", 	eOrg,eTPro,eIdC,eIdV,Anno,Numero
		APPCrecv null,"eCausale"
		
		'### 7/11/2012 - aggiunto campi da eImpSpRichiamo escluso im poi per tipoTrassato
		APPCsend "S","GIVEEFFETTO", eOrg,eTPro,eIdC,eIdV
		APPCrecv null,null,null,"eStatoIncasso","eIdTras","eDivisa","eImporto", _
		         null,null,null,"eDataScad",null,null,_
		         "eDivisaSpese","eImpSpCommiss","eImpSpInsoluto","eImpSpProtesto","eImpSpRichiamo",_
                 "eisBruc","eisDecur","eAdto","eIdEE","eIdProgOrig",_
                 "eIdAff","eImpSpePresCliente","eTipoTrassato"

		'### 7/11/2012 - distinzione trassato
        if eTipoTrassato = "D" then
	            APPCsend "S","GIVETRAENTE", eIdTras
                APPCrecv "tIdStruttura", "tCognome", "tNome", "tTipologia", "tSesso", "tCodiceFiscale", _
                    "tDataNascita", "tLuogoNascita", "tProvinciaNascita", _
                    "tTipoDocumento", "tNrDocumento", "tDataDocumento", "tLuogoRilascio", "tEnteRilascio", _
                    "tVia_residenza", "tCAP_residenza", "tLocalita_residenza", "tComune_residenza", _
                    "tProvincia_residenza", "tNazione_residenza", "tTel_residenza", "tAddettoIns"
        else
            APPCsend "S","GIVEINFOCLIENTE", left(eIdTras,3), eIdTras
                APPCrecv "tCognome","tNome",null, null, "cliCF", null, "cliDataNascita","cliLuogoNascita",null,"cliProvinciaNascita", "cliPIVA"
        end if
        TipoTrassato = GetTipoTrassato(eTipoTrassato)
		%>
		<tr>
			<td nowrap>
				<input type="hidden" name="listEffetti" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>">
				<a href="javascript:void(popwin('/components/popups/EFFDETT_popup.asp?Id_User=<%=Id_User%>&IdEff=<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdV%>&Org=<%=Org%>&IdUra=<%=IdUra%>',640,480))"><%=eOrg%>&nbsp;<%=eTPro%>&nbsp;<%=eIdC%>&nbsp;<%=eIdV%></a>
			</td>
			<td nowrap><%=tCognome & " " & tNome & " (" + TipoTrassato + ")"%></td>
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<td nowrap><input type="text" class="in" val="cur" divi="<%=dDiv%>" size="7" name="listSpeseInso" label="Spese Insoluto" value="<%=ViewImporto(eImpSpInsoluto,eDivisaSpese)%>"></td>
			<td nowrap><input type="text" class="in" val="cur" divi="<%=dDiv%>" size="7" name="listSpeseProt" label="Spese Protesto" value="<%=ViewImporto(eImpSpProtesto,eDivisaSpese)%>"></td>
			<td nowrap><input type="text" class="in" val="cur" divi="<%=dDiv%>" size="7" name="listSpeseRich" label="Spese Richiamo" value="<%=ViewImporto(eImpSpRichiamo,eDivisaSpese)%>"></td>
			<td nowrap><input type="text" class="in" val="cur" divi="<%=dDiv%>" size="7" name="listCommissioni" req="1" label="Commissioni" value="<%=ViewImporto(eImpSpCommiss,eDivisaSpese)%>"></td>
			<td nowrap>
				<select name="listCausale">
					<option value="A"<%If eCausale = "A" Then Response.Write(" SELECTED")%>>Insoluto</option>
					<option value="B"<%If eCausale = "B" Then Response.Write(" SELECTED")%>>Protestato</option>
					<option value="C"<%If eCausale = "C" Then Response.Write(" SELECTED")%>>Richiamato</option>
					<option value="D"<%If eCausale = "D" Then Response.Write(" SELECTED")%>>Decurtato</option>
				</select>
			</td>
			<%if eStatoIncasso = "C" then %>
			<td bgcolor="red" valign="middle" align="center"><b style="color:white">R</b></td>
			<% else %>
			<td>&nbsp;</td>
			<% end if %>
		</tr>
	<%
	Next
	APPCclose
	%>
	<tr>
		<input type="hidden" name="eDataScad" value="<%=SistemaData(eDataScad)%>">
		<td class="buttonbox aL" colspan="9"><input type="submit" value="Conferma"></td>
	</tr>
</table>
</form>

<% ReturnUrl = "DistContDett.asp?" & PackIdInfo & "&IdDist=" & IdDist %>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




