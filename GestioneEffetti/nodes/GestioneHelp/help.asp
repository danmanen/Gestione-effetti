<%
'§: id:154 § help:1 § cat:PAGE § ver:1.0
'*******************************************************
'*******************************************************
'  Id_User |
'*******************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<% DBopen %>
<% ImportGetPostVars %>
<html>
<head>
<link rel="stylesheet" type="text/css" href="/effetti_style.css">
</head>

<script src="/lib/lib_script_common.js" DEFER ></script>
<script>
function setsel(id) {
	s= document.all["sel"];
	
	if (s.value != "") 
		document.all["hlp"+s.value].style.color="black";
	
	s.value = (s.value != id) ? id : "";
	document.all["hlp"+id].style.color= (s.value == "") ? "black" : "red" ;
}
</script>
<%
BlanksPerLevel = 3

Sub SpitBlanks(level)
	s = String(level*BlanksPerLevel," ")
	Response.Write(s)
End Sub


Sub loopDrawTree (fold, level)
	Set i = DBc.Execute("EXEC GetBranch '" & fold & "',1")
	
	Do While Not i.EOF 
		
		Select Case i("category")
		Case "FOLD": 
			SpitBlanks level
			Response.Write("<img src=""/images/folder.gif""> " & i("name") & "<BR>")
			
			loopDrawTree i("parent") & "\" & i("name")  , level+1
		
		Case Else:
			SpitBlanks level
			%><span pg="" id="hlp<%=i("pageId")%>">[<%=i("pageId")%>] <% 
			%><a href="javascript:setsel(<%=Int(i("pageId"))%>)"><%=i("name")%></a><%
			%></span><span id="ass<%=i("pageId")%>"></span><br><%
		End Select
		i.MoveNext
	Loop

End Sub


'------------------------------------------- PAGE -------------------

Set rsRoot = DBc.Execute("GetHelpRoot",,adStoredProc)
root =  rsRoot("helpRoot")
root = Left(root,Len(root)-1)


%>
<h2>Pagine di Help</h2>
<input type=hidden name=sel>
<div align="left"> 
<pre><img src="/images/root.gif"> Help Root<BR><% loopDrawTree root,1 %></pre>
</div>
<% DBclose %>

</body>
</html>