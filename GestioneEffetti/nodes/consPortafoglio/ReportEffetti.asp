<%
'§:  id:169 § cat:PAGE § help:1 § ver:1.0 
'*********************************************************************
' REPORTEFFETTI       S  08  01  20011213
'*********************************************************************
' Id_User | Org | IdUra | DoIt |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Db.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<!--#include virtual="/components/alert.asp"-->
<% ImportGetPostVars %>
<% If Not ValidateUser Then RedirectLogin %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<script src="/lib/lib_script_common.js" DEFER ></script>                                             
<body>
<h2>Report Saldo</h2>
<%
DBopen_sistemi
Addetto = ReadAddetto(Id_User)
DBclose_sistemi                

APPCopen            

APPCsend "S","REPORTEFFETTI", "101"
APPCrecv "rImp","rNumEff","rImpPres","rNumEffPres","rImpReso","rNumEffReso",_
         "rImpStorn","rNumEffStorn","rImpMov","rSegnoImpMov","rImpSaldoPrec"
APPCsend "S","EXISTDATISALDO", "101"
APPCrecv "SaldoPrecExist"
If SaldoPrecExist = 1 Then
	SaldoPrecSoge = 0 : DataCalcoloSaldoSoge = "00000000"
Else
	APPCsend "S","GIVESALDOPREC", "101"
	APPCrecv "SaldoPrecSoge","DataCalcoloSaldoSoge"
End If

If DoIt = 1 Then
	APPCsend "S","INSDATISALDO", "101",Addetto
	APPCrecv 
	APPCsend "S","UPDDATISALDO", "101",DataAS400(Date()),rImpSaldoPrec,Addetto
	APPCrecv
	InsertAlert "Il saldo Sogefactor &egrave; stato aggiornato.","I"
	Response.Write("<br>")
End If
%>
<table class="riepilogo" style="margin-bottom:2px; width:50%">
	<col class="t"><col class="aR"><col class="t"><col class="aR">
	<th colspan="4">Report Sogefactor</th>
	<tr>
		<td>Importo Caricati</td>
		<td><%=SistemaCont(rImp,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td>Numero Caricati</td>
		<td><%=Int(rNumEff)%></td>
	</tr>
	<tr>
		<td>Importo Presentati</td>
		<td><%=SistemaCont(rImpPres,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td>Numero Presentati</td>
		<td><%=Int(rNumEffPres)%></td>
	</tr> 
	<tr>
		<td>Importo Reso</td>
		<td><%=SistemaCont(rImpReso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td>Numero Resi</td>
		<td><%=Int(rNumEffReso)%></td>
	</tr>
	<tr>
		<td>Importo Stornati</td>
		<td><%=SistemaCont(rImpStorn,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td>Numero Stornati</td>
		<td valign="top"><%=Int(rNumEffStorn)%></td>
	</tr>
	<tr>
		<td>Importo Movimentazioni</td>
		<td><% If Int(rImpMov) <> 0 Then Response.Write(rSegnoImpMov) %> <%=SistemaCont(rImpMov,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td></td><td></td>
	</tr>
	<tr>
		<td>Saldo</td>
		<td><%=SistemaCont(rImpSaldoPrec,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td nowrap>Calcolato il</td>
		<td><%If Int(DataCalcoloSaldoSoge)=0 Then : Response.Write("N/A") : Else : Response.Write(SistemaData(DataCalcoloSaldoSoge)) : End If%></td>
	</tr>
</table>
<br>
<%
APPCsend "S","REPORTEFFETTI", "001"
APPCrecv "rImp","rNumEff","rImpPres","rNumEffPres","rImpReso","rNumEffReso",_
         "rImpStorn","rNumEffStorn","rImpMov","rSegnoImpMov","rImpSaldoPrec"
APPCsend "S","EXISTDATISALDO", "001"
APPCrecv "SaldoPrecExist"
If SaldoPrecExist = 1 Then
	SaldoPrecFidi = 0 : DataCalcoloSaldoFidi = "00000000"
Else
	APPCsend "S","GIVESALDOPREC", "001"
	APPCrecv "SaldoPrecFidi","DataCalcoloSaldoFidi"
End If

If DoIt = 1 Then
	APPCsend "S","INSDATISALDO", "001",Addetto
	APPCrecv 
	APPCsend "S","UPDDATISALDO", "001",DataAS400(Date()),rImpSaldoPrec,Addetto
	APPCrecv
	InsertAlert "Il saldo Fiditalia &egrave; stato aggiornato.","I"
	Response.Write("<br>")
End If
%>
<table class="riepilogo" style="width:50%">
	<col class="t"><col class="aR"><col class="t"><col class="aR">
	<th colspan="4">Report Fiditalia</th>
	<tr>
		<td>Importo Caricati</td>
		<td><%=SistemaCont(rImp,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td>Numero Caricati</td>
		<td><%=Int(rNumEff)%></td>
	</tr>
	<tr>
		<td>Importo Presentati</td>
		<td><%=SistemaCont(rImpPres,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td>Numero Presentati</td>
		<td><%=Int(rNumEffPres)%></td>
	</tr> 
	<tr>
		<td>Importo Reso</td>
		<td><%=SistemaCont(rImpReso,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td>Numero Resi</td>
		<td><%=Int(rNumEffReso)%></td>
	</tr>
	<tr>
		<td>Importo Stornati</td>
		<td><%=SistemaCont(rImpStorn,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td>Numero Stornati</td>
		<td valign="top"><%=Int(rNumEffStorn)%></td>
	</tr>
	<tr>
		<td>Importo Movimentazioni</td>
		<td><% If Int(rImpMov) <> 0 Then Response.Write(rSegnoImpMov) %> <%=SistemaCont(rImpMov,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td></td><td></td>
	</tr>
	<tr>
		<td>Saldo</td>
		<td><%=SistemaCont(rImpSaldoPrec,"EUR")%>&nbsp;<%=OutDiv("EUR")%></td>
		<td nowrap>Calcolato il</td>
		<td><%If Int(DataCalcoloSaldoFidi)=0 Then : Response.Write("N/A") : Else : Response.Write(SistemaData(DataCalcoloSaldoFidi)) : End If%></td>
	</tr>
</table>
<% 
APPCclose
If DoIt = 1 Then : sAction = "Aggiorna Nuovamente" : Else : sAction = "Aggiorna Saldi" : End If 
%>
<form action="ReportEffetti.asp?Id_User=<%=Id_User%>&DoIt=1" method="POST">
	<input type="submit" value="<%=sAction%>">
</form>
<%
ReturnUrl = "/gateway.asp?act=HOME&Id_User="&Id_User
%>
<!--#include virtual="/components/toolbox.asp"-->

</body>
</html>




