<%
'§:  id:10022 § cat:PAGE § help:1 § ver:1.0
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
<h2>TEMPO MEDIO TRA L'ACCREDITO E L'INSOLUTO</h2>
<!--#include virtual="/components/alert.asp"-->
<br>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")

Dim Presentati (99,12)
Dim Insoluti (99,12)
Dim Medie (99,12)
'tutte le statistiche hanno 99 anni di validità (fino al 2099)
'la preparazione degli array verrà effettuata solo per il 
'numero di anni che vanno dal 2000 a quello corrente
nrAnni = year(now)-2000 
for i = 1 to nrAnni
	for j = 1 to 12
		Presentati (i,j) = 0
		Insoluti (i,j) = 0
		Medie (i,j) = 0
	next
next	

APPCopen

APPCsend "M","STATMEDIAACCRINS"
Do While Not APPCloop.atEnd  
	APPCrecv "Anno","Mese","NumeroPRE","NumeroINS","Media"
	NomeMese = Months(mese-1)
	Presentati(Anno-2000,Mese) = Presentati(Anno-2000,Mese) + NumeroPRE
	Insoluti(Anno-2000,Mese) = Insoluti(Anno-2000,Mese) + NumeroINS
	Medie(Anno-2000,Mese) = Medie(Anno-2000,Mese) + Media
Loop

%>
<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="4">Tempo medio tra accredito e insoluto</th>
	</tr>
	<tr class="hdr">
		<td>Data Scadenza</td>
		<td>Effetti Accreditati</td>
		<td>Effetti Insoluti</td>
		<td>Media Giorni</td>
	</tr>
</thead>
<%

LastYear = -1
okTot = false
okTotTot = false
TotPresentati = 0
TotInsoluti = 0
TotMedia = 0
TotTotPresentati = 0
TotTotInsoluti = 0
TotTotMedia = 0
TotRealMedia = 0
totAnni = 0
gg = 0 'copia della variabile J che conta i mesi
SubTotMensile = 0
SubTotAnnuale = 0

for i = 1 to nrAnni
	for j = 1 to 12
		if  (Presentati(i,j) > 0) or (Insoluti(i,j) > 0) or (Medie(i,j) > 0) then
			gg = j
			okTot = true
			okTotTot = true
			LastYear = i
			
			NomeMese = Months(j-1)
			
			TotPresentati = TotPresentati + Presentati(i,j)
			TotInsoluti = TotInsoluti + Insoluti(i,j)
			TotMedia = TotMedia + Medie(i,j)

			TotTotPresentati = TotTotPresentati + Presentati(i,j)
			TotTotInsoluti = TotTotInsoluti + Insoluti(i,j)
			TotTotMedia = TotTotMedia + Medie(i,j)
			SubTotMensile = SubTotMensile + (Insoluti(i,j) * Medie(i,j)) 
%>
		<tr>		
			<td align="right"><%=NomeMese%>&nbsp;<%=int(i + 2000)%></td>
			<td align="right"><%=SistemaMigliaia(Presentati(i,j))%></td>
			<td align="right"><%=SistemaMigliaia(Insoluti(i,j))%></td>
			<td align="right"><%=SistemaMigliaia(Medie(i,j))%></td>
		</tr>
<%
		end if
	next
	if (not LastYear = -1) and okTot then
		totAnni = totAnni + 1 %>
		<tr>		
			<td class="hdr aL btp">Totale Anno <%=int(LastYear+2000)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotPresentati)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotInsoluti)%></td>
			<td class="hdr aR btp"><%
			TotRealMedia = TotRealMedia + cdbl((formatNumber(TotMedia/gg)))
			if TotInsoluti > 0 then
				TotMediaPonderata = clngzero(round(subTotMensile/TotInsoluti))
						else
				TotMediaPonderata = 0
			end if
			'response.write SistemaMigliaia(TotMedia)
			'OLD response.write formatNumber(TotMedia/gg,2,,,0)
			'response.write formatNumber(subTotMensile/TotInsoluti,2,,,0) 
			response.write TotMediaPonderata%></td>
		</tr>	
	
<%	
		okTot = false
		SubTotAnnuale = SubTotAnnuale + (TotInsoluti*TotMediaPonderata)
		TotPresentati = 0
		TotInsoluti = 0
		TotMedia = 0
		subTotMensile = 0
	end if	
next	
if okTotTot then %>	
		<tr>		
			<td class="hdr aL btp">Totale</td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotPresentati)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotInsoluti)%></td>
			<td class="hdr aR btp"><%'=SistemaMigliaia(TotTotMedia)
			'OLD response.write formatNumber(TotRealMedia/TotAnni,2,,,0)
			if TotTotInsoluti > 0 then
				response.write clngzero(round(SubTotAnnuale/TotTotInsoluti)) 
			else
				resposne.write "0"
			end if %></td>
		</tr>
<%		
end if %>
</table> 
</center>
<%
APPCclose
%>
<% ReturnUrl = "Menu.asp?IdUgc=" & IdUgc & "&IdUra=" & IdUgc & "&Org=" & Org & "&Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>