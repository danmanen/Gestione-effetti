<%
'§: id:151 § help:1 § cat:PAGE § ver:1.0
'*******************************************************
'*******************************************************
'  Id_User |
'*******************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% DBopen %>

<script language="Javascript">
</script>
<p>
<h2 align=center><font color=mediumgray>Gestione Help</font></h2>

<center>
<% 

Query = "SELECT * FROM Help ORDER BY SitePage"
Set Recordset = DBc.Execute(Query)

If (Not Recordset.eof) Then
	Do while (Not Recordset.eof)
%>
		<TABLE>
			<TR>			
				<form action="xt/xt_add_mod_help.asp?id_user=<%=id_user%>" method="post">
				<TD valign="top"><input type=text name="Site" value="<%=Trim(Recordset("SitePage"))%>" size="40"></TD>
				<TD valign="top"><input type=text name="Help" value="<%=Trim(Recordset("HelpPage"))%>" size="40"></TD>
				<TD valign="top">
					<input type="Submit" Value="Modifica">
					<input type="hidden" name="OldSite" value="<%=Trim(Recordset("SitePage"))%>">
					<input type="hidden" name="OldHelp" value="<%=Trim(Recordset("HelpPage"))%>">
					<input type="hidden" name="Act" value="Edit">
					</form>
				</TD>
				<TD valign="top">
					<form action="xt/xt_add_mod_help.asp?id_user=<%=id_user%>" method="post">
						<input type="Submit" Value="Elimina" onclick='javascript:if(!confirm("Sei sicuro di voler cancellare questo messaggio di errore ?")) window.event.returnValue = false;' >
						<input type="hidden" name="Act" value="Del">
						<input type="hidden" name="OldSite" value="<%=Trim(Recordset("SitePage"))%>">
					</form>
				</TD>				
			</TR>	
<%
		Recordset.MoveNext
	Loop
	Recordset.Close
Else
	%>
	<h3 align="center">Nessuna pagina di help è presente nel sistema</h3>
	<TABLE>
	<%
End if
%>
			<TR>
				<form action="xt/xt_add_mod_help.asp?id_user=<%=id_user%>" method="post">
					<TD valign="top">
						<input type=text name="Site" size="40">
					</TD>
					<TD>
						<input type=text name="Help" size="40">
					</TD>
					<TD valign="top">
						<input type="Submit" Value="Nuovo">
					</TD>
					<input type="hidden" name="Act" value="Add">
				</form>
			</TR>
</TABLE>
<center>
		<form action="/xt/xt_nodeExit.asp?id_user=<%=id_user%>" method="post">
			<input type=submit value="Ritorna">
		</form>
</center>

<% DBclose %>