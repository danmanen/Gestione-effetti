<%
'§:  id:159 § cat:PAGE § help:1 § ver:1.6 
'*********************************************************************
' GIVEDISTINTA                S  06  01  20010907
' GIVEEFFETTIINDISTINTAPROG   M  01  01  20010219
' EXISTABICAB                 S  06  01  20011022
' GIVESPORTELLOBCA            S  06  01  20011022
'*********************************************************************
' Id_User | Org | IdUra | IdDist |
'*********************************************************************
' NODE: DIST_PRES_REPORT |
'*********************************************************************
%>
<% Response.Expires = -1 %>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<% Server.ScriptTimeOut = gLongTimeout %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script src="/lib/lib_script_common.js" DEFER ></script>
<!--#include virtual="/components/selbox.asp"-->
<body>
<%
ImportPackedVars IdDist, Array("Anno","Numero"), "|"

APPCopen
%>
<%'---------------------------------------- s: DATI DISTINTA --------------------------------%>
<%
APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv "dTipo","dStato","dOrg","dIdUra","dOrgDest","dIdUraDest",_
         "dAddPred","dDataPred","dDataInvio","dAddRic","dDataRic","dDataArch",_
         "dABI","dCAB","dConto",_
         "dNumAllegati","dImportoAlleg","dDivisa",_
         "dTotSpeseBanc","dTotProtesto","dTotCommiss","dTotSpesePostali",null,"Riferimento","SpesePres"

DBopen
ddecStato = Decodifica(dStato,"DISTstato")
ddecTipo  = Decodifica(dTipo,"DISTtipo")

dBancaDesc = GetNomeBanca(dABI,dCAB,"Descrizione banca non disponibile")
%>
<h2>Dettaglio distinta Presentazione</h2> 
<!--<% If CStr(dDataPred) >= "20020218" Then %>-->
<!--<h2>Senza Spese</h2>-->
<!--<% End If %>--><h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h4>
<br>
<table class="riepilogo">
	<col class="t"><col><col class="t"><col>
	<th colspan="8">Dati Distinta</th>
	<tr>
		<td nowrap>Numero Allegati</td>
		<td nowrap class="aR"><%=Int(dNumAllegati)%></td>
		<td nowrap>Data Stampa</td>
		<td nowrap class="aC"><%=Date()%></td>
	</tr>
	<tr>
		<td nowrap>Totale Allegati</td>
		<td nowrap class="aR"><%=SistemaCont(dImportoAlleg,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
		<td nowrap>Data Ricezione</td>
		<td nowrap>&nbsp;</td>
	</tr>
	<% If dDivisa = "LIT" Then 
		dImportoAllegE = Round(Int(dImportoAlleg) / 1936.27)
	%>
	<tr>
		<td nowrap>Euro</td>
		<td nowrap class="aR"><%=SistemaCont(dImportoAllegE,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td nowrap>&nbsp;</td>
		<td nowrap>&nbsp;</td>
	</tr>
	<% End If %>
	<tr>
		<td nowrap>Banca presentazione</td>
		<td nowrap colspan="3"><%=dBancaDesc%></td>
	</tr>
	<tr>
		<td nowrap>ABI / CAB</td>
		<td nowrap><%=dABI%> / <%=dCAB%></td>
		<td nowrap>Conto</td>
		<td><%=dConto%></td>
	</tr>
	<tr>
		<td nowrap>Rif. bancario</td>
		<%if int(Riferimento) = 0 then %>
			<td nowrap colspan="3">&nbsp;</td>
		<%else%>			<td nowrap colspan="3"><%=Riferimento%></td>
		<%end if%>
	</tr>
</table>
<%'---------------------------------------- e: DATI DISTINTA --------------------------------%>
<br>
<%'---------------------------------------- s: LISTA EFFETTI --------------------------------%>
<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="10" id="titles">Effetti in distinta</th>
	</tr>
	<col class="fId"><col class="fTxt"><col class="fCur">
	<col class="fDat"><col class="fTxt">
	<tr class="hdr">
		<td nowrap>Effetto</td>
		<td nowrap>Trassato</td>
		<td nowrap>Importo</td>
		<td nowrap>Data Scad.</td>
		<td nowrap>Banca</td>
	</tr>
</thead>			
<% 
APPCsend "M","GIVEEFFETTIINDISTINTAPROG", Anno,Numero
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd 
		APPCrecv "eOrgVal","eIdUraVal","eIdTrass","eCognomeTrass","eNomeTrass",_
			"eOrg","eTPro","eIdC","eIdV","eDivisa","eImporto",_
			"eABI","eCAB","eDataEmiss","eDataScad","eDataPres","eStato",_
			"eStatoInc","eImpCommiss","eImpSpeseIns","eImpSpesePro","eImpSpeseRich",_
			"NomeUfficioVal","eCausaleRic","eDataRic","eNomeBanca","ProgPrec"
		%>
		<tr>
			<td nowrap><%=eIdC%>&nbsp;<%=eIdV%></td>
			<td nowrap><%=eCognomeTrass & " " & eNomeTrass%></td>
			<td nowrap><%=SistemaCont(eImporto,eDivisa)%>&nbsp;<%=OutDiv(eDivisa)%></td>
			<td nowrap><%=SistemaData(eDataScad)%></td>
			<td nowrap><%=eABI%> / <%=eCAB%>&nbsp;<%=eNomeBanca%></td>
		</tr>
		<%
	Loop
End If
%>
</table>
<%'---------------------------------------- e: LISTA EFFETTI --------------------------------%>
<%
DBclose
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>








