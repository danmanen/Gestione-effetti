<%
'§:  id:10006 § cat:PAGE § help:1 § ver:1.0
'*********************************************************************
'*********************************************************************
%>
<% Response.Expires = -1 %><!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %><html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
<link rel="stylesheet" type="text/css" href="/effetti_style.css" media="print"><style>.pageBreak
{
	page-break-after:always
}
@media print
{	.noprint	{
		visibility:hidden	}
}</style>
</head><script language="JScript" src="/lib/lib_script_common.js" DEFER ></script><center>
<h2>EFFETTI INSOLUTI GIA' ACCREDITATI</h2>
<!--#include virtual="/components/alert.asp"-->
<br><table>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
TotUfficioImporto = 0
TotUfficioNumero = 0TotUfficioImportoInso = 0
TotUfficioNumeroInso = 0
LastYear = -1LastOrg = -1LastUgc = -1
i = 1

APPCopenAPPCsend "M","STATINSACCRUFFICIO"
If Not APPCloop.atEnd Then

	Do While Not APPCloop.atEnd  
		APPCrecv "Org","Ugc","DescUgc","Anno","Mese","Numero","Importo","NumeroInso","ImportoInso"
				if not (Org = LastOrg and Ugc = LastUgc) then			if not LastYear = -1 then%>			
		<tr>		
			<td class="hdr aL btp">Totale Anno <%=LastYear%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroInso)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoInso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroInso/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoInso/TotUfficioImporto)/10%>&nbsp;%</td>			
		</tr>
<%			end if%>
	</table>
<%		if not LastYear	= -1 then %>
	<br class="pageBreak"><%		end if %>	<table class="lista" id="sorg<%=i%>">
		<thead>
			<tr class="ttl">				<th colspan="7" class="hdr aC"><img src="/images/stampante.gif" style="visibility:hidden">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Effetti Insoluti già Accreditati&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type="image" class="noprint" src="/images/stampante.gif" onclick="javascript:popwin('xt_stampa.asp?ref=<%=i%>')" id=image1 name=image1></th>
			</tr>
		</thead>		<tr>
<%		if Ugc = "001" then %>					<td colspan="7" class="hdr aC"><%=DescUgc%></td><%		else	%>
			<td colspan="7" class="hdr aC"><%=DescUgc%> ( <%=Ugc%> )</td><%		end if  %>	
		</tr>		<tr class="hdr">
			<td rowspan="2">Data<br>Registrazione</td>			<td colspan="2">Effetti Insoluti</td>			<td colspan="2">Effetti Accreditati</td>
			<td rowspan="2">%<br>Quantità</td>
			<td rowspan="2">%<br>Valore</td>		</tr>		<tr class="hdr">
			<!--<td rowspan="2">Data Presentazione</td>-->
			<td>Numero Effetti</td>			<td>Importo Effetti</td>			<td>Numero Effetti</td>			<td>Importo Effetti</td>
			<!--<td rowspan="2">Data Presentazione</td>-->
			<!--<td rowspan="2">Data Presentazione</td>-->		</tr>
<%
			LastUgc = Ugc
			LastOrg = Org			TotUfficioImporto = 0
			TotUfficioNumero = 0			TotUfficioImportoInso = 0
			TotUfficioNumeroInso = 0			
			LastYear = Anno			i = i + 1
		end if		
		if not (Anno = LastYear) then%>
		<tr>		
			<td class="hdr aL btp">Totale Anno <%=LastYear%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroInso)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoInso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroInso/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoInso/TotUfficioImporto)/10%>&nbsp;%</td>		</tr><%					LastYear = Anno
			TotUfficioImporto = 0
			TotUfficioNumero = 0
			TotUfficioImportoInso = 0
			TotUfficioNumeroInso = 0					end if%>						<tr>		
			<td align="right"><%=Months(Mese-1)%>&nbsp;<%=Anno%></td>
			<td align="right"><%=SistemaMigliaia(Numero)%></td>
			<td align="right"><%=SistemaCont(Importo,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaMigliaia(NumeroInso)%></td>
			<td align="right"><%=SistemaCont(ImportoInso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>						<td align="right"><%=int(1000*ImportoInso/Importo)/10%>&nbsp;%</td>
			<td align="right"><%=int(1000*NumeroInso/Numero)/10%>&nbsp;%</td>			
		</tr>
<%
		TotUfficioImporto = TotUfficioImporto + Importo
		TotUfficioNumero = TotUfficioNumero + Numero		TotUfficioImportoInso = TotUfficioImportoInso + ImportoInso
		TotUfficioNumeroInso = TotUfficioNumeroInso + NumeroInso		
	Loop
		numeroTabelle = i%>		<tr>		
			<td class="hdr aL btp">Totale Anno <%=LastYear%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroInso)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoInso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>						<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroInso/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoInso/TotUfficioImporto)/10%>&nbsp;%</td>						
		</tr><%			
Else
%>
	<tr><td colspan="7" class="aC">Non sono presenti effetti</td></tr>
<%
End If
%></table>
<br></center>
<%
APPCclose
%><% ReturnUrl = "Menu.asp?IdUgc=" & IdUgc & "&IdUra=" & IdUgc & "&Org=" & Org & "&Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"-->

</body></html>




