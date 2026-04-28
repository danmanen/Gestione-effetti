<%
'§:  id:10018 § cat:PAGE § help:1 § ver:1.0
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
<h2>EFFETTI RICEVUTI DALLE UGC</h2>
<!--#include virtual="/components/alert.asp"-->
<br>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
Dim Effetti (99,12)
Dim Importi (99,12)
'tutte le statistiche hanno 99 anni di validità (fino al 2099)
'la preparazione degli array verrà effettuata solo per il 
'numero di anni che vanno dal 2000 a quello corrente
nrAnni = year(now)-2000 
for i = 1 to nrAnni
	for j = 1 to 12
		Effetti (i,j) = 0
		Importi (i,j) = 0
	next
next	

APPCopen

APPCsend "M","STATARCHIVIAZIONEUFFICIO"
Do While Not APPCloop.atEnd  
	APPCrecv "Org","Ugc","DescUgc","Anno","Mese","Numero","Importo"
	NomeMese = Months(mese-1)
	Effetti(Anno-2000,Mese) = Effetti(Anno-2000,Mese) + Numero
	Importi(Anno-2000,Mese) = Importi(Anno-2000,Mese) + Importo
Loop

%>
<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="4">Totale Effetti Ricevuti</th>
	</tr>
	<!--col class="aC"><col class="fId"><col class="fDat"><col class="fId"><col class="fNum"><col class="fCur"><col class="fTxt"><col class="fCur"><col class="fCur"><col class="fCur"><col class="fCur">-->
	<tr class="hdr">
		<td>Data Archiviazione</td>
		<td>Numero Effetti</td>
		<td>Importo Effetti</td>
	</tr>
</thead>
<%
LastYear = -1
okTot = false
TotNumero = 0
TotImporto = 0
TotTotImporto = 0
TotTotNumero = 0
for i = 1 to nrAnni
	for j = 1 to 12
		if  (Effetti(i,j) > 0) or (Importi(i,j) > 0) then
			okTot = true
			okTotTot = true	
			LastYear = i
			NomeMese = Months(j-1)
			TotNumero = TotNumero + Effetti(i,j)
			TotImporto = TotImporto + Importi(i,j)
			TotTotImporto = TotTotImporto + Importi(i,j)
			TotTotNumero = TotTotNumero + Effetti(i,j)			
%>
		<tr>		
			<td align="right"><%=NomeMese%>&nbsp;<%=int(i + 2000)%></td>
			<td align="right"><%=SistemaMigliaia(Effetti(i,j))%></td>
			<td align="right"><%=SistemaCont(Importi(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		</tr>
<%
		end if
	next
	if (not LastYear = -1) and okTot then
%>
		<tr>		
			<td align="left" class="hdr">Totale Anno <%=int(LastYear+2000)%></td>
			<td align="right" class="hdr"><%=SistemaMigliaia(TotNumero)%></td>
			<td align="right" class="hdr"><%=SistemaCont(TotImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		</tr>	
	
<%	
		okTot = false
		TotNumero = 0
		TotImporto = 0
	end if	
next	
if okTotTot then
%>	
		<tr>		
			<td class="hdr aL btp">Totale</td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotTotImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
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




