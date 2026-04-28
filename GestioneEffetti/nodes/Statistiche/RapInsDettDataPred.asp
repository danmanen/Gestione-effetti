<%
'§:  id:10027 § cat:PAGE § help:1 § ver:1.0
'*********************************************************************
'*********************************************************************
%>
<% Response.Expires = -1 %><!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %><% Server.ScriptTimeout = gLongTimeout %><html>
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
<h2>INSOLUTI SU PRESENTAZIONI PER DATA INSERIMENTO</h2>
<!--#include virtual="/components/alert.asp"-->
<br><table>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
TotUfficioImporto = 0
TotUfficioNumero = 0TotUfficioImportoInso = 0
TotUfficioNumeroInso = 0TotUfficioImportoRic = 0
TotUfficioNumeroRic = 0
TotUfficioImportoAcc = 0
TotUfficioNumeroAcc = 0
LastYear = -1LastOrg = -1LastUgc = -1
i = 1

APPCopenAPPCsend "M","STATPRESINSUFFICIOCONT"
If Not APPCloop.atEnd Then

	Do While Not APPCloop.atEnd  
		APPCrecv "Org","Ugc","DescUgc","Anno","Mese","Numero","Importo","NumeroRic","ImportoRic","NumeroInso","ImportoInso","NumeroAcc","ImportoAcc"
				if not (Org = LastOrg and Ugc = LastUgc) then			if not LastYear = -1 then%>			
		<tr>		
			<td class="hdr aL btp">Totale <%=LastYear%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroInso)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoInso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroInso/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoInso/TotUfficioImporto)/10%>&nbsp;%</td>				
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroRic)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoRic,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroRic/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoRic/TotUfficioImporto)/10%>&nbsp;%</td>							
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroAcc)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoAcc,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroAcc/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoAcc/TotUfficioImporto)/10%>&nbsp;%</td>									</tr>
<%			end if%>
	</table>
<%		if not LastYear	= -1 then %>
	<br <% if not RUOLOUGC = "si" then %> class="pageBreak" <%end if%>><%		end if %>
	<table class="lista" id="sorg<%=i%>" <% if RUOLOUGC="si" and not int(IdUgc) = int(Ugc) then %> style="display:'none';" <% end if %>>		<thead>
			<tr class="ttl">				<th colspan="15" class="hdr aC"><img src="/images/stampante.gif" style="visibility:hidden">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Insoluti su presentazioni per Data Inserimento&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input type="image" class="noprint" src="/images/stampante.gif" onclick="javascript:popwin('xt_stampa.asp?ref=<%=i%>')" id=image1 name=image1></th>
			</tr>
		</thead>		<tr>
<%		if Ugc = "001" then %>					<td colspan="15" class="hdr aC"><%=DescUgc%></td><%		else	%>
			<td colspan="15" class="hdr aC"><%=DescUgc%> ( <%=Ugc%> )</td><%		end if  %>	
		</tr>		<tr class="hdr">
			<td rowspan="2" align="center">Data<br>Presentazione</td>			<td colspan="2" align="center">Effetti Presentati</td>			<td colspan="2" align="center">Effetti Insoluti e Protestati</td>
			<td rowspan="2" align="center">%<br>Quantità</td>
			<td rowspan="2" align="center">%<br>Valore</td>						<td colspan="2" align="center">Effetti Richiamati</td>
			<td rowspan="2" align="center">%<br>Quantità</td>
			<td rowspan="2" align="center">%<br>Valore</td>									<td colspan="2" align="center">Effetti Accreditati</td>			<td rowspan="2" align="center">%<br>Quantità</td>
			<td rowspan="2" align="center">%<br>Valore</td>						
		</tr>		<tr class="hdr">
			<!--<td rowspan="2">Data Presentazione</td>-->
			<td align="center">Numero</td>			<td align="center">Importo</td>			<td align="center">Numero</td>			<td align="center">Importo</td>			<td align="center">Numero</td>			<td align="center">Importo</td>			<td align="center">Numero</td>			<td align="center">Importo</td>
			<!--<td rowspan="2">Data Presentazione</td>-->
			<!--<td rowspan="2">Data Presentazione</td>-->		</tr>
<%
			LastUgc = Ugc
			LastOrg = Org			TotUfficioImporto = 0
			TotUfficioNumero = 0			TotUfficioImportoInso = 0
			TotUfficioNumeroInso = 0			TotUfficioImportoRic = 0
			TotUfficioNumeroRic = 0												TotUfficioImportoAcc = 0
			TotUfficioNumeroAcc = 0									
			LastYear = Anno			i = i + 1
		end if		
		if not (Anno = LastYear) then%>
		<tr>		
			<td class="hdr aL btp">Totale <%=LastYear%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroInso)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoInso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroInso/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoInso/TotUfficioImporto)/10%>&nbsp;%</td>			
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroRic)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoRic,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroRic/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoRic/TotUfficioImporto)/10%>&nbsp;%</td>						
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroAcc)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoAcc,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroAcc/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoAcc/TotUfficioImporto)/10%>&nbsp;%</td>						
		</tr><%					LastYear = Anno
			TotUfficioImporto = 0
			TotUfficioNumero = 0
			TotUfficioImportoInso = 0
			TotUfficioNumeroInso = 0			
			TotUfficioImportoRic = 0
			TotUfficioNumeroRic = 0												TotUfficioImportoAcc = 0
			TotUfficioNumeroAcc = 0											end if%>						<tr>		
			<td align="right"><%=Months(Mese-1)%>&nbsp;<%=Anno%></td>
			<td align="right"><%=SistemaMigliaia(Numero)%></td>
			<td align="right"><%=SistemaCont(Importo,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaMigliaia(NumeroInso)%></td>
			<td align="right"><%=SistemaCont(ImportoInso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			
			<td align="right"><%=int(1000*NumeroInso/Numero)/10%>&nbsp;%</td>					<td align="right"><%=int(1000*ImportoInso/Importo)/10%>&nbsp;%</td>
								
			<td align="right"><%=SistemaMigliaia(NumeroRic)%></td>
			<td align="right"><%=SistemaCont(ImportoRic,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>												<td align="right"><%=int(1000*NumeroRic/Numero)/10%>&nbsp;%</td>					<td align="right"><%=int(1000*ImportoRic/Importo)/10%>&nbsp;%</td>			
			<td align="right"><%=SistemaMigliaia(NumeroAcc)%></td>
			<td align="right"><%=SistemaCont(ImportoAcc,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			
			<td align="right"><%=int(1000*NumeroAcc/Numero)/10%>&nbsp;%</td>					<td align="right"><%=int(1000*ImportoAcc/Importo)/10%>&nbsp;%</td>					</tr>
<%
		TotUfficioImporto = TotUfficioImporto + Importo
		TotUfficioNumero = TotUfficioNumero + Numero		TotUfficioImportoInso = TotUfficioImportoInso + ImportoInso
		TotUfficioNumeroInso = TotUfficioNumeroInso + NumeroInso				TotUfficioImportoRic = TotUfficioImportoRic + ImportoRic
		TotUfficioNumeroRic = TotUfficioNumeroRic + NumeroRic			TotUfficioImportoAcc = TotUfficioImportoAcc + ImportoAcc
		TotUfficioNumeroAcc = TotUfficioNumeroAcc + NumeroAcc			
	Loop
		numeroTabelle = i%>		<tr>		
			<td class="hdr aL btp">Totale <%=LastYear%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroInso)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoInso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroInso/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoInso/TotUfficioImporto)/10%>&nbsp;%</td>									
			
			<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroRic)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoRic,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			
			<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroRic/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoRic/TotUfficioImporto)/10%>&nbsp;%</td>															<td class="hdr aR btp"><%=SistemaMigliaia(TotUfficioNumeroAcc)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotUfficioImportoAcc,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>											<td class="hdr aR btp"><%=int(1000*TotUfficioNumeroAcc/TotUfficioNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotUfficioImportoAcc/TotUfficioImporto)/10%>&nbsp;%</td>										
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




