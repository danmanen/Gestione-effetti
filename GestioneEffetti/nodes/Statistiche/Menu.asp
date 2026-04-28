<%
'§:  id:10000 § cat:PAGE § help:1 § ver:1.0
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

<%
 ruolo = "UGC"

 if (int(Org) = 99 and int(IdUra) = 99) or spec = "DIR" then
  spec = "DIR"
  ruolo = "DIR"
  Org = 99
  IdUra = 99
 end if 
 
 if (int(Org) = 1 and int(IdUra) = 1) or spec = "INC" then
  spec = "INC"
  ruolo = "INC"
  Org = 1
  IdUra = 1  
 end if
%>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
<link rel="stylesheet" type="text/css" href="/effetti_style.css" media="print">
</head>
<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
<!--#include virtual="/components/alert.asp"-->
<center>
<h2>Statistiche</h2> 
</center>
<br>
<table class="lista">
 <col><col class="t"><col><col class="t"><col><col class="t"><col>
 <tr class="ttl"><th colspan="8" class="hdr aC">Statistiche</td></tr>
<% if ruolo = "UGC" then %>
 <tr>
  <td class="hdr">1</td>
  <td class="hdr">Effetti presentati</td>
  <!--<td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffPreRapPorTot.asp?id_User=<%=Id_User%>'" id=button1 name=button1></td>-->
  <td class="buttonbox"><strong><em>Dettaglio</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffPreRapPorDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>&RUOLOUGC=si'" id=button2 name=button2></td>
  <!--<td class="buttonbox" colspan="2">&nbsp;</td>-->
 </tr>
 <tr>
  <td class="hdr">2</td>
  <td class="hdr">Effetti richiamati e decurtati</td>
  <!--<td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffRicTot.asp?id_User=<%=Id_User%>'" id=button1 name=button1></td>-->
  <td class="buttonbox"><strong><em>Dettaglio</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffRicDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>&RUOLOUGC=si'" id=button2 name=button2></td>
  <!--<td class="buttonbox" colspan="2">&nbsp;</td>-->
 </tr>   
 <tr>
  <td class="hdr">3</td>
  <td class="hdr">Effetti resi</td>
  <!--<td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffResUgcTot.asp?id_User=<%=Id_User%>'" id=button1 name=button1></td>-->
  <td class="buttonbox"><strong><em>Dettaglio</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffResDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>&RUOLOUGC=si'" id=button2 name=button2></td>
  <!--<td class="buttonbox"><strong><em>Dettaglio per Data Scadenza</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffResDataTot.asp?id_User=<%=Id_User%>'" id=button2 name=button2></td>-->
 </tr>
 <tr>
  <td class="hdr">4</td>
  <td class="hdr">Effetti accreditati</td>
  <!--<td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffAccTot.asp?id_User=<%=Id_User%>'" id=button1 name=button1></td>-->
  <td class="buttonbox"><strong><em>Dettaglio</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffAccDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>&RUOLOUGC=si'" id=button2 name=button2></td>
  <!--<td class="buttonbox" colspan="2">&nbsp;</td>-->
 </tr>
 <tr>
  <td class="hdr">5</td>
  <td class="hdr">Effetti insoluti e protestati</td>
  <!--<td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffInsTot.asp?id_User=<%=Id_User%>'" id=button1 name=button1></td>-->
  <td class="buttonbox"><strong><em>Dettaglio</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffInsDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>&RUOLOUGC=si'" id=button2 name=button2></td>
  <!--<td class="buttonbox" colspan="2">&nbsp;</td>-->
 </tr>   
 <tr>
  <td class="hdr">6</td>
  <td class="hdr">Effetti stornati</td>
  <!--<td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffStoUgcTot.asp?id_User=<%=Id_User%>'" id=button1 name=button1></td>-->
  <td class="buttonbox"><strong><em>Dettaglio</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffStoDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>&RUOLOUGC=si'" id=button2 name=button2></td>
  <!--<td class="buttonbox"><strong><em>Dettaglio per Data Scadenza</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffStoDataTot.asp?id_User=<%=Id_User%>'" id=button2 name=button2></td>-->
 </tr>     
 <tr>
  <td class="hdr">7</td>
  <td class="hdr">Rapporto insoluti su presentazioni</td>
  <!--<td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='RapInsTot.asp?id_User=<%=Id_User%>'" id=button1 name=button1></td>-->
  <td class="buttonbox"><strong><em>Dettaglio</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='RapInsDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>&RUOLOUGC=si'" id=button2 name=button2></td>
  <!--<td class="buttonbox" colspan="2">&nbsp;</td>-->
 </tr>  
 <tr>
  <td class="hdr">8</td>
  <td class="hdr">Portafoglio ed esiti E/E</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='PorEsiEE.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <!--<td class="buttonbox" colspan="2">&nbsp;</td>-->
 </tr>  
<% end if %>

<% if ruolo = "INC" then %>
 <tr>
  <td class="hdr">1</td>
  <td class="hdr">Effetti ricevuti dalle UGC</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffRicUgcTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button3 name=button3></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffRicUgcDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button4 name=button4></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>
 <tr>
  <td class="hdr">2</td>
  <td class="hdr">Effetti caricati a portafoglio</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffCarPorTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffCarPorDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr> 
 <tr>
  <td class="hdr">3</td> 
  <td class="hdr">Effetti presentati rapportati al portafoglio</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffArcTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox" colspan="4">&nbsp;</td>
 </tr>
 <tr>
  <td class="hdr">4</td>
  <td class="hdr">Effetti presentati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffPreRapPorTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffPreRapPorDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>
 <tr>
  <td class="hdr">5</td>
  <td class="hdr">Effetti richiamati e decurtati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffRicTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffRicDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>   
 <tr>
  <td class="hdr">6</td>
  <td class="hdr">Effetti resi</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffResUgcTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffResDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox"><strong><em>Dettaglio per Data Scadenza</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffResDataTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
 </tr>
 <tr>
  <td class="hdr">7</td>
  <td class="hdr">Effetti accreditati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffAccTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffAccDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>
 <tr>
  <td class="hdr">8</td>
  <td class="hdr">Effetti insoluti e protestati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffInsTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffInsDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>   
 <tr>
  <td class="hdr">9</td>
  <td class="hdr">Effetti stornati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffStoUgcTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffStoDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox"><strong><em>Dettaglio per Data Scadenza</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffStoDataTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
 </tr>     
 <tr>
  <td class="hdr">10</td>
  <td class="hdr">Rapporto insoluti su presentazioni</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='RapInsTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='RapInsDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr> 
 <tr>
  <td class="hdr">11</td>
  <td class="hdr">Effetti insoluti già accreditati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffInsAccTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffInsAccDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr> 
 <tr>
  <td class="hdr">12</td>
  <td class="hdr">Tempo medio tra la scadenza dell'effetto e l'insoluto</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='MedScadIns.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox" colspan="4">&nbsp;</td>
 </tr> 
 <tr>
  <td class="hdr">13</td>
  <td class="hdr">Tempo medio tra l'accredito e l'insoluto</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='MedAccIns.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox" colspan="4">&nbsp;</td>
 </tr>
 <tr>
  <td class="hdr">14</td>
  <td class="hdr">Statistica libera</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='StatisticaLibera.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox" colspan="4">&nbsp;</td>
 </tr> 
 <tr>
  <td class="hdr">15</td>
  <td class="hdr">Insoluti su presentazioni per Data Inserimento</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='RapInsTotDataPred.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button5 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='RapInsDettDataPred.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button6 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>  
<% end if %> 

<% if ruolo = "DIR" then %>
 <tr>
  <td class="hdr">1</td>
  <td class="hdr">Effetti ricevuti dalle UGC</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffRicUgcTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button3 name=button3></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffRicUgcDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button4 name=button4></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>
 <tr>
  <td class="hdr">2</td>
  <td class="hdr">Effetti caricati a portafoglio</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffCarPorTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffCarPorDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr> 
 <tr>
  <td class="hdr">3</td> 
  <td class="hdr">Effetti presentati rapportati al portafoglio</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffArcTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffArcDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>
 <tr>
  <td class="hdr">4</td>
  <td class="hdr">Effetti presentati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffPreRapPorTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffPreRapPorDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>
 <tr>
  <td class="hdr">5</td>
  <td class="hdr">Effetti richiamati e decurtati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffRicTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffRicDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>   
 <tr>
  <td class="hdr">6</td>
  <td class="hdr">Effetti resi</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffResUgcTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffResDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox"><strong><em>Dettaglio per Data Scadenza</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffResDataTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
 </tr>
 <tr>
  <td class="hdr">7</td>
  <td class="hdr">Effetti accreditati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffAccTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffAccDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>
 <tr>
  <td class="hdr">8</td>
  <td class="hdr">Effetti insoluti e protestati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffInsTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffInsDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr>   
 <tr>
  <td class="hdr">9</td>
  <td class="hdr">Effetti stornati</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffStoUgcTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffStoDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox"><strong><em>Dettaglio per Data Scadenza</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='EffStoDataTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
 </tr>     
 <tr>
  <td class="hdr">10</td>
  <td class="hdr">Rapporto insoluti su presentazioni</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='RapInsTot.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox"><strong><em>Dettaglio per Ugc</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='RapInsDett.asp?id_User=<%=Id_User%>&IdUgc=<%=IdUra%>&Org=<%=Org%>&spec=<%=spec%>'" id=button2 name=button2></td>
  <td class="buttonbox" colspan="2">&nbsp;</td>
 </tr> 
 <tr>
  <td class="hdr">11</td>
  <td class="hdr">Portafoglio ed esiti E/E</td>
  <td class="buttonbox"><strong><em>Totali</em></strong></td>
  <td class="buttonbox"><input type="button" value="mostra" onclick="document.location.href='PorEsiEEDIR.asp?id_User=<%=Id_User%>&spec=<%=spec%>'" id=button1 name=button1></td>
  <td class="buttonbox" colspan="4">&nbsp;</td>
 </tr>
<% end if %>

</table> 
<!--#include virtual="/components/toolbox.asp"-->
</body>
</html>