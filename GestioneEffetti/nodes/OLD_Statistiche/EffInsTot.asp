<%
'§:  id:10009 § cat:PAGE § help:1 § ver:1.0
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
<link rel="stylesheet" type="text/css" href="/effetti_style.css"><link rel="stylesheet" type="text/css" href="/effetti_style.css" media="print">
</head><script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
<center>
<h2>EFFETTI INSOLUTI E PROTESTATI</h2>
<!--#include virtual="/components/alert.asp"-->
<br>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
Dim EffettiRND (5,12)
Dim ImportiRND (5,12)
Dim SpeseRND (5,12)
Dim EffettiD (5,12)
Dim ImportiD (5,12)
Dim SpeseD (5,12)
for i = 1 to 5
	for j = 1 to 12		EffettiRND (i,j) = 0		ImportiRND (i,j) = 0
		SpeseRND (i,j) = 0		EffettiD (i,j) = 0		ImportiD (i,j) = 0		SpeseD (i,j) = 0
	next
next	APPCopenAPPCsend "M","STATINSOLUTIUFFICIO"
Do While Not APPCloop.atEnd  
	APPCrecv "Org","Ugc","DescUgc","Anno","Mese","NumeroRND","ImportoRND","SpesaRND","NumeroD","ImportoD","SpesaD"
	NomeMese = Months(mese-1)
	EffettiRND(Anno-2000,Mese) = EffettiRND(Anno-2000,Mese) + NumeroRND
	ImportiRND(Anno-2000,Mese) = ImportiRND(Anno-2000,Mese) + ImportoRND
	SpeseRND(Anno-2000,Mese) = SpeseRND(Anno-2000,Mese) + SpesaRND
	EffettiD(Anno-2000,Mese) = EffettiD(Anno-2000,Mese) + NumeroD
	ImportiD(Anno-2000,Mese) = ImportiD(Anno-2000,Mese) + ImportoD
	SpeseD(Anno-2000,Mese) = SpeseD(Anno-2000,Mese) + SpesaDLoop

%><table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="10">Totale Effetti Insoluti e Protestati</th>
	</tr>	<tr class="hdr">
		<td rowspan="2">Data<br>Registrazione</td>		<td colspan="3">Effetti Insoluti</td>
		<td colspan="3">Effetti Protestati</td>
		<td colspan="3">Totale Insoluti e Protestati</td>	</tr>	<tr class="hdr">
		<!--<td>&nbsp;</td>-->		<td>Numero Effetti</td>		<td>Importo Effetti</td>
		<td>Spese Insoluto</td>
		<td>Numero Effetti</td>		<td>Importo Effetti</td>
		<td>Spese Protesto</td>
		<td>Numero Effetti</td>		<td>Importo Effetti</td>
		<td>Totale Spese</td>			</tr>	
</thead>
<%
LastYear = -1
okTot = false
TotNumeroRND = 0TotImportoRND = 0
TotSpesaRND = 0
TotNumeroD = 0TotImportoD = 0
TotSpesaD = 0

TotTotImportoRND = 0
TotTotNumeroRND = 0
TotTotSpesaRND = 0
TotTotImportoD = 0
TotTotNumeroD = 0
TotTotSpesaD = 0

for i = 1 to 5	for j = 1 to 12
		if  (EffettiRND(i,j) > 0) or (ImportiRND(i,j) > 0)  or (SpeseRND(i,j) > 0) or (EffettiD(i,j) > 0) or (ImportiD(i,j) > 0) or (SpeseD(i,j) > 0) then			okTot = true			okTotTot = true
			LastYear = i			NomeMese = Months(j-1)			TotNumeroRND = TotNumeroRND + EffettiRND(i,j)			TotImportoRND = TotImportoRND + ImportiRND(i,j)
			TotSpesaRND = TotSpesaRND + SpeseRND(i,j)			TotNumeroD = TotNumeroD + EffettiD(i,j)			TotImportoD = TotImportoD + ImportiD(i,j)
			TotSpesaD = TotSpesaD + SpeseD(i,j)			
						TotTotNumeroRND = TotTotNumeroRND + EffettiRND(i,j)			TotTotImportoRND = TotTotImportoRND + ImportiRND(i,j)
			TotTotSpesaRND = TotTotSpesaRND + SpeseRND(i,j)			TotTotNumeroD = TotTotNumeroD + EffettiD(i,j)			TotTotImportoD = TotTotImportoD + ImportiD(i,j)
			TotTotSpesaD = TotTotSpesaD + SpeseD(i,j)			
%>		<tr>		
			<td align="right"><%=NomeMese%>&nbsp;<%=int(i + 2000)%></td>
			<td align="right"><%=SistemaMigliaia(EffettiRND(i,j))%></td>
			<td align="right"><%=SistemaCont(ImportiRND(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaCont(SpeseRND(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaMigliaia(EffettiD(i,j))%></td>
			<td align="right"><%=SistemaCont(ImportiD(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaCont(SpeseD(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaMigliaia(EffettiD(i,j) + EffettiRND(i,j))%></td>
			<td align="right"><%=SistemaCont((ImportiD(i,j)+ImportiRND(i,j)),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td align="right"><%=SistemaCont((SpeseD(i,j)+SpeseRND(i,j)),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>									
		</tr><%		end if
	next	if (not LastYear = -1) and okTot then%>		<tr>		
			<td class="hdr aL btp">Totale Anno <%=int(LastYear+2000)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotNumeroD)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotImportoD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotSpesaD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
						<td class="hdr aR btp"><%=SistemaMigliaia(TotNumeroD + TotNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotImportoD + TotImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotSpesaD + TotSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			
		</tr>	
	
<%	
		okTot = false		TotNumeroRND = 0		TotImportoRND = 0		TotSpesaRND = 0
		TotNumeroD = 0		TotImportoD = 0		TotSpesaD = 0			end if	next	
if okTotTot then%>	
		<tr>		
			<td class="hdr aL btp">Totale</td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotTotImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotTotSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumeroD)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotTotImportoD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotTotSpesaD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumeroD + TotTotNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotTotImportoD + TotTotImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			<td class="hdr aR btp"><%=SistemaCont(TotTotSpesaD + TotTotSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>									
		</tr><%		
end if	%></table> </center>
<%
APPCclose
%>
<% ReturnUrl = "Menu.asp?IdUgc=" & IdUgc & "&IdUra=" & IdUgc & "&Org=" & Org & "&Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




