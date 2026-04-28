<%
'§:  id:10010 § cat:PAGE § help:1 § ver:1.0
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
<h2>EFFETTI PRESENTATI  DETTAGLIO PER UGC</h2>
<!--#include virtual="/components/alert.asp"-->
<br><table>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
TotUfficioImporto = 0
TotUfficioNumero = 0
TotImpPresCli = 0
LastYear = -1LastOrg = -1LastUgc = -1
i = 1APPCopenAPPCsend "M","STATPRESENTAZIONEUFFICIO"
If Not APPCloop.atEnd Then

	Do While Not APPCloop.atEnd  
		APPCrecv "Org","Ugc","DescUgc","Anno","Mese","Numero","Importo","impSpPresCli"
				if not (Org = LastOrg and Ugc = LastUgc) then			if not LastYear = -1 then%>			
		<tr>		
			<td class="hdr aL btp">Totale Anno <%=LastYear%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotImpPresCli,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		</tr>
<%			end if%>
	</table>
<%		if not LastYear	= -1 then %>
	<br <% if not RUOLOUGC = "si" then %> class="pageBreak" <%end if%>><%		end if %>	<table class="lista" id="sorg<%=i%>" <% if RUOLOUGC="si" and not int(IdUgc) = int(Ugc) then %> style="display:none;" <% end if %>>
		<thead>
			<tr class="ttl">				<th colspan="4" class="hdr aC"><img src="/images/stampante.gif" style="visibility:hidden">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Effetti Presentati&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type="image" class="noprint" src="/images/stampante.gif" onclick="javascript:popwin('xt_stampa.asp?ref=<%=i%>')" id=image1 name=image1></th>
			</tr>
		</thead>		<tr>
<%		if Ugc = "001" then %>					<td colspan="4" class="hdr aC"><%=DescUgc%></td><%		else	%>
			<td colspan="4" class="hdr aC"><%=DescUgc%> ( <%=Ugc%> )</td><%		end if  %>	
		</tr>		<tr class="hdr">
			<td>Data Presentazione</td>			<td>Numero</td>			<td>Importo</td>			<td>Sp. Pres. Cli.</td>		</tr>
<%
			LastUgc = Ugc
			LastOrg = Org			TotUfficioImporto = 0
			TotUfficioNumero = 0
			TotImpPresCli = 0
			LastYear = Anno			i = i + 1
		end if		
		if not (Anno = LastYear) then%>
		<tr>		
			<td class="hdr aL btp">Totale Anno <%=LastYear%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotImpPresCli,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		</tr><%					LastYear = Anno
			TotUfficioImporto = 0
			TotUfficioNumero = 0			TotImpPresCli = 0		end if%>						<tr>		
			<td align="right"><%=Months(Mese-1)%>&nbsp;<%=Anno%></td>
			<td align="right"><%=SistemaMigliaia(Numero)%></td>
			<td align="right"><%=SistemaCont(Importo,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td align="right"><%=SistemaCont(impSpPresCli,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		</tr>
<%
		TotUfficioImporto = TotUfficioImporto + Importo
		TotUfficioNumero = TotUfficioNumero + Numero
		TotImpPresCli = TotImpPresCli + impSpPresCli
	Loop
		numeroTabelle = i%>		<tr>		
			<td class="hdr aL btp">Totale Anno <%=LastYear%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotImpPresCli,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		</tr><%			
Else
%>
	<tr><td colspan="4" class="aC">Non sono presenti effetti</td></tr>
<%
End If
%></table>
<br></center>
<%
APPCclose
%><% ReturnUrl = "Menu.asp?IdUgc=" & IdUgc & "&IdUra=" & IdUgc & "&Org=" & Org & "&Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"-->

</body></html>




