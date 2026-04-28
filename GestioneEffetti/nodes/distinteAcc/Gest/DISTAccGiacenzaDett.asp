<% Response.Expires = -1 %>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_DB_NSR.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% 
ImportGetPostVars 
If Not ValidateUser Then RedirectLogin 
	
DBopen
NSR_DBopen
APPCopen 
	
if IdDist <> "new" then
	'recupera id distinta
	ImportPackedVars IdDist, Array("Anno","Numero"), "|"
	'carica l'attuale q.tà di effetti in distinta per sisetmare il controllo JavaScript
	APPCsend "S","GIVEDISTINTA", Anno,Numero
	APPCrecv "dTipo","dStato","dOrg","dIdUra","dOrgDest","dIdUraDest", _
         "dAddPred","dDataPred","dDataInvio","dAddRic","dDataRic","dDataArchiv", _
         "dABI","dCAB","dConto", _
         "dNumAlleg","dImportoAlleg","dDivisa", _
         "dTotSpeseBanca","dTotProtesto","dTotCommiss","dTotSpesePosta"
	dNumAlleg = int(dNumAlleg)
else
	dNumAlleg = 0
end if %>
<html>
<head>
    <link rel="stylesheet" type="text/css" href="/effetti_style.css">

    <script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>
    <script>keys = ["bDel","bNew","bSend","bTake"];</script>
    <script DEFER >
	    function hideGroup(group) { for (i=0;i<group.length;i++) sDisp(a(group[i]),false); }
	    function showOne(id) { hideGroup(boxes);	sDisp(a(id),true); }
     
	    function updKeys(e) {
		    hideGroup(keys);
		    switch (e.stato) {
		    case "A": sDisp(a("bDel"),true); if (e.bruc!="S") sDisp(a("bSend"),true); 
		    case "C": 
		    default : sDisp(a("bNew"),true); break;
		    case "H": sDisp(a("bTake"),true);
		    }		
	    }

	    function postDist(mode) {
		    f = a("fDist");
		    if (mode=="S") {		
			    n = newEl("INPUT", { type:"hidden", name:"DatiUraDest", value:"<%=Join(Array(Org,IdUra),"|")%>" }  );                                                   
			    f.appendChild(n);
			    f.action = "DISTAccInvia_xt.asp";
		    }
		    else {
			    f.action="/nodes/xt_nodeEnter.asp?<%=PackIdInfoNodes%>&TO__=DIST_SET_IN_PREPARAZIONE";
			    radioSel(a("IdDist")).name = "FW__listDist";		
		    }
		    f.submit();
	    }      
    	
    </script>
    <script language="JScript">
	    function selbox(mode,group) {
		    if (typeof(group)=="undefined") return;
		    if (typeof(group.length)=="undefined")
		    {
			    if (group.type=="checkbox") {
				    if (mode=="a") { group.checked = true; }
				    if (mode=="n") { group.checked = false; }
				    if (mode=="i") { group.checked = (group.checked) ? false : true; }
			    }
		    }
		    else
		    {
			    for (i=0;i<group.length;i++) {
				    e = group[i];
				    if (e.type=="checkbox") {
					    if (mode=="a") { e.checked = true; continue; }
					    if (mode=="n") { e.checked = false; continue; }
					    e.checked = (e.checked) ? false : true; 
				    }
			    }
		    }
	    } 
    function checkSelection()
    {
	    var preesistenti = <%=dNumAlleg%>;
	    // iMaxEffDistAcc è settato in "lib_globals.asp"	
        var maxEffetti = <%=iMaxEffDistAcc%>;
	    var limite = true;
	    var ceccati = 0; var totale = 0;
	    var dati = document.forms[0].itemID;
	    if (typeof(dati.length) == 'undefined') 
	    {
		    if(dati.checked == true) 
		    {
			    var dato = parseInt(document.forms[0].qta_0.value);
			    limite = ((preesistenti+dato) <= maxEffetti?true:false);
			    ceccati = 1;
		    } 
	    } else {	
		    for(n=0; n < dati.length; n++) 
		    {
			    if (dati[n].checked)
			    {
				    var dato = parseInt(eval("document.forms[0].qta_" + n + ".value"));
				    totale += dato;
				    ceccati += 1;
			    }
		    }
    		
		    if ((totale+preesistenti) > maxEffetti) limite = false;
    		
	    }
	    if (!limite) 
	    {
		    alert("ERRORE: la quantità massima di effetti inseribili è " + maxEffetti + ".");
		    return false;
	    }
	    if (!ceccati) 
	    {
		    alert("ERRORE: selezionare almeno un gruppo di effetti.");
		    return false;
	    }
    	
	    return true;
    }
   
    function countAll()
    {
	    var totale = <%=dNumAlleg%>;
	    var dati = document.forms[0].itemID;


	    if (typeof(dati.length) == 'undefined') 
	    {
		    if(dati.checked == true) 
		    {
			    var dato = parseInt(document.forms[0].qta_0.value);
			    totale += dato;
		    } 
	    } else {	
		    for(n=0; n < dati.length; n++) 
		    {
			    if (dati[n].checked)
			    {
				    var dato = parseInt(eval("document.forms[0].qta_" + n + ".value"));
				    totale += dato;
			    }
		    }
	    }
	    document.getElementById('spanEffetti').innerText = totale;
    }
</script>
</head>
<body onload="countAll();">
<h2>Distinte di Accompagnamento</h2>

<form action="DISTAccGiacenzaIns_xt.asp" method="post" id="fNewDist" onsubmit="return checkSelection();">
<%
select case tipoRicerca
case 0 
	adtoNome = ReadNomeAddettoNSR(itemID)
	
	APPCsend "M", "GIVEEFFETTICARICATIADD", Org,IdUra,itemID
	titolo = "Effetti in giacenza per l'addetto <i>" & adtoNome & "</i>" %>
	<input type="hidden" name="IdEE" value="">
	<input type="hidden" name="AdtoValidazione" value="<%=itemID%>"><%
case 1
if cint(itemID)>0 then
	APPCsend "S","GIVERAGIONESOCIALE",itemID
	APPCrecv "eeRagioneSociale"
	else
	eeRagioneSociale="***Non Disponibile***"
 end if
	
	APPCsend "M", "GIVEEFFETTICARICATIE/E", Org,IdUra,itemID
	titolo = "Effetti in giacenza per l'ente esterno <i>" & eeRagioneSociale & "</i>" %>
	<input type="hidden" name="IdEE" value="<%=itemID%>">
	<input type="hidden" name="AdtoValidazione" value=""><%
case 2
	item = split(itemID,"|")
	
	if cint(item(1))>0 then
		APPCsend "S","GIVERAGIONESOCIALE",item(1)
		APPCrecv "eeRagioneSociale"
	else
		eeRagioneSociale="***Non Disponibile***"
	 end if

	
	
	adtoNome = ReadNomeAddettoNSR(item(0))
	
	APPCsend "M", "GIVEEFFETTICARICATIADDE/E", Org,IdUra,item(0),item(1)
	titolo = "Effetti in giacenza per l'ente esterno <i>" & eeRagioneSociale & "</i> e per l'addetto <i>" & adtoNome & "</i>" %>
	<input type="hidden" name="IdEE" value="<%=item(1)%>">
	<input type="hidden" name="AdtoValidazione" value="<%=item(0)%>"><%
end select
%>
	<table class="lista" id="lDist">
	<thead>
		<tr class="ttl">
			<th colspan="9"><%=titolo%></th>
		</tr>
		<col class="aC"><col class="fNum"><col class="fCur"><col class="fTxt">
		<tr class="hdr">
			<td nowrap><% InsertSelBox("itemID") %></td>
			<td nowrap>Quantit&agrave;</td>
			<td nowrap>Importo Totale</td>
			<td nowrap>Contratto</td>
			<td nowrap>Trassato</td>
			<td nowrap>Cliente</td>			
		</tr>
	</thead>
<%	If Not APPCloop.atEnd Then 
		isFirst = True
		iCount = 0
		Do While Not APPCloop.atEnd
			APPCrecv "eNumero","eImporto","eOrg","eTPro","eIdC","eIdTrassato", _
					 "eCognomeTrassato","eNomeTrassato","eNomeCliente"
			%>
			<tr>		
				<td nowrap>
					<input type="checkbox" onclick="countAll();" name="itemID" id="itemID" value="<%=eOrg & "|" & eTPro & "|" & eIdC & "|" & eIdTrassato%>">
					<input type="hidden" name="qta_<%=iCount%>" value="<%=Int(eNumero)%>">
				</td>
				<td nowrap><%=Int(eNumero)%></td>
				<td nowrap><%=SistemaCont(eImporto,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
				<td nowrap><%=eIdC%></td>
				<td nowrap><%=eCognomeTrassato & " " & eNomeTrassato%></td>
				<td nowrap><%=eNomeCliente%></td>
			</tr>
		<%	isFirst = False
			iCount = iCount + 1
		Loop
	Else %>
		<tr><td colspan="10" class="aC">Errore: nessun effetto trovato</td></tr>
<%	End If %>
	</table>
	<br/>
	<input type="hidden" name="Id_User" value="<%=Id_User%>">
	<input type="hidden" name="Org" value="<%=Org%>">
	<input type="hidden" name="IdUra" value="<%=IdUra%>">
	<input type="hidden" name="tipoRicerca" value="<%=tipoRicerca%>">
	<input type="hidden" name="IdDist" value="<%=IdDist%>">
	<input type="submit" name="bIncludi" id="bIncludi" value="Includi">
	<br/><hr size=1 width="450"/>
	Effetti selezionati (compresi quelli gi&agrave; eventualmente presenti nella distinta):
	<span id="spanEffetti" style="font-weight:bold;">0</span>	
</form>
<%
APPCclose
DBclose
NSR_DBclose
ReturnUrl = "/nodes/distinteAcc/Gest/DistAccLista.asp?Id_user=" & Id_User & "&Org=" & Org & "&IdUra=" & IdUra 
%>
<!--#include virtual="/components/toolbox.asp"-->
</body>
</html>
<%
'### NB: in questa pagina, InsertSelBox viene inserito manualmente poiché
'### necessita di modifiche utili unicamente a questa pagina
Function InsertSelBox (target)
	%>
	<div onmouseover="a('SelBox').style.display='block'"><%
		%><img src="/images/sela.gif" onclick='selbox("a",a("<%=target%>"));countAll();' width="7" height="13" border="0"><%
		%><img src="/images/seln.gif" onclick='selbox("n",a("<%=target%>"));countAll();' width="7" height="13" border="0"><%
		%><img src="/images/seli.gif" onclick='selbox("i",a("<%=target%>"));countAll();' width="7" height="13" border="0"><%
	%></div>
	<div id="SelBox" onmouseout="if (event.toElement!=this && !haveParent(event.toElement,this.id)) this.style.display='none'">				
		<b>Opzioni di Selezione</b>
		<li><a href="javascript:void(0)" onclick='selbox("a",a("<%=target%>")); a("SelBox").style.display="none";countAll();'>Seleziona Tutto</a></li>
		<li><a href="javascript:void(0)" onclick='selbox("n",a("<%=target%>")); a("SelBox").style.display="none";countAll();'>Svuota Selezione</a></li>
		<li><a href="javascript:void(0)" onclick='selbox("i",a("<%=target%>")); a("SelBox").style.display="none";countAll();'>Inverti Selezione</a></li>
	</div>		
	<%
End Function
%>