<%
'§:  id:3365 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' GIVECONDEFFETTI    06  01  20011010
'*********************************************************************
' Id_User | Org | IdUra | Message |
'*********************************************************************
' CONDIZIONI |
'*********************************************************************
%>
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
<script src="/lib/lib_script_common.js" DEFER ></script>
<script language="javascript">
	function conferma()
	{
		 confirm("Procedere alla quadratura?");
	}
</script>
<body>

<h2>Quadrature</h2>
<!--#include virtual="/components/alert.asp"-->
<%
If Message = 1 Then InsertAlert "Condizioni modificate correttamente.","O"

APPCopen

Conti = array("0410","0414","0501","1212")
For each Conto in Conti

%>
<table class="riepilogo" width="100%">
	<thead>
		<tr>
			<th colspan="12" align="center">Quadrature conto <%=Conto%></th>
		</tr>			
	</thead>
	<tr>
		<td align="center"><b>Data</b></td>
		<td align="center" colspan="9"><b>Totale Movimenti</b></td>
		<td align="center"><b>Saldo</b></td>
	</tr>		
	<tr>
		<td>&nbsp;</td>
		<td align="center" colspan="3" bgcolor="#D6D1C5"><b>Gestionali</b></td>
		<td align="center" colspan="3"><b>Automatici</b></td>
		<td align="center" colspan="3"><b>Manuali</b></td>
		<td>&nbsp;</td>
	</tr>	
	<tr>
		<td>&nbsp;</td>
		<td align="right" bgcolor="#D6D1C5"><b>Dare&nbsp;<%=OutDiv("EUR")%></b></td>
		<td align="right" bgcolor="#D6D1C5"><b>Avere&nbsp;<%=OutDiv("EUR")%></b></td>
		<td align="right" bgcolor="#D6D1C5"><b>Totale&nbsp;<%=OutDiv("EUR")%></b></td>
		<td align="right"><b>Dare&nbsp;<%=OutDiv("EUR")%></b></td>
		<td align="right"><b>Avere&nbsp;<%=OutDiv("EUR")%></b></td>
		<td align="right"><b>Totale&nbsp;<%=OutDiv("EUR")%></b></td>
		<td align="right"><b>Dare&nbsp;<%=OutDiv("EUR")%></b></td>
		<td align="right"><b>Avere&nbsp;<%=OutDiv("EUR")%></b></td>
		<td align="right"><b>Totale&nbsp;<%=OutDiv("EUR")%></b></td>
		<td>&nbsp;</td>
	</tr>
<%	
		APPCsend "M","GIVEQUADRATURECONTO",Conto
		Do While Not APPCloop.atEnd
			APPCrecv "Anno","Mese","TotaleMovimentiGEDare","TotaleMovimentiGEAvere","TotaleMovimentiAutomaticiDare","TotaleMovimentiAutomaticiAvere","TotaleMovimentiManualiDare","TotaleMovimentiManualiAvere","SaldoConto","SegnoSaldo"
			
			if ((TotaleMovimentiAutomaticiAvere-TotaleMovimentiAutomaticiDare) = (TotaleMovimentiGEAvere-TotaleMovimentiGEDare)) then
				colore = ""
			else				
				colore = "style='color:red'"
			end if				
%>
	<tr>
		<td align="center"><%=Anno%>-<%=Mese%></td>
		<td align="right" bgcolor="#D6D1C5"><%=SistemaCont(TotaleMovimentiGEDare,"EUR")%></td>
		<td align="right" bgcolor="#D6D1C5"><%=SistemaCont(TotaleMovimentiGEAvere,"EUR")%></td>
		<td align="right" bgcolor="#D6D1C5" <%=colore%>><%=SistemaCont((TotaleMovimentiGEAvere-TotaleMovimentiGEDare),"EUR")%></td>
		<td align="right"><%=SistemaCont(TotaleMovimentiAutomaticiDare,"EUR")%></td>
		<td align="right"><%=SistemaCont(TotaleMovimentiAutomaticiAvere,"EUR")%></td>
		<td align="right" <%=colore%>><%=SistemaCont((TotaleMovimentiAutomaticiAvere-TotaleMovimentiAutomaticiDare),"EUR")%></td>
		<td align="right"><%=SistemaCont(TotaleMovimentiManualiDare,"EUR")%></td>
		<td align="right"><%=SistemaCont(TotaleMovimentiManualiAvere,"EUR")%></td>
		<td align="right"><%=SistemaCont((TotaleMovimentiManualiAvere-TotaleMovimentiManualiDare),"EUR")%></td>
		<td align="right"><%=SegnoSaldo%><%=SistemaCont(SaldoConto,"EUR")%></td>
	</tr>	
<%
		loop
%>
	</table>	
	<br>	
<%	
	next
APPCclose
%>

<form action="Quadrature_xt.asp" method="POST" class="autoform" id=form1 name=form1  onsubmit="return conferma()" >		
	<input type="hidden" name="id_User" value="<%=Id_User%>">
	<table>
		<tr>
			<td><input type="submit" value="Aggiorna Quadrature" id=button1 name=button1></td>
		</tr>
	</table>
</form>

<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




