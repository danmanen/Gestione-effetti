<%
'§:  id:55 § cat:LIB § help:0 § ver:1.0 
%>
<%
Dim DBc
Dim DBc_s

Sub DBopen
	'
	' Apre il database soltanto se non e' gia' stato aperto, in modo da aumentare
	' l'efficenza
	'
	If IsEmpty(DBc) Then
		Set DBc = Server.CreateObject("ADODB.Connection")
        DBc.Open "Provider=SQLOLEDB;Data Source=MIMBASV195;Initial Catalog=DBEffetti;User ID=User_DBEffetti;Password=TFidiDBEffetti02;"
	End If
End Sub

Sub DBclose
	DBc.Close
	Set DBc = Nothing
	DBc = Empty
End Sub

Sub DBopen_sistemi
	'
	' Apre il database soltanto se non e' gia' stato aperto, in modo da aumentare
	' l'efficenza
	'
	If IsEmpty(DBc_s) Then
		Set DBc_s = Server.CreateObject("ADODB.Connection")
        DBc.Open "Provider=SQLOLEDB;Data Source=MIMBASV195;Initial Catalog=DBSistemi;User ID=User_DBSistemi;Password=TFidiDBSistemi02;"
	End If
End Sub

Sub DBclose_sistemi
	DBc_s.Close
	Set DBc_s = Nothing
	DBc_s = Empty
End Sub

%>

