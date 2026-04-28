<%
'§:  id:52 § cat:PAGE § help:1 § ver:1.0 
%>
<%
Function InsertSelBox (target)
	%>
	<div onmouseover="a('SelBox').style.display='block'"><%
		%><img src="/images/sela.gif" onclick='selbox("a",a("<%=target%>"))' width="7" height="13" border="0"><%
		%><img src="/images/seln.gif" onclick='selbox("n",a("<%=target%>"))' width="7" height="13" border="0"><%
		%><img src="/images/seli.gif" onclick='selbox("i",a("<%=target%>"))' width="7" height="13" border="0"><%
	%></div>
	<div id="SelBox" onmouseout="if (event.toElement!=this && !haveParent(event.toElement,this.id)) this.style.display='none'">				
		<b>Opzioni di Selezione</b>
		<li><a href="javascript:void(0)" onclick='selbox("a",a("<%=target%>")); a("SelBox").style.display="none";'>Seleziona Tutto</a></li>
		<li><a href="javascript:void(0)" onclick='selbox("n",a("<%=target%>")); a("SelBox").style.display="none";'>Svuota Selezione</a></li>
		<li><a href="javascript:void(0)" onclick='selbox("i",a("<%=target%>")); a("SelBox").style.display="none";'>Inverti Selezione</a></li>
	</div>		
	<%
End Function
%>
<script language="JScript">
	function selbox(mode,group) {
		if (typeof(group)=="undefined") return;
		if (typeof(group.length)=="undefined")
		{
			if (group.type=="checkbox") {
				if (mode=="a") { group.checked = true; }
				if (mode=="n") { group.checked = false; }
				if (mode=="i") { group.checked = (group.checked) ? false : true; }
			}
		}
		else
		{
			for (i=0;i<group.length;i++) {
				e = group[i];
				if (e.type=="checkbox") {
					if (mode=="a") { e.checked = true; continue; }
					if (mode=="n") { e.checked = false; continue; }
					e.checked = (e.checked) ? false : true; 
				}
			}
		}
	} 
</script>

          