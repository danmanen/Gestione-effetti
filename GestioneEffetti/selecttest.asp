<SCRIPT>
	function showval() {
		alert(document.all("foo").value)
	}
</SCRIPT>

<SCRIPT for="window" event="onload">
showval();
</SCRIPT>

<SELECT name=foo>
	<OPTION value=1>one</OPTION>
	<OPTION value=2>two</OPTION>
	<OPTION value=3>three</OPTION>
</SELECT>

<input type=button onclick=showval()>
