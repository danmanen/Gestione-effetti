<%
'§:  id:53 § cat:PAGE § help:1 § ver:1.7 
%>
<%
 If ReturnUrl = "" Then ReturnUrl = "/nodes/xt_nodeExit.asp?Id_User=" & id_user 

 Function getToolBoxLinks
		Dim auths,funcs,authSQL
		Dim ret,LinkChar,Id1str,Id2str,Userstr,lastSys,insideSys,lastRuolo
		ret = ""		

		DBopen_sistemi

		authSQL = "SELECT Permessi.*, Ruoli.Nome , Sistemi.Root, Sistemi.Nome AS SysNome " & _
		          "FROM Sistemi, Permessi, Ruoli " & _
		          "WHERE (Sistemi.IdSistema = Permessi.IdSistema AND " & _
		          "       (Ruoli.IdSistema = Permessi.IdSistema AND " & _
		          "        Ruoli.IdRuolo = Permessi.IdRuolo)) " & _
		          " AND Permessi.IdUtente = " & Id_User
		              
		Set auths = DBc_s.Execute(authSQL)
		
		lastSys = ""
		insideSys = False
		lastRuolo = ""
		ret = ret & "<table><tr>"
		NoRows = True
		Do While Not auths.EOF 
			NoRows = False
			If auths("IdSistema") <> lastSys Then 
				If lastSys <> "" Then ret = ret & "</td></tr></table></td>"
				ret = ret & "<td style='border-right:1px solid gray; padding:2px'><table><tr><td><h4>" & auths("SysNome") & "</h4></td></tr>"
				lastSys = Int(auths("IdSistema"))
			End If

			lastRuolo = auths("IdRuolo")
			ret = ret & "<tr><td nowrap><h6>" & auths("Nome") & "</h6><td></tr>"

			Set funcs = DBc_s.Execute( _
				"SELECT * FROM Funzioni " &_
				"INNER JOIN Funzioni_Ruoli ON Funzioni.IdFunzione = Funzioni_Ruoli.IdFunzione " &_ 
				"WHERE Funzioni_Ruoli.IdSistema = " & auths("IdSistema") & " " & _
				"AND Funzioni_Ruoli.IdRuolo =  " & auths("IdRuolo") & " " & _
				"ORDER BY Funzioni_Ruoli.IdRuolo, Funzioni.Testo" )

			'Set funcs = DBc_s.Execute("SELECT * FROM Funzioni,Funzioni_Ruoli " &_
			'                        "WHERE Funzioni_Ruoli.IdSistema = " & auths("IdSistema") & " AND Funzioni_Ruoli.IdRuolo = " & auths("IdRuolo") &_
			'                        " AND Funzioni.IdFunzione = Funzioni_Ruoli.IdFunzione " & _ 
			'                        " ORDER BY Funzioni_Ruoli.IdRuolo, Funzioni.Testo" )
			
			Do While Not funcs.EOF 
				LinkChar = "?" 
				
				If InStr(funcs("Link"),"?") <> 0 Then LinkChar = "&"
				Id1str = ""
				If Not IsNull(auths("Id_1")) And auths("Id_1") <> "" Then Id1str = "&" & funcs("Map_Id_1") & "=" & auths("Id_1")
				Id2str = ""
				If Not IsNull(auths("Id_2")) And auths("Id_1") <> "" Then Id2str = "&" & funcs("Map_Id_2") & "=" & auths("Id_2")
				
				If Not IsNull(funcs("Map_Id_User")) Then 
					Userstr = funcs("Map_Id_User") & "=" & Id_User
				Else 
					Userstr = "Id_User=" & Id_User
				End If

				ret = ret & "<tr><td nowrap><a target='_top' href=""/gateway.asp?Id_User=" & Id_User & "&act=TO&fid=" & funcs("IdFunzione") & _
				                                                  "&sid=" & auths("IdSistema") & "&rid=" & auths("IdRuolo") & "&FR__=" & auths("IdRuolo") & """>" & funcs("Testo") & "</a></td></tr>"
				funcs.MoveNext
			Loop

			'ret = ret & "<hr noshade size=""1"">"
		
			auths.MoveNext
		Loop
		
		If Not NoRows Then ret = ret & "</td></tr></table></td></tr>"
		ret = ret & "</table>"
		
		getToolBoxLinks = ret
 End Function 
%>
<div id="ToolBoxSpacer"></div>
<table align="right" id="ToolBox">
	<tr>
		<td width="1%" valign="middle"><img src="/images/logohome.gif" onclick="popme(this)" width="134" height="43"></td>
		<td width="1%" style="border-right: 1px solid black; padding-right: 8px; "><span class="logotext">Sistema Effetti</span></td>
		<td width="1%" style="vertical-align: top; border-right: 1px solid black; padding-right: 4px;">
			<table>
				<tr>
					<td><img src="/images/home.gif" WIDTH="16" HEIGHT="16" onclick="top.location.href='/gateway.asp?id_user=<%=id_user%>&act=HOME';" style="cursor:hand"></td>
					<td><img src="/images/mail.gif" WIDTH="16" HEIGHT="16" onclick="top.location='mailto:alberto.segalini@fiditalia.it'" style="cursor:hand"></td>
					<td><img src="/images/help.gif" WIDTH="16" HEIGHT="16" onclick="showhelp()" style="cursor:hand"></td>
				</tr>
			</table>
			<input type="button" value="Ritorna" style="height:20px; width:100%; font:10px;" onclick="top.location.href = '<%=ReturnUrl%>'">
		</td>
		<td width="97%">   
			<div style="overflow: auto; height:450px" id="ToolBoxGatewayMenu" onmouseout="if (event.toElement!=this && !haveParent(event.toElement,this.id)) this.style.display='none'">
			<%=getToolBoxLinks%>
			</div>
		</td>
	</tr>
</table>

<script DEFER >
	function showhelp() {x = window.open("/HelpLauncher.asp?Id_User=<%=Id_User%>&Org=<%=Org%>&IdUra=<%=IdUra%>&Location=<%=Request.ServerVariables("SCRIPT_NAME")%>","Help","toolbar=no,location=no,directories=no,menubar=no,scrollbars=yes,resizable=yes,width=400,height=450"); x.focus();}							

	function haveParent(el,parId) {
		if (el==null) return false;
		while (el.parentElement != null) {
			if (el.parentElement.id == parId) return true;
			el = el.parentElement;
		}	
		return false;
	}
	
	function popme(button){
		m = document.getElementById("ToolBoxGatewayMenu");
		m.style.display = "block";
		m.style.pixelTop = event.offsetY - m.offsetHeight + 10;
		m.style.pixelLeft = event.offsetX - 10;
	}		

	function TBupd() {
		ToolBox.style.pixelTop = document.body.clientHeight + document.body.scrollTop - ToolBox.offsetHeight;
		ToolBox.style.pixelWidth = document.body.scrollWidth;
	}
</script>

<script DEFER >
	ToolBoxSpacer.style.pixelHeight = ToolBox.offsetHeight;
	TBupd();
</script>
<script FOR="window" EVENT="onresize">TBupd()</script>
<script FOR="window" EVENT="onscroll">TBupd()</script>

<script FOR="window" EVENT="onbeforeprint">
	document.all["ToolBox"].style.display = "none";
	var sb = document.getElementById("SelBox");
	if (sb!=null) { gSbDsp = sb.style.display; sb.style.display = "none"; }
	document.styleSheets[0].href = "/effetti_style_print.css";	
</script>
<script FOR="window" EVENT="onafterprint">
	document.all["ToolBox"].style.display = "block";
	var sb = document.getElementById("SelBox");
	if (sb!=null) sb.style.display = gSbDsp;
	document.styleSheets[0].href = "/effetti_style.css";	
</script>
