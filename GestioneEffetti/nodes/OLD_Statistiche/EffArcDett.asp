<%
'§:  id:10003 § cat:PAGE § help:1 § ver:1.0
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
<h2>EFFETTI PRESENTATI RAPPORTATI AL PORTAFOGLIO</h2>
<!--#include virtual="/components/alert.asp"-->
<br>
<%

Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
'Il primo valore (10) dell'array a 3 dimensioni fa riferimento al numero massimo di UGC.
'Al 1/10/05 le UGC sono 7. Ce ne sono 3 in piu' per "comodità", dato che purtroppo in
'ASP classic NON è possibile usare una variabile per dimensionare un array e nemmeno assegnare
'ad una costante il valore di una variabile :( 

Dim Effetti (10,99,12)
Dim Importi (10,99,12)
Dim EffettiDist (10,99,12)
Dim ImportiDist (10,99,12)
Dim EffettiInPres (10,99,12)
Dim ImportiInPres (10,99,12)

for ij = 0 to 9
 for i = 1 to 99
  for j = 1 to 12
   Effetti (ij,i,j) = 0
   Importi (ij,i,j) = 0
   EffettiDist (ij,i,j) = 0
   ImportiDist (ij,i,j) = 0
   EffettiInPres (ij,i,j) = 0
   ImportiInPres (ij,i,j) = 0
  next
 next
next

APPCopen

APPCsend "M","GIVEUFFICI"
Do While Not APPCloop.atEnd  
 APPCrecv "UffOrg","UffId","UffDesc","UffSede"
 if UffId <> "970" then  'salta il servizio ESI
    Uffici = Uffici & UffOrg & "," & UffId & "," & UffDesc & ";"
 end if
Loop
if Len(uffici) > 0 then uffici = left(uffici,len(uffici)-1)
uffici = split(uffici,";")

APPCsend "M","STATEFFETTIARCHIVIATIUFFICIO"
Do While Not APPCloop.atEnd  
 APPCrecv "UGCorg","UGCid","Anno","Mese","Numero","Importo"
 NomeMese = Months(mese-1)

 checkUGC =  UGCorg & "," & UGCid
 actualID = -1
 for cnt = lbound(uffici) to ubound(uffici)
     ' response.write (left(uffici(cnt),7) = checkUGC) & " - uff=" &  left(uffici(cnt),7) & " - check= " &checkUGC & "<br>"
     if left(uffici(cnt),7) = checkUGC then
        actualID = cnt
     end if
 next

 Effetti(actualID,Anno-2000,Mese) = Effetti(actualID,Anno-2000,Mese) + Numero
 Importi(actualID,Anno-2000,Mese) = Importi(actualID,Anno-2000,Mese) + Importo
Loop

APPCsend "M","STATEFFETTIINPRESENTAZIONEUFFICIO"
Do While Not APPCloop.atEnd  
 APPCrecv "UGCorg","UGCid","Anno","Mese","NumeroInPres","ImportoInPres"
 NomeMese = Months(mese-1)

 checkUGC =  UGCorg & "," & UGCid
 actualID = -1
 for cnt = lbound(uffici) to ubound(uffici)
     if left(uffici(cnt),7) = checkUGC then
        actualID = cnt
     end if
 next

 EffettiInPres(actualID,Anno-2000,Mese) = EffettiInPres(actualID,Anno-2000,Mese) + NumeroInPres
 ImportiInPres(actualID,Anno-2000,Mese) = ImportiInPres(actualID,Anno-2000,Mese) + ImportoInPres
Loop

APPCsend "M","STATDISTINTEPRESENTAZIONEUFFICIO"
Do While Not APPCloop.atEnd  
 APPCrecv "UGCorg","UGCid","Anno","Mese","NumeroDist","ImportoDist"
 NomeMese = Months(mese-1)

 checkUGC =  UGCorg & "," & UGCid
 actualID = -1
 for cnt = lbound(uffici) to ubound(uffici)
     if left(uffici(cnt),7) = checkUGC then
        actualID = cnt
     end if
 next

 EffettiDist(actualID,Anno-2000,Mese) = EffettiDist(actualID,Anno-2000,Mese) + NumeroDist
 ImportiDist(actualID,Anno-2000,Mese) = ImportiDist(actualID,Anno-2000,Mese) + ImportoDist
Loop

'anticipo la chiusura dell'APPC, dato che non serve più da qui in avanti.
APPCclose

FOR UGC = lbound(uffici) to ubound(uffici)



%>
<table class="lista">
<thead>
 <tr class="ttl">
  <th colspan="7">Effetti Presentati Rapportati al Portafoglio</th>
 </tr>
<tr class="ttl">
  <th colspan="7">
  <% actualUGC = Split(uffici(UGC),",")
  RESPONSE.WRITE actualUGC(2) & " (" & actualUGC(0) & "/" & actualUGC(1) & ")"%>
  </th>
 </tr>
 <tr class="hdr">
  <td rowspan="2">Data di<br>riferimento</td>
  <td colspan="2">Effetti Archiviati</td>
  <td colspan="2">Effetti in Presentazione</td>  
  <td colspan="2">Effetti Presentati</td>
 </tr>
 <tr class="hdr">
  <td>Numero Effetti</td>
  <td>Importo Effetti</td>
  <td>Numero Effetti</td>
  <td>Importo Effetti</td>  
  <td>Numero Effetti</td>
  <td>Importo Effetti</td>  
 </tr>
</thead>
<%

LastYear = -1
okTot = false
okTotTot = false
TotNumero = 0
TotImporto = 0
TotNumeroDist = 0
TotImportoDist = 0
TotNumeroInPres = 0
TotImportoInPres = 0
TotTotImporto = 0
TotTotNumero = 0
TotTotImportoDist = 0
TotTotNumeroDist = 0
TotTotNumeroInPres = 0
TotTotImportoInPres = 0

for i = 1 to 99
 for j = 1 to 12
  if  (Effetti(UGC,i,j) > 0) or (Importi(UGC,i,j) > 0) or (EffettiDist(UGC,i,j) > 0) or (ImportiDist(UGC,i,j) > 0) or (EffettiInPres(UGC,i,j) > 0) or (ImportiInPres(UGC,i,j) > 0) then
   okTot = true
   okTotTot = true
   LastYear = i
   NomeMese = Months(j-1)
   TotNumero = TotNumero + Effetti(UGC,i,j)
   TotImporto = TotImporto + Importi(UGC,i,j)
   TotNumeroDist = TotNumeroDist + EffettiDist(UGC,i,j)
   TotImportoDist = TotImportoDist + ImportiDist(UGC,i,j)
   TotNumeroInPres = TotNumeroInPres + EffettiInPres(UGC,i,j)
   TotImportoInPres = TotImportoInPres + ImportiInPres(UGC,i,j)
   
   TotTotImporto = TotTotImporto + Importi(UGC,i,j)
   TotTotNumero = TotTotNumero + Effetti(UGC,i,j)
   TotTotImportoDist = TotTotImportoDist + ImportiDist(UGC,i,j)
   TotTotNumeroDist = TotTotNumeroDist + EffettiDist(UGC,i,j)
   TotTotNumeroInPres = TotTotNumeroInPres + EffettiInPres(UGC,i,j)
   TotTotImportoInPres = TotTotImportoInPres + ImportiInPres(UGC,i,j)
%>
  <tr>  
   <td align="right"><%=NomeMese%>&nbsp;<%=int(i + 2000)%></td>
   <td align="right"><%=SistemaMigliaia(Effetti(UGC,i,j))%></td>
   <td align="right"><%=SistemaCont(Importi(UGC,i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
   <td align="right"><%=SistemaMigliaia(EffettiInPres(UGC,i,j))%></td>
   <td align="right"><%=SistemaCont(ImportiInPres(UGC,i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
   <td align="right"><%=SistemaMigliaia(EffettiDist(UGC,i,j))%></td>
   <td align="right"><%=SistemaCont(ImportiDist(UGC,i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
  </tr>
<%
  end if
 next
 if (not LastYear = -1) and okTot then
%>
  <tr>  
   <td class="hdr aL btp">Totale Anno <%=int(LastYear+2000)%></td>
   <td class="hdr aR btp"><%=SistemaMigliaia(TotNumero)%></td>
   <td class="hdr aR btp"><%=SistemaCont(TotImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
   <td class="hdr aR btp"><%=SistemaMigliaia(TotNumeroInPres)%></td>
   <td class="hdr aR btp"><%=SistemaCont(TotImportoInPres,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
   <td class="hdr aR btp"><%=SistemaMigliaia(TotNumeroDist)%></td>
   <td class="hdr aR btp"><%=SistemaCont(TotImportoDist,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
  </tr> 
 
<% 
  okTot = false
  TotNumero = 0
  TotImporto = 0
  TotNumeroDist = 0
  TotImportoDist = 0
  TotNumeroInPres = 0
  TotImportoInPres = 0
 end if 
next 
if okTotTot then
%> 
  <tr>  
   <td class="hdr aL btp">Totale</td>
   <td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumero)%></td>
   <td class="hdr aR btp"><%=SistemaCont(TotTotImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
   <td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumeroInPres)%></td>
   <td class="hdr aR btp"><%=SistemaCont(TotTotImportoInPres,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>   
   <td class="hdr aR btp"><%=SistemaMigliaia(TotTotNumeroDist)%></td>
   <td class="hdr aR btp"><%=SistemaCont(TotTotImportoDist,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>   
  </tr>
<%  
end if  
%>
</table><BR><BR>
<%
NEXT
%>
</center>
<% ReturnUrl = "Menu.asp?IdUgc=" & IdUgc & "&IdUra=" & IdUgc & "&Org=" & Org & "&Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>