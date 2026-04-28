<%
'§:  id:10008 § cat:PAGE § help:1 § ver:1.0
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
	<link rel="stylesheet" type="text/css" href="/effetti_style.css" media="print">	<style>		.pageBreak
		{
			page-break-after:always
		}
		@media print
		{			.noprint			{
				visibility:hidden			}
		}	</style>	<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
</head>
<body><center>
<h2>EFFETTI INSOLUTI E PROTESTATI</h2>
<!--#include virtual="/components/alert.asp"-->
<br><table>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
TotUfficioImportoRND = 0
TotUfficioNumeroRND = 0TotUfficioSpesaRND = 0TotUfficioImportoD = 0
TotUfficioNumeroD = 0TotUfficioSpesaD = 0
LastYear = -1LastOrg = -1LastUgc = -1
i = 1APPCopen

APPCsend "M","STATINSOLUTIUFFICIO"
If Not APPCloop.atEnd Then

	Do While Not APPCloop.atEnd  
		APPCrecv "Org","Ugc","DescUgc","Anno","Mese","NumeroRND","ImportoRND","SpesaRND","NumeroD","ImportoD","SpesaD"
				if not (Org = LastOrg and Ugc = LastUgc) then			if not LastYear = -1 then%>			
		<tr>		
			<td class="hdr aL btp">Totale Anno <%=int(LastYear)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotUfficioSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroD)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotUfficioSpesaD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroD + TotUfficioNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoD + TotUfficioImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotUfficioSpesaD + TotUfficioSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			
		</tr>
<%			end if%>
	</table>
<%		if not LastYear	= -1 then %>
	<br <% if not RUOLOUGC = "si" then %> class="pageBreak" <%end if%>><%		end if %>	<table class="lista" id="sorg<%=i%>" <% if RUOLOUGC="si" and not int(IdUgc) = int(Ugc) then %> style="display:'none';" <% end if %>>
		<thead>
			<tr class="ttl">				<th colspan="10" class="hdr aC"><img src="/images/stampante.gif" style="visibility:hidden">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Effetti Insoluti e Protestati&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type="image" class="noprint" src="/images/stampante.gif" onclick="javascript:popwin('xt_stampa.asp?ref=<%=i%>')" id=image1 name=image1></th>
			</tr>
		</thead>
		<tr>
<%		if Ugc = "001" then %>					<td colspan="10" class="hdr aC"><%=DescUgc%></td><%		else	%>
			<td colspan="10" class="hdr aC"><%=DescUgc%> ( <%=Ugc%> )</td><%		end if  %>			
		</tr>	<tr class="hdr">
		<td rowspan="2">Data<br>Registrazione</td>		<td colspan="3">Effetti Insoluti</td>
		<td colspan="3">Effetti Protestati</td>
		<td colspan="3">Totale Insoluti e Protestati</td>	</tr>	<tr class="hdr">
		<!--<td>&nbsp;</td>-->		<td>Numero Effetti</td>		<td>Importo Effetti</td>
		<td>Spese Effetti</td>
		<td>Numero Effetti</td>		<td>Importo Effetti</td>
		<td>Spese Effetti</td>
		<td>Numero Effetti</td>		<td>Importo Effetti</td>
		<td>Totale Spese</td>	</tr>	
<%
			LastUgc = Ugc
			LastOrg = Org			TotUfficioImportoRND = 0
			TotUfficioNumeroRND = 0			TotUfficioSpesaRND = 0			TotUfficioImportoD = 0
			TotUfficioNumeroD = 0			TotUfficioSpesaD = 0
			LastYear = Anno			i = i + 1
		end if		
		if not (Anno = LastYear) then%>
		<tr>		
			<td class="hdr aL btp">Totale Anno <%=int(LastYear)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotUfficioSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroD)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotUfficioSpesaD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroD + TotUfficioNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoD + TotUfficioImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotUfficioSpesaD + TotUfficioSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		</tr><%					LastYear = Anno
			TotUfficioImportoRND = 0
			TotUfficioNumeroRND = 0			TotUfficioSpesaRND = 0			TotUfficioImportoD = 0
			TotUfficioNumeroD = 0			TotUfficioSpesaD = 0		end if%>						<tr>		
			<td align="right"><%=Months(Mese-1)%>&nbsp;<%=Anno%></td>
			<td align="right"><%=SistemaMigliaia(NumeroRND)%></td>
			<td align="right"><%=SistemaCont(ImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaCont(SpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaMigliaia(NumeroD)%></td>
			<td align="right"><%=SistemaCont(ImportoD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaCont(SpesaD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>						<td align="right"><%=SistemaMigliaia(int(NumeroD) + int(NumeroRND))%></td>
			<td align="right"><%=SistemaCont(int(ImportoD) + int(ImportoRND),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaCont(int(SpesaD) + int(SpesaRND),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>	
		</tr>
<%
		TotUfficioImportoRND = TotUfficioImportoRND + ImportoRND
		TotUfficioNumeroRND = TotUfficioNumeroRND + NumeroRND		TotUfficioSpesaRND = TotUfficioSpesaRND + SpesaRND		TotUfficioImportoD = TotUfficioImportoD + ImportoD
		TotUfficioNumeroD = TotUfficioNumeroD + NumeroD		TotUfficioSpesaD = TotUfficioSpesaD + SpesaD		
	Loop
		numeroTabelle = i%>		<tr>		
			<td class="hdr aL btp">Totale Anno <%=int(LastYear)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotUfficioSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroD)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotUfficioSpesaD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroD + TotUfficioNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont((TotUfficioImportoD + TotUfficioImportoRND),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotUfficioSpesaD + TotUfficioSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		</tr><%			
Else
%>
	<tr><td colspan="10" class="aC">Non sono presenti effetti</td></tr>
<%
End If
%></table>
<br></center>
<%
APPCclose
%><% ReturnUrl = "Menu.asp?IdUgc=" & IdUgc & "&IdUra=" & IdUgc & "&Org=" & Org & "&Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"-->
</body></html>




