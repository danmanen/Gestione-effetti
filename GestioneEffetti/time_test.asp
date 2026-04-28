<!--#INCLUDE VIRTUAL="/lib/lib_Globals.asp" -->
<!--#INCLUDE VIRTUAL="/lib/lib_DB.asp"-->
<%
DBopen 

Set rs = DBc.Execute("SELECT [TimeStamp] FROM [Sessione]")
Response.Write(rs("TimeStamp"))

DBclose
%>