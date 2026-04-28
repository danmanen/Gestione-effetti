<%
'§:  id:139 § cat:CODE § help:0 § ver:1.1 
%>
<%
Id_User = Request.QueryString("Id_User")
If Len(Id_User) = 0 Then Id_User = Request.Form("Id_User")
%>
<!--#INCLUDE VIRTUAL="/include_util/global_var.asp"-->
<!--#INCLUDE VIRTUAL="/include_util/open_db.asp"-->
<%
If Id_User = "" Then 
	sLogo = "Both"
Else
	sSQL = "SELECT R1 FROM UtentePermessi WHERE id_user = "&Id_User
	Set rsRuolo = Connection.Execute(sSQL)
		
	Select Case rsRuolo("R1")
	Case 1,7,8: sLogo = "Both"
	Case 2,5,6: sLogo = "Soge"
	Case 3,4:   sLogo = "Fidi"
	Case Else:  sLogo = "Both"
	End Select
End If
%>
<style>
.ttl
{
    COLOR: white;
    FONT-FAMILY: Tahoma, Verdana, Arial;
    FONT-SIZE: 16pt;
    FONT-WEIGHT: bold;
}
.tbl
{
    BACKGROUND-COLOR: #6699cc;
    BORDER: white 1px solid;
}
</style>
<script>
	function help() {x = window.open("/xt/xt_help.asp?Location=<%=Request.ServerVariables("SCRIPT_NAME")%>","Help","toolbar=no,location=no,directories=no,menubar=no,scrollbars=yes,resizable=yes,width=505,height=600"); x.focus();}							
</script>
<center>
<table>
	<tr>
		<td>
			<table cellpadding="3" class="tbl">
				<tr>
					<%If sLogo = "Fidi" OR sLogo = "Both" Then%>
						<td align="center" valign="middle">
							<a href="/xt/xt_redirect.asp?id_user=<%=Id_User%>" target="_top">
							<img src="/images/logohome.gif" align="middle" alt="logo Fiditalia" width="134" height="46" border="0"></a>
						</td>
					<%Else 
						If sLogo = "Soge" Then%>
						<td align="center" valign="middle">
							<a href="/xt/xt_redirect.asp?id_user=<%=Id_User%>" target="_top"><img src="/images/sogefactor.gif" alt="logo Sogefactor" border="0"></a>
						</td>
					<%	End if
					  End If%>
					<td align="center" valign="middle" class="ttl">Sistema di Recupero Crediti</td>
					
					<%If sLogo = "Both" Then%>
						<td align="center" valign="middle">
							<a href="/xt/xt_redirect.asp?id_user=<%=Id_User%>" target="_top">
							<img src="/images/sogefactor.gif" align="middle" alt="logo Sogefactor" border="0"></a>
						</td>
					<%End if%>
				<tr>
			</table>
		</td>
		<td>
			<table>
				<tr>
					<td valign="top">
						<a href="javascript:help();"><img width="16" height="16" src="/images/help.gif" alt="Help in linea" border="0"></a>
					</td>
				</tr>
				<tr>
					<td valign="bottom">
						<!--a href='javascript:openWin("/xt/xt_help.asp")'><img width="16" height="16" src="/images/home.gif" alt="Home page Sistema Recupero Crediti" border=0></a><br-->
						<a href="mailto:recupero.crediti@fiditalia.it"><img width="16" height="16" src="/images/mail.gif" alt="E-Mail" border="0"></a><br>
					</td>
				</tr>
			</table>					
		</td>
	</tr>
</table>
</center>
<p>