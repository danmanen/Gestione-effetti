<%
'§:  id:171 § cat:CODE § help:0 § ver:1.1 
%>
<%
bFatalError = FALSE
ctlAPPC.SendData(sStringToSend)
If ctlAPPC.PrimaryRC <> 0 Or ctlAPPC.SecondaryRC <> 0 Then
	bFatalError = TRUE
Else 
	sReceivedStr = ctlAPPC.ReceiveAndWait
	If ctlAPPC.PrimaryRC <> 0 Or ctlAPPC.SecondaryRC <> 0 Then
		bFatalError = TRUE
	Else 
		err = CutReceived()
		iNumRighe = int(CutReceived())
		
		ReturnCode = err		

	End If
End If

If bFatalError Then 
		Rc1 = ctlAPPC.PrimaryRC
		Rc2 = ctlAPPC.SecondaryRC
%>
		<!--#INCLUDE VIRTUAL="/include/appc_end.asp"-->
<%
        If Id_User = "" Then
			If Request.QueryString("Id_User") = "" Then
				Id_User = Request.Form("Id_User")
			Else
				Id_User = Request.QueryString("Id_User")
			End If
		End If
		
		sTarget = "/ErrorPage.asp?Id_User=" & Id_User
		sTarget = sTarget & "&Rc1=" & Rc1 & "&Rc2=" & Rc2
		
		sURL = Request.ServerVariables("URL")
		sTarget = sTarget & "&URL=" & sURL
		
		pageIsXT = InStr(1,sURL,"xt_",1)
		If pageIsXT <> 0 Then
			Response.Redirect(sTarget)
		Else
%>			
			<script language=javascript>window.top.location.href="<%=sTarget%>";</script>
<%
		End if 
End If
%>
