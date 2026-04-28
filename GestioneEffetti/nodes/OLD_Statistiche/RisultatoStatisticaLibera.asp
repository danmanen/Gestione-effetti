<%
'§:  id:10036 § cat:PAGE § help:1 § ver:1.0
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
<h2>STATISTICA LIBERA</h2>
<!--#include virtual="/components/alert.asp"-->
<br>
<h3 id="waitalert">creazione del file in corso, si prega di attendere...</h3>
<%
Months = Array("Gen","Feb","Mar","Apr","Mag","Giu","Lug","Ago","Set","Ott","Nov","Dic")
' *** PATH del FILE ***
'okkio al nome
URLPath = "/tmp/StatisticaLibera/" & "StatisticaLibera" & "_" & day(dataInizio) & "-" & month(DataInizio) & "-" & year(dataInizio) & "_" & day(dataFine) & "-" & month(DataFine) & "-" & year(dataFine) & ".txt"
PathFile = Server.MapPath(UrlPath)
' *** VIENE CREATO IL FILE ***
Set fso = CreateObject("Scripting.FileSystemObject")
Set fStream = fso.CreateTextFile(PathFile, True)
'Response.Write(DataAs400(Datafine))
'Response.End

DBopen
APPCopen

APPCsend "M","GIVECARICOEFFETTI",DataAs400(DataInizio),DataAs400(Datafine)
Do While Not APPCloop.atEnd  
	APPCrecv "Contratto","Trassato","ImportoEffetto","DivisaEffetto","DataCarico","DataScadenza","DataPresentazione","StatoEffetto","StatoIncasso","DataStorno","DataAccredito","DivisaSpese","SpeseRichiamo","SpeseProtesto","SpeseInsoluto","Commissioni","Ufficio"
	
	fStream.Writeline(Contratto & "|" & Trassato & "|" & SistemaCont(ImportoEffetto,DivisaEffetto) & "|" & DivisaEffetto & "|" & SistemaData(DataCarico) & "|" & SistemaData(DataScadenza) & "|" & SistemaData(DataPresentazione) & "|" & Decodifica(StatoEffetto,"EFFStato") & "|" & Decodifica(StatoIncasso,"EFFStatoInc") & "|" & SistemaData(DataStorno) & "|" & SistemaData(DataAccredito) & "|" & DivisaSpese & "|" & SistemaCont(SpeseRichiamo,DivisaSpese) & "|" & SistemaCont(SpeseProtesto,DivisaSpese) & "|" & SistemaCont(SpeseInsoluto,DivisaSpese) & "|" & SistemaCont(Commissioni,DivisaSpese) & "|" & Ufficio)
	
	'Response.Write(Contratto & "|" & Trassato & "|" & SistemaCont(ImportoEffetto,DivisaEffetto) & "|" & DivisaEffetto & "|" & SistemaData(DataCarico) & "|" & SistemaData(DataScadenza) & "|" & SistemaData(DataPresentazione) & "|" & Decodifica(StatoEffetto,"EFFStato") & "|" & Decodifica(StatoIncasso,"EFFStatoInc") & "|" & SistemaData(DataStorno) & "|" & SistemaData(DataAccredito) & "|" & DivisaSpese & "|" & SistemaCont(SpeseRichiamo,DivisaSpese) & "|" & SistemaCont(SpeseProtesto,DivisaSpese) & "|" & SistemaCont(SpeseInsoluto,DivisaSpese) & "|" & SistemaCont(Commissioni,DivisaSpese) & "|" & Ufficio)
	'Response.Write("<br>")
	'Response.Write("<br>")
	'Response.Write("<br>")
Loop

fStream.Close
%>
<script> 
	waitalert.style.display = "none";
</script>

<h3 align=center>
	<a href="<%=URLPath%>">
	<img src=/images/file.gif alt="Download File" align=middle border=0>
	<i><b>DOWNLOAD DEL FILE</b></i>
	<img src=/images/file.gif alt="Download File" align=middle border=0>
	</a>
</h3>
<p><br>
<center>
<i>Per salvare il file con la Statistica Libera, usare il tasto destro del mouse  e scegliere "Salva oggetto con nome ..." ("Save Target As ...")</i>


<%
' vedere \\misiws01\wwwroot\recupero_test\Nodes\SituazioneAffidamenti\content\situazione_inc.asp
APPCclose
%>
<% ReturnUrl = "StatisticaLibera.asp?IdUgc=" & IdUgc & "&IdUra=" & IdUgc & "&Org=" & Org & "&Id_User=" & Id_User & "&spec=" & spec%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




