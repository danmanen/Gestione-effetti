<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<body onload="document.forms[0].Numero.focus();">

<h2>FIX chiusura distinta con 3° protesto consecutivo</h2>


<form action="fixDistintaRescue.asp" method="POST" class="autoform">

<table>
	<col class="t"><col><col class="t"><col>
	<tr>
		<td>Anno:</td>
		<td><input type="text" value="<%=year(now()) %>" name="Anno" class="in" val="txt" req="1" blurChk="0" size="4" label="Anno distinta"></td>							
        <td>Numero:</td>
		<td><input type="text" name="Numero" class="in" val="txt" req="0" blurChk="0" size="8" label="Numero distinta"></td>
	</tr>
	<tr>
		<td class="buttonbox" align="center" colspan="4">
			<input type="submit" value="PROCEDI">	  					
		</td>
	</tr>
</table>				

</form>
</body>
</html>
