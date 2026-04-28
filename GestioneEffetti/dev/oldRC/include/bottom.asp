<%
'§:  id:178 § cat:CODE § help:0 § ver:1.1 
%>
<%
Id_User = Request.QueryString("Id_User")
If Len(Id_User) = 0 Then Id_User = Request.Form("Id_User")
%>
<!--#INCLUDE VIRTUAL="/include_util/global_var.asp"-->
<!--#INCLUDE VIRTUAL="/include_util/open_db.asp"-->
<%
If Id_User = "" Then 
	sLogo = "Both"
Else
	sSQL = "SELECT R1 FROM UtentePermessi WHERE id_user = "&Id_User
	Set rsRuolo = Connection.Execute(sSQL)
		
	Select Case rsRuolo("R1")
	Case 1,7,8: sLogo = "Both"
	Case 2,5,6: sLogo = "Soge"
	Case 3,4:   sLogo = "Fidi"
	Case Else:  sLogo = "Both"
	End Select
End If
%>
<BR>
<hr color=white size=1>
<font color=white>
<center>
<%If sLogo = "Both" OR sLogo = "Fidi" Then%>
	<b>Fiditalia S.p.a</b><br>
<%Else%>
	<b>Sogefactor S.r.l</b><br>
<%End If%>
	Sede Centrale<br>
	Via Silva, 36 - 20149 Milano<br>
	Tel. 02.4301.1&nbsp;&nbsp;&nbsp;&nbsp;
	Fax 02.4301.2400
</center>
</font>