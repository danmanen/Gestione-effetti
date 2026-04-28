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

Dim Effetti (99,12)
Dim Importi (99,12)
Dim EffettiDist (99,12)
Dim ImportiDist (99,12)
Dim EffettiInPres (99,12)
Dim ImportiInPres (99,12)

for i = 1 to 99
 for j = 1 to 12
  Effetti (i,j) = 0
  Importi (i,j) = 0
  EffettiDist (i,j) = 0
  ImportiDist (i,j) = 0
  EffettiInPres (i,j) = 0
  ImportiInPres (i,j) = 0
 next
next

APPCopen

APPCsend "M","STATDISTINTEPRESENTAZIONE"
Do While Not APPCloop.atEnd  
 APPCrecv "Anno","Mese","NumeroDist","ImportoDist"
 NomeMese = Months(mese-1)
 EffettiDist(Anno-2000,Mese) = EffettiDist(Anno-2000,Mese) + NumeroDist
 ImportiDist(Anno-2000,Mese) = ImportiDist(Anno-2000,Mese) + ImportoDist
Loop

APPCsend "M","STATEFFETTIARCHIVIATI"
Do While Not APPCloop.atEnd  
 APPCrecv "Anno","Mese","Numero","Importo"
 NomeMese = Months(mese-1)
 Effetti(Anno-2000,Mese) = Effetti(Anno-2000,Mese) + Numero
 Importi(Anno-2000,Mese) = Importi(Anno-2000,Mese) + Importo
Loop

APPCsend "M","STATEFFETTIINPRESENTAZIONE"
Do While Not APPCloop.atEnd  
 APPCrecv "Anno","Mese","NumeroInPres","ImportoInPres"
 NomeMese = Months(mese-1)
 EffettiInPres(Anno-2000,Mese) = EffettiInPres(Anno-2000,Mese) + NumeroInPres
 ImportiInPres(Anno-2000,Mese) = ImportiInPres(Anno-2000,Mese) + ImportoInPres
Loop

%>
<table class="lista">
<thead>
 <tr class="ttl">
  <th colspan="7">Effetti Presentati Rapportati al Portafoglio</th>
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
  if  (Effetti(i,j) > 0) or (Importi(i,j) > 0) or (EffettiDist(i,j) > 0) or (ImportiDist(i,j) > 0) or (EffettiInPres(i,j) > 0) or (ImportiInPres(i,j) > 0) then
   okTot = true
   okTotTot = true
   LastYear = i
   NomeMese = Months(j-1)
   TotNumero = TotNumero + Effetti(i,j)
   TotImporto = TotImporto + Importi(i,j)
   TotNumeroDist = TotNumeroDist + EffettiDist(i,j)
   TotImportoDist = TotImportoDist + ImportiDist(i,j)
   TotNumeroInPres = TotNumeroInPres + EffettiInPres(i,j)
   TotImportoInPres = TotImportoInPres + ImportiInPres(i,j)
   
   TotTotImporto = TotTotImporto + Importi(i,j)
   TotTotNumero = TotTotNumero + Effetti(i,j)
   TotTotImportoDist = TotTotImportoDist + ImportiDist(i,j)
   TotTotNumeroDist = TotTotNumeroDist + EffettiDist(i,j)
   TotTotNumeroInPres = TotTotNumeroInPres + EffettiInPres(i,j)
   TotTotImportoInPres = TotTotImportoInPres + ImportiInPres(i,j)
%>
  <tr>  
   <td align="right"><%=NomeMese%>&nbsp;<%=int(i + 2000)%></td>
   <td align="right"><%=SistemaMigliaia(Effetti(i,j))%></td>
   <td align="right"><%=SistemaCont(Importi(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
   <td align="right"><%=SistemaMigliaia(EffettiInPres(i,j))%></td>
   <td align="right"><%=SistemaCont(ImportiInPres(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
   <td align="right"><%=SistemaMigliaia(EffettiDist(i,j))%></td>
   <td align="right"><%=SistemaCont(ImportiDist(i,j),"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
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
</table> 
</center>
<%
APPCclose
%>
<% ReturnUrl = "Menu.asp?IdUgc=" & IdUgc & "&IdUra=" & IdUgc & "&Org=" & Org & "&Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




