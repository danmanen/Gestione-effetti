<%
'§: id:158 § help:1 § cat:PAGE § ver:1.0
'*******************************************************
'*******************************************************
'  Id_User |
'*******************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% ImportGetPostVars %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>
<%
BlanksPerLevel = 3
HelpRoot = ""

Sub SpitBlanks(level)
	s = String(level*BlanksPerLevel," ")
	Response.Write(s)
End Sub

Sub buildHelpList()
	Set i = DBc.Execute("EXEC GetHelpAssoc")	
	Do While Not i.EOF 
		If Not PagesForHelp.Exists("i"&i("pageID")) Then
			x = i("helpID")
			PagesForHelp.Add "i"&i("pageID"),x
		End If
		i.MoveNext
	Loop
End Sub


Sub loopDrawTree (fold, level)
	Set i = DBc.Execute("EXEC GetBranch '" & fold & "',1")
	
	Do While Not i.EOF 
		
		Select Case i("category")
		Case "FOLD": 
			If LCase(i("parent") & "\" & i("name") & "\") <> LCase(HelpRoot) And _
			   i("name") <> "content" And _
			   i("name") <> "xt"      Then
			   
				SpitBlanks level
				%><img src="/images/folder.gif"> <%=i("name")%><BR><%
			
				loopDrawTree i("parent") & "\" & i("name")  , level+1
			End If		
		Case Else:
			SpitBlanks level
			
			tmpH = ""
			If PagesForHelp.Exists("i"&i("pageId")) Then 
				If PagesForHelp("i"&i("pageId")) = -1 Then
					tmpH = ""
				Else
					tmpH = PagesForHelp("i"&i("pageId"))
				End If

				%><span hlp="<%=tmpH%>" id="pg<%=Int(i("pageId"))%>"><% 
				%>[<%=i("pageId")%>] <%
				%><a href="javascript:assoc(<%=Int(i("pageId"))%>)"><%
				%><%=i("name")%></a></span><%
				If Not tmpH = "" Then tmpH = "&nbsp;=> [" & tmpH & "]"
				%><span id="ass<%=Int(i("pageId"))%>"><%=tmpH%></span><br><%
			Else
				%>[<%=i("pageId")%>] <%
				%><%=i("name")%><%
				%></a><span id="ass<%=Int(i("pageId"))%>"></span><br><%
			End If
		End Select
		i.MoveNext
	Loop

End Sub

DBopen
rsUp = DBc.Execute("SELECT [IsUpdating] FROM [SiteConfig]")
If rsUp("IsUpdating") = 1 Then
	%>
	L'aggiornamento delle liste e' in corso in background.<br>
	L'operazione potrebbe richiedere qualche minuto per essere completata.<br>
	Finche' questa operazione non viene completata non e' possibile visualizzare la struttura del sito.
	</body>
	</html>
	<%
	DBclose
	Response.End
End If

Set rsRoot = DBc.Execute("GetSiteRoot",,adStoredProc)
root =  rsRoot("root")
root = Left(root,Len(root)-1)

Set rsRoot = DBc.Execute("GetHelpRoot",,adStoredProc)
HelpRoot =  rsRoot("helpRoot")

Set PagesForHelp = CreateObject("Scripting.Dictionary")
BuildHelpList

%>
<SCRIPT LANGUAGE=javascript>
function dicKeys (a) {return (new VBArray(a.Keys())).toArray();}    

var listAss = new ActiveXObject("Scripting.Dictionary");
<%
For Each id In PagesForHelp
	If PagesForHelp(id) <> -1 Then
		%>listAss.Add("<%=id%>",<%=PagesForHelp(id)%>);<%
	End If 
Next
%>

function assoc(id) {
	if (top.appMode == "help") {
		sel = top.panel.document.all["sel"];
		document.all["pg"+id].hlp = sel.value;
		if (sel.value=="") {
			document.all["ass"+id].innerHTML = "";
			if (listAss.Exists("i"+id)) listAss("i"+id) = -1;
		}
		else {
			document.all["ass"+id].innerHTML = "&nbsp;=> [" + sel.value + "]"; 
			if (listAss.Exists("i"+id)) listAss("i"+id) = sel.value;
			else listAss.Add("i"+id,sel.value);
		}
	}
}

function postAss() {
	d = document.frmAss.elements["data"];
	l = dicKeys(listAss);
	for (i=0; i<listAss.Count; i++) d.value += l[i].replace("i","") + "=" + listAss(l[i]) + "#";
	document.frmAss.submit();	
}

</SCRIPT>

<h2>Struttura Sito</h2>
<div align="left">
<pre><%
%><img src="/images/root.gif"> Root<br><% loopDrawTree root,1 %>
</pre>
</div>

<center><input type="button" onclick="postAss()" value="Conferma"></center>

<form name=frmAss action="xt/xt_setHelp.asp" method="POST">
	<input type=hidden name=Id_User value="<%=Id_User%>">
	<input type=hidden name=data value="">
</form>

<script>
	var sel = new Object();
</script>

<% DBclose %>

</body>
</html>