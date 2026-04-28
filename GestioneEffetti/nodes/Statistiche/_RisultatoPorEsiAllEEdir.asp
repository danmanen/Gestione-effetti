<%
response.buffer = true
'§:  id:10030 § cat:PAGE § help:1 § ver:1.0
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
<h2>PORTAFOGLIO ED ESITI E/E</h2>
<!--#include virtual="/components/alert.asp"-->
<br>

<%
const maxIndexArrays = 240

Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
Dim Importi (99,12,240)
Dim Num (99,12,240)
Dim NumNeg (99,12,240)
Dim NumPro (99,12,240)
Dim NumPos (99,12,240)
Dim TotNum (99,240)
Dim TotImporto (99,240)
Dim TotNumNeg (99,240)
Dim TotNumPro (99,240)
Dim TotNumPos (99,240)
Dim Perc (12)
Dim Ente (240)
'tutte le statistiche hanno 99 anni di validità (fino al 2099)
'la preparazione degli array verrà effettuata solo per il 
'numero di anni che vanno dal 2000 a quello corrente
nrAnni = year(now)-2000 
for k = 1 to maxIndexArrays
	for i = 1 to nrAnni
		for j = 1 to 12
			Num (i,j,k) = 0
			NumNeg (i,j,k) = 0
			NumPro (i,j,k) = 0
			NumPos (i,j,k) = 0	
			Importi (i,j,k) = 0
		next
		TotNum (i,k) = 0
		TotImporto (i,k) = 0
		TotNumNeg (i,k) = 0
		TotNumPro (i,k) = 0
		TotNumPos (i,k) = 0
		Ente (k) = 0
	next
next	

Ente (0) = 0
'for k = 0 to maxIndexArrays
'	response.write k & " - " & Ente (k) & "<br>"
'next	
'response.end



APPCopen
APPCsend "M","STATEFFETTIALLE/EURA",Org,IdUgc,ImportoAS400(ImportoMin,"EUR"),ImportoAS400(ImportoMax,"EUR")
vuota = true

indice = 0
Do While Not APPCloop.atEnd  
	vuota = false
	APPCrecv "idEE","RagioneSociale","Anno","Mese","Numero","Importo","NumeroNeg","NumeroPro","NumeroPos"
	
	if not Ente (indice) = idEE then
		indice = indice + 1
		'response.write "idee = " & idEE & " indice = " & indice & "<br>":response.flush
		Ente (indice) = idEE
	end if	
		
	Importi(Anno-2000,Mese,idEE) = Importi(Anno-2000,Mese,idEE) + Importo
	Num(Anno-2000,Mese,idEE) = Num(Anno-2000,Mese,idEE) + Numero
	NumNeg(Anno-2000,Mese,idEE) = NumNeg(Anno-2000,Mese,idEE) + NumeroNeg
	NumPro(Anno-2000,Mese,idEE) = NumPro(Anno-2000,Mese,idEE) + NumeroPro
	NumPos(Anno-2000,Mese,idEE) = NumPos(Anno-2000,Mese,idEE) + NumeroPos
	TotNum(Anno-2000,idEE) = TotNum(Anno-2000,idEE) + Numero
	TotImporto(Anno-2000,idEE) = TotImporto(Anno-2000,idEE) + Importo
	TotNumNeg(Anno-2000,idEE) = TotNumNeg(Anno-2000,idEE) + NumeroNeg
	TotNumPro(Anno-2000,idEE) = TotNumPro(Anno-2000,idEE) + NumeroPro
	TotNumPos(Anno-2000,idEE) = TotNumPos(Anno-2000,idEE) + NumeroPos
Loop

' per ogni anno
for z = 0 to indice
	k = Ente(z)

	for i = 1 to nrAnni
		Tabella = false
			
		' se almeno un mese ha qualcosa
		for j = 1 to 12
			if Num(i,j,k) > 0 then Tabella = true
		next		

		if tabella then
		
		if cint(k)>0 then
			APPCsend "S","GIVERAGIONESOCIALE",k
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
			<td align="right"><%=SistemaMigliaia(TotNum(i,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,1,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,2,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,3,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,4,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,5,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,6,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,7,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,8,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,9,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,10,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,11,k))%></td>
			<td align="right"><%=SistemaMigliaia(Num(i,12,k))%></td>
		</tr>
		<tr>
			<td align="left">Valore ( <%=OutDiv("EUR")%> )</td>
			<td align="right"><%=Sistemacont(TotImporto(i,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,1,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,2,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,3,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,4,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,5,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,6,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,7,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,8,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,9,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,10,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,11,k),"EUR")%></td>
			<td align="right"><%=SistemaCont(Importi(i,12,k),"EUR")%></td>
		</tr>
	<%	
				for j = 1 to 12
					if Num(i,j,k) = 0 then
						Perc(j) = "--"
					else
						Perc(j) = cstr(int(1000*NumNeg(i,j,k)/Num(i,j,k))/10) & " %"
					end if
				next	
	%>	
		<tr>
			<td align="left">% Negatività</td>
			<td align="right"><%=(int(1000*TotNumNeg(i,k)/TotNum(i,k)))/10%>&nbsp;%</td>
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
					if Num(i,j,k) = 0 then
						Perc(j) = "--"
					else
						Perc(j) = cstr(int(1000*NumPro(i,j,k)/Num(i,j,k))/10) & " %"
					end if
				next	
	%>		
		<tr>
			<td align="left">% Protestati</td>
			<td align="right"><%=(int(1000*TotNumPro(i,k)/TotNum(i,k)))/10%>&nbsp;%</td>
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
					if Num(i,j,k) = 0 then
						Perc(j) = "--"
					else
						Perc(j) = cstr(int(1000*NumPos(i,j,k)/Num(i,j,k))/10) & " %"
					end if
				next	
	%>		
		<tr>
			<td align="left">% Positività</td>
			<td align="right"><%=(int(1000*TotNumPos(i,k)/TotNum(i,k)))/10%>&nbsp;%</td>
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