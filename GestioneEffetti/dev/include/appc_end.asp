<%
'§:  id:174 § cat:CODE § help:0 § ver:1.1 
%>
<!--#INCLUDE virtual="/include_util/open_DB.asp"-->
<SCRIPT language="JScript" runat="Server">
function DateTimeNow() {
	d = new Date();
	return  "" + (d.getMonth()+1) + "-" + d.getDate() + "-" + d.getFullYear() + " " + 
          d.getHours() + ":" + d.getMinutes() + ":" + d.getSeconds() + "." + d.getMilliseconds();
}
</SCRIPT>
<%
' /// APPC_Id_User, APPC_datenow e APPC_page sono stati definiti in appc_start.asp
	
APPC_enddate = DateTimeNow()

sSQL = "UPDATE APPCStats SET deallocation = '" + APPC_enddate + "' " + _
			 " WHERE id_user = " + APPC_id_user + " AND allocation = '" + APPC_datenow + "'"

Connection.Execute(sSQL)

' Chiusura del canale WinNT --> AS400
'ctlAPPC.DeAllocate()

' Chiusura del canale IIS --> SNA server
'ctlAPPC.TPEnded()

' Viene distrutto l'oggetto dictionary
' usato nella funzione GetAll per il recupero dei dati dal buffer APPC
Set resAPPC = Nothing 

' Viene distrutto l'oggetto che implementa la comunicazione APPC
Set ctlAPPC = Nothing 
%>