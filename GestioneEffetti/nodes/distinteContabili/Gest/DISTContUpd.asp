<%
'§:  id:93 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA        M  06  01  20010924
' GIVEBANCHEPRES      M  06  01  20010924
'*********************************************************************
' Id_User | Org | IdUra | IdDist |
'*********************************************************************
' NODE : DIST_CONT_EDIT |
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
</head>
<script language="JScript" src="/lib/lib_script_common.js" DEFER ></script>

<body>
<%
ImportPackedVars IdDist,Array("Anno","Numero"),"|"

APPCopen
APPCsend "S","GIVEDISTINTA", Anno,Numero'Response.Write("GIVEDISTINTA$" & Anno & "$" & Numero & "$")
APPCrecv null,null,null,null,null,null,null,null,null,null,null,null,_
         "dABI","dCAB","dConto","dNumAlleg","dImpAlleg","dDiv",_
         "dTotSpeseBanca","dTotSpesePro","dTotCommissioni","dTotSpesePost","dDataVal"
%>
<h2>Modifica Contabile</h2>

<form action="DISTContUpd_xt.asp?<%=PackIdInfo%>" method="POST" class="autoform">
	<input type="hidden" id="nDivBox" name="dDiv" value="<%=dDiv%>">
	<table class="riepilogo">
		<col class="t"><col><col class="t"><col><col class="t"><col>
		<tr>	
			<td>Banca e Conto</td>
			<td colspan="3">				<select name="dIdBanca">
				<%
				APPCsend "M", "GIVEBANCHEPRESADMIN"				
				If Not APPCloop.atEnd Then
					isFirst = True
					Do While Not APPCloop.atEnd
						APPCrecv "Organ","bpABI","bpCAB",null,null,_
										 "bpDesc",null,"bpConto"						%>
							<option value="<%=bpABI%>|<%=bpCAB%>|<%=bpConto%>|<%=Organ%>"<%If StrComp(Join(Array(trim(dABI),trim(dCAB),trim(dConto)),"|") , Join(Array(trim(bpABI),trim(bpCAB),trim(bpConto)),"|")) = 0 Then %> SELECTED <% end if %> ><%=bpDesc%>, conto <%=bpConto%></option> -->
						<%					Loop
				End If				%>												<!--<option value="03226|01604|4670930">conto 4670930</option>-->
				</select>
				<td>Data Valuta</td>
				<td><input type="text" name="dDataVal" class="in" val="dat" size="10" label="Data Valuta" value="<%=SistemaData(dDataVal)%>"></td>
			</td>      
		</tr>
		<tr>
			<td>Tot. Allegati</td>
			<td><input type="text" name="dTotAlleg" class="in"  req="1" val="cur" divi="nDivBox" size="10" label="Totale Allegati" value="<%=ViewImporto(dImpAlleg,dDiv)%>"></td>
			<td>Numero Allegati</td>
			<td><input type="text" name="dNumAlleg" req="1" class="in" val="num" size="10" label="Numero Allegati" value="<%=Int(dNumAlleg)%>"></td>
			<td>Spese Postali</td>
			<td><input type="text" name="dTotSpesePost" class="in" val="cur" divi="nDivBox" size="10" label="Totale Spese Postali" value="<%=ViewImporto(dTotSpesePost,dDiv)%>"></td>
		</tr>
		<tr>
			<td>Spese Bancarie</td>
			<td><input type="text" name="dTotSpeseBanca" class="in"  req="1" val="cur" divi="nDivBox" size="10" label="Totale Spese Bancarie" value="<%=ViewImporto(dTotSpeseBanca,dDiv)%>"></td>
			<td>Spese Protesto</td>
			<td><input type="text" name="dTotSpesePro" class="in"  req="1" val="cur" divi="nDivBox" size="10" label="Totale Spese Protesto" value="<%=ViewImporto(dTotSpesePro,dDiv)%>"></td>
			<td>Commissioni</td>
			<td><input type="text" name="dTotCommissioni" class="in"  req="1" val="cur" divi="nDivBox" size="10" label="Totale Commissioni" value="<%=ViewImporto(dTotCommissioni,dDiv)%>"></td>
		</tr>
		<tr>
			<td colspan="6" class="buttonbox aC">
				<input type="hidden" name="IdDist" value="<%=IdDist%>">
				<input type="submit" value="Conferma">
			</td>
		</tr>
	<table>
</form>	
<br>
<%
APPCclose
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




