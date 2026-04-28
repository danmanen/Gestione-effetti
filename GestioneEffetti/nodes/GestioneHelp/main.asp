<%
'§: id:156 § help:1 § cat:PAGE § ver:1.0
'*******************************************************
'*******************************************************
'  Id_User |
'*******************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% ImportGetPostVars %>

<SCRIPT LANGUAGE=javascript>
bInit = true;
appMode = ""

function setMode(mode) {
	switch (mode) {
	case "help":
		if (!bInit) panel.location.href="help.asp?id_user=<%=id_user%>";
		break;
	case "bad":
		panel.location.href="broken.asp?id_user=<%=id_user%>";
		break;
	case "conf":
		panel.location.href="conflitti.asp?id_user=<%=id_user%>";
		break;
	case "free":
		panel.location.href="liberi.asp?id_user=<%=id_user%>";
		break;
	case "update":
		panel.location.href="update.asp?id_user=<%=id_user%>";
		break;
	}
	appMode = mode;
}

function init() {
	setMode("help");
	bInit=false;
}
</SCRIPT>

<frameset rows="*,55" onload='init();' style="border:0px" border="0">
	<frameset cols="50%,50%" border="0">
		<frame name="tree" src="tree.asp?id_user=<%=id_user%>" style="border-right:1px solid black">
		<frameset rows="*,5%" border="0">
			<frame name="panel" src="help.asp?id_user=<%=id_user%>" style="border:0px">
			<frame name="tool" src="toolbar.asp?id_user=<%=id_user%>" style="border-top:1px solid black">
		</frameset>
	</frameset>
	<frame src="tbox.asp?id_user=<%=Id_user%>">
</frameset>


