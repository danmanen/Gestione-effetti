<%
'§: id:62 § help:1 § cat:PAGE § ver:1.0
'**************************************************************************
'**************************************************************************
'  Id_User | TPName | LocalLUAlias | PartnerLU | ModeName | UserID |
'  Passwd | LogLevel | LogName | BufLen | TimeOut |
'**************************************************************************
%>
<!--#INCLUDE VIRTUAL="/lib/lib_Globals.asp" -->
<!--#INCLUDE VIRTUAL="/lib/lib_DB.asp"-->
<!--#INCLUDE VIRTUAL="/lib/lib_Utils.asp"-->
<% 
ImportGetPostVars

DBopen
DBc.Execute("UPDATE appc SET "					          & _
						"   TPName =       '" & Tpname			  & _
						"', LocalLUALias = '" & LocalLUALias	& _
						"', PartnerLU =    '" & PartnerLU			& _
						"', ModeName =     '" & ModeName		  & _
						"', UserID =       '" & UserID				& _
						"', Passwd =       '" & Passwd				& _
						"', LogLevel =     '" & LogLevel		  & _
						"', LogName =      '" & LogName			  & _
						"', BufLen =        " & BufLen				& _
						" , TimeOut =       " & TimeOut       )
DBclose

Response.Redirect("appc.asp?Id_User=" & Id_User )
%>
