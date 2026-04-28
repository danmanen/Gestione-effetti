<%
'§:  id:51 § cat:PAGE § help:1 § ver:1.0 
%>
<%
Sub InsertAlert (Text,aType)
If aType = "" Then aType = "E"
%>
	<table class="alert al<%=aType%>" onclick="this.style.display='none'">
		<tr>
			<td style="width:11px;vertical-align:top;"><img src="/images/close_button.gif" width="11" height="12" border="0"></td>
			<td><%=Text%></td>
			<td style="width:11px;vertical-align:top;"><img src="/images/close_button.gif" width="11" height="12" border="0"></td>
		</tr>
	</table>
<%
End Sub
%>