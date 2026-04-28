 <%
'§:  id:100 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVEDISTINTA               S  06  01  20010910
' GIVEDISTINTAPRESENTAZIONE  S  06  01  20011024
' GIVESCADENZEEFFETTI        M  06  01  20011024
'*********************************************************************
' Id_User | Org | IdUra | IdDist | NewDist |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<% Server.ScriptTimeout = gLongTimeout %>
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

dataScadenza = ""

APPCsend "S","GIVEDISTINTA", Anno,Numero
APPCrecv null,null,null,null,null,null,_
				 null,null,null,null,null,null,_
				 null,null,null,_
         null,null,"dDivisa",null,null,null,null,"dataScadenza"        
         
       
APPCsend "S","GIVEDISTINTAPRESENTAZIONE", Anno,Numero
APPCrecv "dOrgApparten"
         
%>
<h2>Effetti inseribili nella distinta</h2>
<h4><%=Anno%>&nbsp;/&nbsp;<%=Numero%></h2>

<!--#include virtual="/components/alert.asp"-->
<% If NewDist Then InsertAlert "Nuova distinta di presentazione creata con successo.<br>E' possibile selezionare immediatamente una scadenza da inserire in questa distinta.","O" %>

<form action="DistPresEffInsInc_xt.asp?<%=PackIdInfo%><% If NewDist = 1 Then%>&NewDist=1<%End If%>" method="POST" id="fDist">

<table class="lista">
<thead>
	<tr class="ttl">
		<th colspan="7">Lista Scadenze Inseribili</th>
	</tr>
	<col class="aC"><col class="fDat"><col class="fNum"><col class="fCur">
	<tr class="hdr">
		<!--<td nowrap><%=InsertSelBox("listScad")%></td>-->
		<td nowrap>&nbsp;</td>
		<td nowrap>Scadenza</td>
		<td nowrap>Numero Effetti</td>
		<td nowrap>Importo Totale Effetti</td>
	</tr>
</thead>
<%
'APPCsend "M","GIVESCADENZEEFFETTI", dOrgApparten,dDivisa


vuoto = true

APPCsend "M","GIVESCADENZEEFFETTI", dDivisa
If Not APPCloop.atEnd Then
	Do While Not APPCloop.atEnd 
		APPCrecv "scData","scNumeroEff","scImportoTotEff"
		if (trim(scData) = trim(dataScadenza)) or (trim(dataScadenza) = "00000000") then
		%>
		<tr>		
			<td nowrap><input type="radio" name="listScad" value="<%=scData%>" checked></td>
			<td nowrap><%=SistemaData(scData)%></td>			
			<td nowrap><%=Int(scNumeroEff)%></td>
			<td nowrap><%=SistemaCont(scImportoTotEff,dDivisa)%>&nbsp;<%=OutDiv(dDivisa)%></td>
		</tr>
		<%
		vuoto = false
		end if
	Loop
Else
%>
	<tr><td colspan="7" class="aC">Non vi sono scadenze inseribili in questa distinta.</td></tr>
<%
End If

APPCclose
if vuoto then %>
<tr><td colspan="7" class="aC">Non vi sono scadenze inseribili in questa distinta.</td></tr>
<% end if

if not vuoto then
%>
	<tr>
		<td colspan="7" class="buttonbox">
				<input type="hidden" name="IdDist" value="<%=IdDist%>">

				<input type="submit" value="Inserisci scadenza selezionata">  
			</form>
		</td>
	</tr>
</table>
<%
end if

If NewDist = 1 Then
	ReturnUrl = "../Gest/DistPresLista.asp?" & PackIdInfo
Else
	ReturnUrl = "DistPresDett.asp?" & PackIdInfo & "&IdDist=" & IdDist 
End if	
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




