<html>
	<head>
		<link rel="stylesheet" type="text/css" href="/effetti_style.css">		<link rel="stylesheet" type="text/css" href="/effetti_style.css" media="print">
		<script>			window.onafterprint = chiudi			function chiudi()			{				window.setInterval('window.close()',50)
			}		</script>
		<style>			@media print
			{				.noprint				{
					visibility:hidden				}
			}		</style>			</head>
	<body>
		<div id="dest"></div>
		<script>
			dest.innerHTML = "<br><table class='lista'>" + opener.sorg<%=Request("Ref")%>.innerHTML + "</table>";
			window.print();
		</script>
	</body>
</html>
