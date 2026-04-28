<%
'§:  id:173 § cat:CODE § help:0 § ver:1.1 
%>
<%
Set resAPPC = CreateObject("Scripting.Dictionary")


Set ctlAPPC = Server.CreateObject("Appc.AppcConn")

ctlAPPC.LocalTPName		= "APPN"
ctlAPPC.RemoteTPName	= sTPName
ctlAPPC.LocalLUAlias		= sLocalLU
ctlAPPC.RemoteLUAlias	= sPartnerLU
ctlAPPC.ModeName			= sModeName
ctlAPPC.UserId					= sUserID
ctlAPPC.Passwd				= sPassword

'ctlAPPC.LogLevel				= "DEBUG"
ctlAPPC.LogLevel				= sLogLevel
'ctlAPPC.LogName			= "c:\appc\appc_eff" &  "_" & DataAS400( date() ) & ".log"
ctlAPPC.LogName				= sLogName
'ctlAPPC.ConvSecurity		= sConvSecurity
'ctlAPPC.EndType				= sEndType
ctlAPPC.BufLen					= iBufLen
ctlAPPC.Timeout				= iTimeOut
ctlAPPC.Convert				= 1

%>

