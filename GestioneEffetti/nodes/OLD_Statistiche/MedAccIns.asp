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

for i = 1 to 99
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

for i = 1 to 99
	for j = 1 to 12
		if  (Presentati(i,j) > 0) or (Insoluti(i,j) > 0) or (Medie(i,j) > 0) then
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
%>
		<tr>		
			<td class="hdr aL btp">Totale Anno <%=int(LastYear+2000)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotPresentati)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotInsoluti)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotMedia)%></td>
		</tr>	
	
<%	
		okTot = false
		TotPresentati = 0
		TotInsoluti = 0
		TotMedia = 0		
	end if	
next	
if okTotTot then
%>	
		<tr>		
			<td class="hdr aL btp">Totale</td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotPresentati)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotInsoluti)%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotMedia)%></td>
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




