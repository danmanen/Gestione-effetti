<%
'§:  id:175 § cat:CODE § help:0 § ver:1.1 
%>
<!--#include VIRTUAL="/include_util/open_DB.asp"-->
<SCRIPT language="JScript" runat="Server">
function DateTimeNow() {
	d = new Date();
	return  "" + (d.getMonth()+1) + "-" + d.getDate() + "-" + d.getFullYear() + " " + 
          d.getHours() + ":" + d.getMinutes() + ":" + d.getSeconds() + "." + d.getMilliseconds();
}
</SCRIPT>
<%

ctlAPPC.TPStarted()
ctlAPPC.Allocate()
%>
