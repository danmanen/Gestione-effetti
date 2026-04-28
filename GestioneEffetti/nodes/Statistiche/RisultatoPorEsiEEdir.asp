<%
'§:  id:10034 § cat:PAGE § help:1 § ver:1.0
'*********************************************************************
'*********************************************************************
%>
<% Response.Expires = -1 %>

<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>

<%
parametri = Split(UGC,"/")
Org = parametri(0)
IdUgc = parametri(1)
%>

<% if idEE = "TUTTI" then Response.Redirect("RisultatoPorEsiAllEEdir.asp?IdEE=" & idEE & "&Org=" & Org & "&idUgc=" & idUgc & "&ImportoMin=" & ImportoMin & "&ImportoMax=" & ImportoMax & "&Id_User=" & Id_User & "&IdUra=" & IdUra) %>
<% If Not ValidateUser Then RedirectLogin %>

<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
<link rel="stylesheet" type="text/css" href="/effetti_style.css" media="print">
</head>

<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
<center>
<h2>PORTAFOGLIO ED ESITI E/E</h2>
<!--#include virtual="/components/alert.asp"-->
<br>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
Dim Importi (99,12)
Dim Num (99,12)
Dim NumNeg (99,12)
Dim NumPro (99,12)
Dim NumPos (99,12)
Dim TotNum (99)
Dim TotImporto (99)
Dim TotNumNeg (99)
Dim TotNumPro (99)
Dim TotNumPos (99)
Dim Perc (12)
'tutte le statistiche hanno 99 anni di validità (fino al 2099)
'la preparazione degli array verrà effettuata solo per il 
'numero di anni che vanno dal 2000 a quello corrente
nrAnni = year(now)-2000 
for i = 1 to nrAnni
	for j = 1 to 12
		Num (i,j) = 0
		NumNeg (i,j) = 0
		NumPro (i,j) = 0
		NumPos (i,j) = 0
		Importi (i,j) = 0
	next
	TotNum (i) = 0
	TotImporto (i) = 0
	TotNumNeg (i) = 0
	TotNumPro (i) = 0
	TotNumPos (i) = 0
next

APPCopen
APPCsend "M","STATEFFETTIE/EURA",Org,IdUgc,idEE,ImportoAS400(ImportoMin,"EUR"),ImportoAS400(ImportoMax,"EUR")

vuota = true
Do While Not APPCloop.atEnd  
	vuota = false
	APPCrecv "Anno","Mese","Numero","Importo","NumeroNeg","NumeroPro","NumeroPos"
		
	Importi(Anno-2000,Mese) = Importi(Anno-2000,Mese) + Importo
	Num(Anno-2000,Mese) = Num(Anno-2000,Mese) + Numero
	NumNeg(Anno-2000,Mese) = NumNeg(Anno-2000,Mese) + NumeroNeg
	NumPro(Anno-2000,Mese) = NumPro(Anno-2000,Mese) + NumeroPro
	NumPos(Anno-2000,Mese) = NumPos(Anno-2000,Mese) + NumeroPos
	TotNum(Anno-2000) = TotNum(Anno-2000) + Numero
	TotImporto(Anno-2000) = TotImporto(Anno-2000) + Importo
	TotNumNeg(Anno-2000) = TotNumNeg(Anno-2000) + NumeroNeg
	TotNumPro(Anno-2000) = TotNumPro(Anno-2000) + NumeroPro
	TotNumPos(Anno-2000) = TotNumPos(Anno-2000) + NumeroPos
Loop

' per ogni anno
for i = 1 to nrAnni
	Tabella = false
		
	' se almeno un mese ha qualcosa
	for j = 1 to 12
		if Num(i,j) > 0 then Tabella = true
	next		

	if tabella then
		
	if cint(idEE)>0 then
		APPCsend "S","GIVERAGIONESOCIALE",idEE
		APPCrecv "RagioneSociale"
	else
		RagioneSociale="***Non Disponibile***"
	end if
		
%>	
<!-- Tabella -->
<table class="riepilogo bdx" width="100%">
<col class="t"><col class="hdr"><col><col><col><col><col><col><col><col><col><col><col><col>
<thead>
	<tr>
		<th colspan="14"><%=RagioneSociale%>&nbsp;&nbsp;&nbsp;<%=i+2000%></th>
	</tr>
	<tr>
		<th width="9%">&nbsp;</th>
		<th width="7%">Totali</th>
		<th width="7%">Gen</th>
		<th width="7%">Feb</th>
		<th width="7%">Mar</th>
		<th width="7%">Apr</th>
		<th width="7%">Mag</th>
		<th width="7%">Giu</th>
		<th width="7%">Lug</th>
		<th width="7%">Ago</th>
		<th width="7%">Set</th>
		<th width="7%">Ott</th>
		<th width="7%">Nov</th>
		<th width="7%">Dic</th>
	</tr>
</thead>	
	<tr>
		<td align="left">Quantità</td>
		<td align="right"><%=SistemaMigliaia(TotNum(i))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,1))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,2))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,3))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,4))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,5))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,6))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,7))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,8))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,9))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,10))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,11))%></td>
		<td align="right"><%=SistemaMigliaia(Num(i,12))%></td>
	</tr>
	<tr>
		<td align="left">Valore ( <%=OutDiv("EUR")%> )</td>
		<td align="right"><%=Sistemacont(TotImporto(i),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,1),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,2),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,3),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,4),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,5),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,6),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,7),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,8),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,9),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,10),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,11),"EUR")%></td>
		<td align="right"><%=SistemaCont(Importi(i,12),"EUR")%></td>
	</tr>
<%	
			for j = 1 to 12
				if Num(i,j) = 0 then
					Perc(j) = "--"
				else
					Perc(j) = cstr(int(1000*NumNeg(i,j)/Num(i,j))/10) & " %"
				end if
			next	
%>	
	<tr>
		<td align="left">% Negatività</td>
		<td align="right"><%=(int(1000*TotNumNeg(i)/TotNum(i)))/10%>&nbsp;%</td>
		<td align="right"><%=Perc(1)%></td>
		<td align="right"><%=Perc(2)%></td>
		<td align="right"><%=Perc(3)%></td>
		<td align="right"><%=Perc(4)%></td>
		<td align="right"><%=Perc(5)%></td>
		<td align="right"><%=Perc(6)%></td>
		<td align="right"><%=Perc(7)%></td>
		<td align="right"><%=Perc(8)%></td>
		<td align="right"><%=Perc(9)%></td>
		<td align="right"><%=Perc(10)%></td>
		<td align="right"><%=Perc(11)%></td>
		<td align="right"><%=Perc(12)%></td>
	</tr>
<%	
			for j = 1 to 12
				if Num(i,j) = 0 then
					Perc(j) = "--"
				else
					Perc(j) = cstr(int(1000*NumPro(i,j)/Num(i,j))/10) & " %"
				end if
			next	
%>		
	<tr>
		<td align="left">% Protestati</td>
		<td align="right"><%=(int(1000*TotNumPro(i)/TotNum(i)))/10%>&nbsp;%</td>
		<td align="right"><%=Perc(1)%></td>
		<td align="right"><%=Perc(2)%></td>
		<td align="right"><%=Perc(3)%></td>
		<td align="right"><%=Perc(4)%></td>
		<td align="right"><%=Perc(5)%></td>
		<td align="right"><%=Perc(6)%></td>
		<td align="right"><%=Perc(7)%></td>
		<td align="right"><%=Perc(8)%></td>
		<td align="right"><%=Perc(9)%></td>
		<td align="right"><%=Perc(10)%></td>
		<td align="right"><%=Perc(11)%></td>
		<td align="right"><%=Perc(12)%></td>										
	</tr>	
<%	
			for j = 1 to 12
				if Num(i,j) = 0 then
					Perc(j) = "--"
				else
					Perc(j) = cstr(int(1000*NumPos(i,j)/Num(i,j))/10) & " %"
				end if
			next	
%>		
	<tr>
		<td align="left">% Positività</td>
		<td align="right"><%=(int(1000*TotNumPos(i)/TotNum(i)))/10%>&nbsp;%</td>
		<td align="right"><%=Perc(1)%></td>
		<td align="right"><%=Perc(2)%></td>
		<td align="right"><%=Perc(3)%></td>
		<td align="right"><%=Perc(4)%></td>
		<td align="right"><%=Perc(5)%></td>
		<td align="right"><%=Perc(6)%></td>
		<td align="right"><%=Perc(7)%></td>
		<td align="right"><%=Perc(8)%></td>
		<td align="right"><%=Perc(9)%></td>
		<td align="right"><%=Perc(10)%></td>
		<td align="right"><%=Perc(11)%></td>
		<td align="right"><%=Perc(12)%></td>						
	</tr>	
<table>
<br>
<!-- Fine Tabella -->
	
<%	
	end if
next
APPCclose
if vuota then
%>
<center><h3>Nessun effetto presente per i parametri specificati</h3></center>
<%
end if
%>
<% ReturnUrl = "PorEsiEEdir.asp?Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>