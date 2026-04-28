<%
'§:  id:112 § cat:EXEC § help:0 § ver:1.0 
'*********************************************************************
' INSDISTINTAEFFETTI    S  06  01  20010919
' UPDDISTINTARESO       S  06  01  20010919
' UPDEFFETTIDARESO      S  01  01  20010219  
'*********************************************************************
' Id_User | Org | IdUra | IdDest |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars

DBopen_Sistemi
Addetto = ReadAddetto(Id_User)
DBclose_Sistemi

ImportPackedVars IdDest, Array("OrgDest","IdUraDest"), "|"

DescCluster = ""
IF CodiceCartolarizzazione <> "" THEN
    select case CodiceCartolarizzazione
        case "S0100"
            DescCluster = "S0100 - ANACAP (e/e FBS)"
        case "S0200"
            DescCluster = "S0200 - HOIST (e/e TRC)"
    end select      
END IF

'response.Write CodiceCartolarizzazione & " - " & DescCluster: response.end

APPCopen

APPCsend "S", "INSDISTINTAEFFETTI" , Addetto
APPCrecv "Anno","Numero"

APPCsend "S", "UPDDISTINTARESO" , Anno,Numero,Org,IdUra,OrgDest,IdUraDest,DescCluster,Addetto
APPCrecv 

IF CodiceCartolarizzazione <> "" THEN
    'distinta di resi di effetti ceduti
    APPCsend "S","UPDEFFDARESOCEDUTI", "B",OrgDest,IdUraDest,Anno,Numero,CodiceCartolarizzazione,Addetto
    APPCrecv 
ELSE
    'distinta di resi di effetti normali, non ceduti
    APPCsend "S","UPDEFFETTIDARESO", "B",OrgDest,IdUraDest,Anno,Numero,Addetto
    APPCrecv 
END IF
APPCclose

Response.Redirect("DistResoLista.asp?" & PackIdInfo)
%>