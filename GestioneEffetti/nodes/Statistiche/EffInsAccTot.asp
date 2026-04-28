<%
'§:  id:10007 § cat:PAGE § help:1 § ver:1.0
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
<h2>EFFETTI INSOLUTI GIA' ACCREDITATI</h2>
<!--#include virtual="/components/alert.asp"-->
<br>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
Dim Effetti (99,12)
Dim Importi (99,12)
Dim EffettiInso (99,12)
Dim ImportiInso (99,12)
'tutte le statistiche hanno 99 anni di validità (fino al 2099)
'la preparazione degli array verrà effettuata solo per il 
'numero di anni che vanno dal 2000 a quello corrente
nrAnni = year(now)-2000 
for i = 1 to nrAnni
	for j = 1 to 12
		Effetti (i,j) = 0
		Importi (i,j) = 0
		EffettiInso (i,j) = 0
		ImportiInso (i,j) = 0
	next
next	

APPCopen

APPCsend "M","STATINSACCRUFFICIO"
Do While Not APPCloop.atEnd  
	APPCrecv "Org","Ugc","DescUgc","Anno","Mese","Numero","Importo","NumeroInso","ImportoInso"
	NomeMese = Months(mese-1)
	Effetti(Anno-2000,Mese) = Effetti(Anno-2000,Mese) + Numero
	Importi(Anno-2000,Mese) = Importi(Anno-2000,Mese) + Importo
	EffettiInso(Anno-2000,Mese) = EffettiInso(Anno-2000,Mese) + NumeroInso
	ImportiInso(Anno-2000,Mese) = ImportiInso(Anno-2000,Mese) + ImportoInso
Loop

%>
<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="7">Effetti insoluti già accreditati</th>
	</tr>
	<tr class="hdr">
		<td rowspan="2">Data<br>Registrazione</td>
		<td colspan="2">Effetti Insoluti</td>
		<td colspan="2">Effetti Accreditati</td>
		<td rowspan="2">%<br>Quantità</td>
		<td rowspan="2">%<br>Valore</td>
	</tr>
	<tr class="hdr">
		<!--<td rowspan="2">Data Presentazione</td>-->
		<td>Numero Effetti</td>
		<td>Importo Effetti</td>
		<td>Numero Effetti</td>
		<td>Importo Effetti</td>
		<!--<td rowspan="2">Data Presentazione</td>-->
		<!--<td rowspan="2">Data Presentazione</td>-->
	</tr>	
</thead>
<%
LastYear = -1
okTot = false
TotNumero = 0
TotImporto = 0
TotNumeroInso = 0
TotImportoInso = 0

TotTotImporto = 0
TotTotNumero = 0
TotTotImportoInso = 0
TotTotNumeroInso = 0

for i = 1 to nrAnni
	for j = 1 to 12
		if  (Effetti(i,j) > 0) or (Importi(i,j) > 0) then
			okTot = true
			okTotTot = true	
			LastYear = i
			NomeMese = Months(j-1)
			TotNumero = TotNumero + Effetti(i,j)
			TotImportoInso = TotImportoInso + ImportiInso(i,j)
			TotNumeroInso = TotNumeroInso + EffettiInso(i,j)
			TotImporto = TotImporto + Importi(i,j)
			TotTotImporto = TotTotImporto + Importi(i,j)
			TotTotNumero = TotTotNumero + Effetti(i,j)			
			TotTotImportoInso = TotTotImportoInso + ImportiInso(i,j)
			TotTotNumeroInso = TotTotNumeroInso + EffettiInso(i,j)				
%>
		<tr>		
			<td align="right"><%=NomeMese%>&nbsp;<%=int(i + 2000)%></td>
			<td align="right"><%=SistemaMigliaia(Effetti(i,j))%></td>
			<td align="right"><%=SistemaCont(Importi(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td align="right"><%=SistemaMigliaia(EffettiInso(i,j))%></td>
			<td align="right"><%=SistemaCont(ImportiInso(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			
			<td align="right"><%=int(1000*EffettiInso(i,j)/Effetti(i,j))/10%>&nbsp;%</td>						
			<td align="right"><%=int(1000*ImportiInso(i,j)/Importi(i,j))/10%>&nbsp;%</td>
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
			<td align="right" class="hdr"><%=SistemaMigliaia(TotNumeroInso)%></td>
			<td align="right" class="hdr"><%=SistemaCont(TotImportoInso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			
			<td align="right" class="hdr"><%=int(1000*TotNumeroInso/TotNumero)/10%>&nbsp;%</td>
			<td align="right" class="hdr"><%=int(1000*TotImportoInso/TotImporto)/10%>&nbsp;%</td>
		</tr>	
	
<%	
		okTot = false
		TotNumero = 0
		TotImporto = 0
		TotNumeroInso = 0
		TotImportoInso = 0
	end if	
next	
if okTotTot then
%>	
		<tr>		
			<td class="hdr aL btp">Totale</td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumero)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotTotImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
			<td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumeroInso)%></td>
			<td class="hdr aR btp"><%=SistemaCont(TotTotImportoInso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>			
			<td class="hdr aR btp"><%=int(1000*TotTotNumeroInso/TotTotNumero)/10%>&nbsp;%</td>
			<td class="hdr aR btp"><%=int(1000*TotTotImportoInso/TotTotImporto)/10%>&nbsp;%</td>			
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




