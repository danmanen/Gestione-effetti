<%
'§:  id:163 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
'	GIVEVALORIREC		  M	15	01	20001031
'	GIVEAZIONIFATTE		M	06	01	20001031
'	GIVEEXTPRATICA		S	11	01	20000320              
'	GIVEAFFIDPRATICA	S	09	01	20000103              
'*********************************************************************
'   Org | IdAff | TipoProdotto | IdC | Id_User |
'*********************************************************************
'   NODE: GESTIONE_PRT |
'   NODE_TO : REST_PRT | ELIMINA_VA | INSERISCI_VA | DETTAGLIO_VA |
'             MOVIMENTAZIONI | MODIFICA_AZIONE | CAMBIALIZZAZIONI |
'*********************************************************************
'   UDSAVE : Org | IdAff | TipoProdotto | IdC | IdE |
'   UDLOAD : Org | IdAff | TipoProdotto | IdC | IdE |
'*********************************************************************

%>
<!--#INCLUDE VIRTUAL="/include_util/ParseInputVars.asp"-->
<!--#INCLUDE VIRTUAL="/include_util/util.asp"-->
<!--#include VIRTUAL="/lib/lib_Globals.asp"-->
<!--#include VIRTUAL="/lib/lib_DB.asp"-->
<!--#include VIRTUAL="/lib/lib_APPC.asp"-->

<%
Function Decodifica(x,t)
	Decodifica = x
End Function
%>

<HTML>
<HEAD>
<link rel="stylesheet" type="text/css" href="effetti_style.css">
</HEAD>
<BODY>

<SCRIPT FOR="window" EVENT="onload">
	//if (location.href.match(/http/ig)) window.setTimeout("location.reload(true)",3000);
	ToolBoxSpacer.style.pixelHeight = ToolBox.offsetHeight;
</SCRIPT>

<h2>Dettaglio Pratica</h2>

<%
APPCOpen

APPCSend "S","GIVEEXTPRATICA",Org,IdAff,TipoProdotto,IdC
APPCRecv "StatoPratica","Settore","Iter","NomeCliente","ViaR",_
				 "CapR","LocalitaR","ComuneR","ProvR","TelR","ViaD",_
				 "CapD","LocalitaD","ComuneD","ProvD","telD",_
				 "Contratto","OrgURA","idUra","Stato"

If ReturnCode <> 1 Then 
%>
<%'//------------------------------------------- I: DATI CONTRATTO E CLIENTE --------------------------------------%>
	<table class=riepilogo>
		<col class=t><col><col class=t><col><col class=t><col>
		<th colspan=6>Dati del contratto e del cliente</th>
		<tr>
			<td>Codice pratica</td>
			<td><%= org%>&nbsp;<%= tipoprodotto%>&nbsp;<%=idc %></td>
			<td>Codice affidamento</td>
			<td><%=idaff%></td>
			<td>Cliente</td>
			<td><%=NomeCliente%></td>
		</tr>
	</table>
<%'//------------------------------------------- F: DATI CONTRATTO E CLIENTE --------------------------------------%>
	<br>
<%'//------------------------------------------- I: RESIDENZA E DOMICILIO CLIENTE----------------------------------%>
	<table>
		<tr>
			<td>
				<table class=riepilogo>
					<col class=t><col><col class=t><col><col class=t><col>
					<th colspan=6>Residenza del cliente</th>
					<tr>
						<td>Via</td>
						<td><%=ViaR%></td>
						<td>CAP</td>
						<td><%=CapR%></td>
						<td>Località</td>
						<td><%=LocalitaR%></td>
					</tr>
					<tr>
						<td>Comune</td>
						<td><%=ComuneR%></td>
						<td>Provincia</td>
						<td><%=ProvR%></td>
						<td>Tel</td>
						<td><%=TelR%></td>
					</tr>
				</table>
			</td>
			<td>
				<table class=riepilogo>
					<col class=t><col><col class=t><col><col class=t><col>
					<th colspan=6>Domicilio del cliente</th>
					<tr>
						<td>Via</td>
						<td><%=ViaD%></td>
						<td>CAP</td>
						<td><%=CapD%></td>
						<td>Località</td>
						<td><%=LocalitaD%></td>
					</tr>
					<tr>
						<td>Comune</td>
						<td><%=ComuneD%></td>
						<td>Provincia</td>
						<td><%=ProvD%></td>
						<td>Tel</td>
						<td><%=TelD%></td>
					</tr>
				</table>
			</td>
		</tr>
	</table>
<%'//------------------------------------------- F: RESIDENZA E DOMICILIO CLIENTE----------------------------------%>
	<br>
<%'//------------------------------------------- I: DATI DEL CONTRATTO --------------------------------------------%>
	<table class=riepilogo>
		<col class=t><col><col class=t><col>
		<th colspan=4>Dati del contratto</th>
		<tr>
			<td>Stato pratica</td>
			<td><%=decodifica(StatoPratica,"StatoPraticaAffidata")%></td>
			<td>Settore merceologico</td>
			<td><%=Settore%></td>
		</tr>
		<tr>
			<td>Iter di recupero</td>
			<td><%=Iter%></td>
			<td>URA competente</td>
			<td><%=OrgUra%>&nbsp;<%=idUra%></td>
		</tr>
		<tr>
			<td>Stato contenzioso</td>
			<td colspan=3><%=decodifica(Stato,"StatoContrattoContenzioso")%></td>
		</tr>
	</table>
<%'//------------------------------------------- F: DATI DEL CONTRATTO --------------------------------------------%>
	<br>
<%
End If

ReturnCode = 0

APPCSend "S","GIVEAFFIDPRATICA",Org,IdAff,TipoProdotto,IdC
APPCRecv "idE","RagioneSociale","idS","NomeSede","AddettoURA",_
         "Stato","DataInizio","DataFine","Dovuto","Interessi",_
         "Divisa1","Spese","Divisa2","IdSettore"

If ReturnCode <> 1 Then

	Set Importi = CreateObject("Scripting.Dictionary")
	CalcImportiContr Dovuto, Interessi, Divisa1, Spese, Divisa2, Importi

	%>

<%'//------------------------------------------- I: DATI DELL'AFFIDAMENTO ----------------------------------------%>

	<table class=riepilogo>
		<col class=t><col><col class=t><col><col class=t><col><col class=t><col>
		<th colspan=6>Dati relativi all'affidamento</th>
		<tr>
			<td>Ente esterno</td>
			<td><%=IdE%>&nbsp;-&nbsp;<%=RagioneSociale%></td>
			<td>Sede</td>
			<td><%=IdS%>&nbsp;-&nbsp;<%=NomeSede%></td>
			<td>Settore di operatività</td>
			<td><%=IdSettore%></td>
			<td>Addetto URA</td>
			<td><%=AddettoURA%></td>
		</tr>
		<tr>
			<td>Data inizio affidamento</td>
			<td><%=DataInizio%></td>			
			<td>&nbsp;</td>
			<td>&nbsp;</td>
			<td>Data fine affidamento</td>
			<td><%=DataFine%></td>			
		<tr>
			<td>Obiettivo</td>
			<td><%=Importi("Obiettivo")%>&nbsp;-&nbsp;<%=Importi("ObiettivoLit")%></td>
			<td>Spese di recupero</td>
			<td><%=Importi("SpeseRecupero")%></td>
			<td>Dovuto</td>
			<td><%=Importi("Capitale")%>&nbsp;&nbsp;(Capitale:&nbsp;<b><%=sistemaCont(Dovuto,divisa1)%></td>
			<td>Interessi di mora</td>
			<td><%=SistemaCont(Interessi,divisa1)%></td>
		</tr>
	</table>

<%'//------------------------------------------- F: DATI DELL'AFFIDAMENTO ----------------------------------------%>

<%
End If
%>

<br>

<%'//------------------------------------------- I: BARRA DEI BOTTONI x DETTAGLI CONTR----------------------------%>

<table class="riepilogo">
 	<tr class="buttonbox">
 		<td>
			<form action="/xt/xt_nodeEnter.asp" method="POST">
				<input type=hidden  name="TO__" value="MOVIMENTAZIONI">
				<input type=hidden  name="ID__" value="<%=Id_User%>">
				<input type=hidden  name="SF__Org" value="<%=Org%>">
				<input type=hidden  name="SF__TipoProdotto" value="<%=TipoProdotto%>">
				<input type=hidden  name="SF__idC" value="<%=idC%>">
				<input type=hidden  name="SF__idAff" value="<%=idAff%>">
				<input type=submit  value="Lista Movimenti">
			</form>
		</td>
		<td>
			<form action="DettaglioContr.asp" method="post" target="_top">
				<input type=hidden  name=id_user value=<%=id_user%>>
				<input type=submit  value="Ulteriori Dati Pratica">
			</form>
		</td>
		<td>
			<form action="/xt/xt_nodeExit.asp" method="POST">
			  <input type=hidden name="Id_User" value="<%=Id_User%>">
				<input type=submit value="Ritorna">
			</form>
		</td>			
	</tr>
</table>

<%'//------------------------------------------- F: BARRA DEI BOTTONI x DETTAGLI CONTR ---------------------------%>
<%'//------------------------------------------- I: LISTA VALORI -------------------------------------------------%>

<form action="/xt/xt_nodeEnter.asp" method="post" name="formVA">
<%
APPCSend "M","GIVEVALORIREC",Org,IdAff,TipoProdotto,IdC
If Not APPCLoop.atEnd Then
	%>
	<table class=lista>
	<thead>
		<tr class=ttl>
			<th colspan=8>Estremi dei valori recuperati</th>
		</tr>
		<tr class=hdr>
			<td>&nbsp;</td><td>Id valore</td><td>tipo</td><td>Descrizione</td><td>Stato</td><td>data inserimento</td><td>Importo</td><td>Data versamento</td>
		</tr>
	</thead>
	<%	
	bAnyRadio = False
	
	Do While Not APPCLoop.atEnd 
		APPCRecv "IdValore","TipoValore","Descrizione","StatoV", _
						 "DataInserimento","Importo","Divisa", _
						 "DataVersamento"

		If TipoValore <> "A" And TipoValore <> "B" Then 
			sRadio = "<input id=checkV_" &countRighe& " type=radio name=FW__IdV value=" & IdValore
			If TipoValore = "7" Then sRadio = sRadio & " camb=1 "
			If StatoV = "B" Or StatoV = "D" Then sRadio = sRadio & " nomod=1 "
			If bAnyRadio = False Then 
				sRadio = sRadio & " checked>"
			Else 
				sRadio = sRadio & ">"
			End If
			bAnyRadio = True
		Else : sRadio = "&nbsp" : End If
		
		Color = ""
		If StatoV = "G" Then Color=" style=""background-color:red;"""

		%>
		<tr<%=color%>>		
			<td><%=sRadio%></td>
			<td><a href="JavaScript:dettVA(<%=countRighe%>)"><%=IdValore%></a></font></td>
			<td><%=TipoValore%></font></td>
			<td><%=Descrizione%></font></td>
			<td><%=Decodifica(StatoV,"StatoValore")%></td>
			<td><%=SistemaData(DataInserimento)%></td>
			<td><%=SistemaCont(Importo,divisa)%>&nbsp;(<%=Divisa%>)</td>	
			<td><%=SistemaData(DataVersamento)%></td>
		</tr>
		<%
	Loop
	%>
	</table>
	<%
End If
%>
<%
'Gli addetti ente esterno non possono modificare pratiche che hanno restituito.
If Not (Stato = "D" And "EEADD" = "EE_ADD") Then %>
<table>
	<tr class="buttonbox">
		<td>
				<input type=hidden name="TO__">
				<input type=hidden name="ID__" value="<%=Id_User%>">
				<input type=hidden name="SF__Org" value="<%=Org%>">
				<input type=hidden name="SF__IdAff" value="<%=idAff%>">
				<input type=hidden name="SF__TipoProdotto" value="<%=TipoProdotto%>">
				<input type=hidden name="SF__IdC" value="<%=idC%>">
	<%
				If iNumRighe > 0 And bAnyRadio Then
	%>
				<input type=submit value="Modifica il Valore" onclick="return editVA()">
				<input type=submit value="Elimina" onclick="return delVA()">
	<%	
				End If
	%>	
			</form>
		</td>
		<td<%	If iNumRighe <= 0 Or Not bAnyRadio Then RW(" colspan=2") %>>
			<form action="/xt/xt_nodeEnter.asp" method="post">
				<input type="hidden" name="ID__" value="<%=Id_User%>">
				<input type="hidden" name="TO__" value="INSERISCI_VA">
				<input type="hidden" name="SF__Org" value="<%=Org%>">
				<input type="hidden" name="SF__idAff" value="<%=idAff%>">
				<input type="hidden" name="SF__TipoProdotto" value="<%=TipoProdotto%>">
				<input type="hidden" name="SF__idC" value="<%=idC%>">
				<input type="submit" value="Inserisci un nuovo Valore">
			</form>
		</td>
	</tr>
	<tr>
		<td>
			<form action="/xt/xt_nodeEnter.asp" method="post">
				<input type="hidden" name="ID__" value="<%=Id_User%>">
				<input type="hidden" name="TO__" value="INSERISCI_CAMB">
				<input type="hidden" name="SF__Org" value="<%=Org%>">
				<input type="hidden" name="SF__idAff" value="<%=idAff%>">
				<input type="hidden" name="SF__TipoProdotto" value="<%=TipoProdotto%>">
				<input type="hidden" name="SF__idC" value="<%=idC%>">
				<input type="submit" value="Inserisci una nuova proposta di cambializzazione">
			</form>
		</td>
	</tr>
</table>
<%
End If
%>
<%'//------------------------------------------- F: LISTA VALORI -------------------------------------------------%>

<%'//------------------------------------------- I: LISTA AZIONI -------------------------------------------------%>
<%
APPCSend "M","GIVEAZIONIFATTE",Org,IdAff,TipoProdotto,IdC
If Not APPCLoop.atEnd Then
%>
	<table class=lista>
	<thead>
		<tr class=ttl>
			<th colspan=8>Azioni intraprese</th>
		</tr>
		<tr class=hdr>
			<td>&nbsp;</td><td>Id azione</td><td>Tipo</td><td>Data Azione</td><td>Responsabile</td><td>Cod.esito</td>
		</tr>
	</thead>
		<%
		Do While Not APPCLoop.atEnd 
			APPCRecv "IdAzione","TipoAzione","Descrizione",_
							 "DataAzione","Resp","Cod"
		%>
			<tr>
				<td><input type=radio name="IdAzione" value="<%=Idazione%>"<%If countRighe=iNumRighe-1 Then %> CHECKED<%End If%>></td>
				<td><a href="dettaglioAZ.asp?IdAzione=<%=IdAzione%>&id_user=<%=id_user%>"><%=IdAzione%></a></td>
				<td><%=TipoAzione%></td>
				<td><%=SistemaData(DataAzione)%></td>
				<td><%=Resp%></td>
				<td><%=Ucase(Cod)%></td>
			</tr>
		<%
		Loop
	%>
	</table>
  <%
End If

'Gli addetti ente esterno non possono modificare pratiche che hanno restituito.
If Not (Stato = "D" And "EE_ADD" = "EE_ADD") Then 
%>
<table>
	<tr class="buttonbox">
		<td valign=top>
		<% 
		If iNumRighe > 0 Then 
		%>
			<input type=button value="Modifica l'Azione" onclick='editAZ()'>
			<input type=submit value="Elimina" onclick='return delAZ()'>  
		<%
		End If
		%>			
			<input type=submit value="Inserisci una nuova Azione" onclick='document.formAZ.action="inserisciAZ.asp"'>
    </td>
    </form>
	</tr>
</table>
<br>
<%End If%>
<table>
	<tr class="buttonbox">
		<td>
			<form action="/xt/xt_nodeExit.asp" method="POST">
				<input type=hidden name="Id_User" value="<%=Id_User%>">
				<input type=submit value="Ritorna">
			</form>
		</td>
		<% 
		'Gli addetti ente esterno non possono modificare pratiche che hanno restituito.
		If Not (Stato = "D" And "EE_ADD" = "EE_ADD") Then %>
		<td>
			<form action="/xt/xt_nodeEnter.asp" method="POST">
				<input type="hidden" name="TO__" value="REST_PRT">
				<input type="hidden" name="ID__" value="<%=Id_User%>">
				
				<input type="hidden" name="SF__Org" value="<%=Org%>">
				<input type="hidden" name="SF__IdAff" value="<%=IdAff%>">
				<input type="hidden" name="SF__IdC" value="<%=IdC%>">
				<input type="hidden" name="SF__TipoProdotto" value="<%=TipoProdotto%>">
				
				<input type="submit" value="Restituisci Pratica">
			</form>
		</td>
		<%End If%>
	</tr>
</table>

<form action="/xt/xt_nodeEnter.asp" method="POST" id="fEditAZ">
	<input type=hidden name="ID__" value="<%=Id_User%>">
	<input type=hidden name="TO__" value="MODIFICA_AZIONE">
	<input type=hidden name="FW__IdAzione">
</form>
<form method="post" name="formAZ">
	<input type="hidden" name="id_user" value="<%=id_user%>">
</form>

<%'//------------------------------------------- F: LISTA AZIONI -------------------------------------------------%>

<%
APPCClose
%>


<DIV id="ToolBoxSpacer"></DIV>
<DIV id="ToolBox"><input type=button value="Ritorna"></DIV>

<SCRIPT FOR=window EVENT=onbeforeprint>document.all["ToolBox"].style.display = "none";</SCRIPT>
<SCRIPT FOR=window EVENT=onafterprint>document.all["ToolBox"].style.display = "block";</SCRIPT>
</BODY>
</HTML>

</BODY>
</HTML>