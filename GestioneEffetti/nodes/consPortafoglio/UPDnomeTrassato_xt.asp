<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars()

APPCopen

APPCsend "S","GIVETRAENTE", traId
APPCrecv "tIdStruttura", "tCognome", "tNome", "tTipologia", "tSesso", "tCodiceFiscale", _
    "tDataNascita", "tLuogoNascita", "tProvinciaNascita", _
    "tTipoDocumento", "Tnumerodoc", "tDataDocumento", "tLuogoRilascio", "tEnteRilascio", _
    "tVia_residenza", "tCAP_residenza", "tLocalita_residenza", "tComune_residenza", _
    "tProvincia_residenza", "tNazione_residenza", "tTel_residenza", "tAddettoIns"


APPCsend "S","UPDTRAENTE", traId,ucase(TcognomeNUOVO),ucase(TnomeNUOVO),"1", ucase(tSesso), _
    ucase(tCodiceFiscale),tDataNascita,ucase(tLuogoNascita),ucase(tProvinciaNascita), _
    ucase(tTipoDocumento),ucase(Tnumerodoc), tDataDocumento, ucase(tLuogoRilascio),ucase(tEnteRilascio), _
    ucase(tVia_residenza),tCAP_residenza, ucase(tLocalita_residenza), _
    ucase(tComune_residenza), ucase(tProvincia_residenza), _
    ucase(tNazione_residenza),ucase(tTel_residenza), "0",ucase(Addetto)
APPCrecvAPPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User)'Response.Redirect("ContrattoEffetti.asp?Id_User=" & Id_User & "&coOrg=" & coOrg & "&coTPro=" & coTPro & "&coIdC=" & coIdC & "&Org=" & Org & "&IdUra=" & IdUra)
%>