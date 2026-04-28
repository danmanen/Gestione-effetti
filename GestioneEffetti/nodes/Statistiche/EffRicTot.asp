<%
'§:  id:10016 § cat:PAGE § help:1 § ver:1.0
'*********************************************************************
'*********************************************************************
%>
<% Response.Expires = -1 %>

<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>

<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
<link rel="stylesheet" type="text/css" href="/effetti_style.css" media="print">
</head>

<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
<center>
<h2>EFFETTI RICHIAMATI E DECURTATI</h2>
<!--#include virtual="/components/alert.asp"-->
<br>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
Dim EffettiRND (99,12)
Dim ImportiRND (99,12)
Dim SpeseRND (99,12)
Dim EffettiD (99,12)
Dim ImportiD (99,12)
Dim SpeseD (99,12)
'tutte le statistiche hanno 99 anni di validità (fino al 2099)
'la preparazione degli array verrà effettuata solo per il 
'numero di anni che vanno dal 2000 a quello corrente
nrAnni = year(now)-2000 
for i = 1 to nrAnni
	for j = 1 to 12
		EffettiRND (i,j) = 0
		ImportiRND (i,j) = 0
		SpeseRND (i,j) = 0
		EffettiD (i,j) = 0
		ImportiD (i,j) = 0
		SpeseD (i,j) = 0
	next
next	

APPCopen

APPCsend "M","STATRICHIAMATIUFFICIO"
Do While Not APPCloop.atEnd  
	APPCrecv "Org","Ugc","DescUgc","Anno","Mese","NumeroRND","ImportoRND","SpesaRND","NumeroD","ImportoD","SpesaD"
	NomeMese = Months(mese-1)
	EffettiRND(Anno-2000,Mese) = EffettiRND(Anno-2000,Mese) + NumeroRND
	ImportiRND(Anno-2000,Mese) = ImportiRND(Anno-2000,Mese) + ImportoRND
	SpeseRND(Anno-2000,Mese) = SpeseRND(Anno-2000,Mese) + SpesaRND
	EffettiD(Anno-2000,Mese) = EffettiD(Anno-2000,Mese) + NumeroD
	ImportiD(Anno-2000,Mese) = ImportiD(Anno-2000,Mese) + ImportoD
	SpeseD(Anno-2000,Mese) = SpeseD(Anno-2000,Mese) + SpesaD
Loop

%>
<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="7">Totale Effetti Richiamati e Decurtati</th>
	</tr>
	<tr class="hdr">
		<td rowspan="2">Data<br>Registrazione</td>
		<td colspan="3">Effetti Richiamati</td>
		<td colspan="3">Effetti Decurtati</td>
	</tr>
	<tr class="hdr">
		<!--<td>&nbsp;</td>-->
		<td>Numero Effetti</td>
		<td>Importo Effetti</td>
		<td>Spese Effetti</td>
		<td>Numero Effetti</td>
		<td>Importo Effetti</td>
		<td>Spese Effetti</td>
	</tr>	
</thead>
<%
LastYear = -1
okTot = false
TotNumeroRND = 0
TotImportoRND = 0
TotSpesaRND = 0
TotNumeroD = 0
TotImportoD = 0
TotSpesaD = 0

TotTotImportoRND = 0
TotTotNumeroRND = 0
TotTotSpesaRND = 0
TotTotImportoD = 0
TotTotNumeroD = 0
TotTotSpesaD = 0

for i = 1 to nrAnni
	for j = 1 to 12
		if  (EffettiRND(i,j) > 0) or (ImportiRND(i,j) > 0)  or (SpeseRND(i,j) > 0) or (EffettiD(i,j) > 0) or (ImportiD(i,j) > 0) or (SpeseD(i,j) > 0) then
			okTot = true
			okTotTot = true
			LastYear = i
			NomeMese = Months(j-1)
			TotNumeroRND = TotNumeroRND + EffettiRND(i,j)
			TotImportoRND = TotImportoRND + ImportiRND(i,j)
			TotSpesaRND = TotSpesaRND + SpeseRND(i,j)
			TotNumeroD = TotNumeroD + EffettiD(i,j)
			TotImportoD = TotImportoD + ImportiD(i,j)
			TotSpesaD = TotSpesaD + SpeseD(i,j)			
			
			TotTotNumeroRND = TotTotNumeroRND + EffettiRND(i,j)
			TotTotImportoRND = TotTotImportoRND + ImportiRND(i,j)
			TotTotSpesaRND = TotTotSpesaRND + SpeseRND(i,j)
			TotTotNumeroD = TotTotNumeroD + EffettiD(i,j)
			TotTotImportoD = TotTotImportoD + ImportiD(i,j)
			TotTotSpesaD = TotTotSpesaD + SpeseD(i,j)			
%>
		<tr>		
			<td align="right"><%=NomeMese%>&nbsp;<%=int(i + 2000)%></td>
			<td align="right"><%=SistemaMigliaia(EffettiRND(i,j))%></td>
			<td align="right"><%=SistemaCont(ImportiRND(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td align="right"><%=SistemaCont(SpeseRND(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td align="right"><%=SistemaMigliaia(EffettiD(i,j))%></td>
			<td align="right"><%=SistemaCont(ImportiD(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td align="right"><%=SistemaCont(SpeseD(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			
		</tr>
<%
		end if
	next
	if (not LastYear = -1) and okTot then
%>
		<tr>		
			<td class="hdr aL btp">Totale Anno <%=int(LastYear+2000)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotNumeroD)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotImportoD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotSpesaD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		</tr>	
	
<%	
		okTot = false
		TotNumeroRND = 0
		TotImportoRND = 0
		TotSpesaRND = 0
		TotNumeroD = 0
		TotImportoD = 0
		TotSpesaD = 0		
	end if	
next	
if okTotTot then
%>	
		<tr>		
			<td class="hdr aL btp">Totale</td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumeroRND)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotTotImportoRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotTotSpesaRND,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumeroD)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotTotImportoD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotTotSpesaD,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			
		</tr>
<%		
end if	
%>
</table> 
</center>
<%
APPCclose
%>
<% ReturnUrl = "Menu.asp?IdUgc=" & IdUgc & "&IdUra=" & IdUgc & "&Org=" & Org & "&Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




