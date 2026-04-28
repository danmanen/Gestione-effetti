<%
'§: id:153 § help:1 § cat:PAGE § ver:1.0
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

<%
BlanksPerLevel = 3

Sub SpitBlanks(level)
	s = String(level*BlanksPerLevel," ")
	Response.Write(s)
End Sub

Sub OutConflitti 
	Set i = DBc.Execute("GetConflicts",,adCmdStoredProc)
	
	'Il recordset non e' in grado di fornire il numero di record
	'(CountRecords = -1), quindi questo e' l'unico modo per contarli
	countConflicts = 0
	Do While Not i.EOF 
		countConflicts = countConflicts + 1
		i.MoveNext
	Loop

	Set free = CreateObject("Scripting.Dictionary")
	FindFreeIds countConflicts, free

	lastID = ""
	If Not CountConflicts = 0 Then 
		i.MoveFirst
		Do While Not i.EOF 

			If i("pageID") <> lastID Then
				%>[<%=i("pageId")%>]<br><%
				lastID = i("pageId")
			End If
			
			SpitBlanks(1)
			%><%=i("parent")%>\<%=i("name")%><br><%
			
			i.MoveNext
		Loop
	End If
End Sub

Sub FindFreeIds(needed,idlist)
	Set r = DBc.Execute("GetUsedIds",,asCmdStoredProc)
	
	found = 0 
	lastUsed = ""
	Do While Not r.EOF
		If lastUsed = "" Then lastUsed = r("pageId")
		
		For id=lastUsed+1 To r("pageId")-1
			idlist.Add found,id
			found = found + 1 
			If found = needed Then Exit Sub
		Next
		
		lastUsed = r("pageId") 
		r.MoveNext
	Loop
	
	For x = found To needed+1
		
		idlist.Add x,lastUsed+1
		lastUsed = lastUsed+1
	Next
	
End Sub
%>

<h3>Conflitti</h3>
<pre><% outConflitti %></pre>

<% DBclose %>