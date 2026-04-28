<SCRIPT language="JavaScript">
var w;

function pop() { 
	closew();
	w = window.open("openbox.asp?id_user=<%=Id_user%>");
	wait();
	w.top.master = this;
	w.focus();
}
</SCRIPT>
<SCRIPT language="VBScript">
Sub wait()
	On Error Resume Next
	Do While w.top.document.all("state").value <> "ok"
		
	Loop
End Sub
Sub closew()
	On Error Resume Next
	w.close()
End Sub
</SCRIPT>
<body>
<INPUT type=button onclick="pop()" value="open">
<br>
<br>
<input type=text name=ABI value=""><br>
<input type=text name=CAB value=""><br>

</body>