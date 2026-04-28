<%
'§:  id:271 § cat:EXEC § help:0 § ver:1.1
'*********************************************************************
'	EXISTCONTRATTO      S	08	01	20011210				  
'	INSCONTRATTO        S	08	01	20011210				  
'	INSTRAENTE
'	UPDTRAENTE
'	INSEFFETTICAMB      S	08	01	20011210
'*********************************************************************
'  Org | TipoProdotto | IdC | IdAff | Id_User | 
'  Data | Importo | Divisa | TipoVal | StatoValore |
'  NumRic | DataRic | CapitaleRic | SpeseRic | 
'  StatoIncasso | ContoVers | DataVers | 
'  AssABI | AssCAB | AssConto |
'  EffProto | EffData |
'  RicData | RicTipo | RicEmitt | RicNum |
'  valTab | CountVals |
'*********************************************************************
%>
<!--#include virtual="/lib/lib_Globals.asp"-->
<!--#include virtual="/lib/lib_Utils.asp"-->
<!--#include virtual="/lib/lib_DB.asp"-->
<!--#include virtual="/lib/lib_APPC.asp"-->
<%
ImportGetPostVars()

APPCopen

APPCsend "S","UPDTRAENTE", traId,ucase(Tcognome),ucase(Tnome),"1", ucase(Tsesso), _
    ucase(TCodiceFiscale),Tdatanascita,ucase(Tluogonascita),ucase(Tprovincianascita), _
    ucase(Ttipo),ucase(Tnumerodoc), Tdatarilascio, ucase(Tluogorilascio),ucase(Tente), _
    ucase(tVia_residenza),Tcap_Residenza, ucase(Tlocalita_Residenza), _
    ucase(Tcomune_Residenza), ucase(Tprovincia_Residenza), _
    ucase(tNazione_residenza),ucase(Ttel_Residenza), "0",ucase(Addetto)
APPCrecvAPPCclose

Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User)'Response.Redirect("ContrattoEffetti.asp?Id_User=" & Id_User & "&coOrg=" & coOrg & "&coTPro=" & coTPro & "&coIdC=" & coIdC & "&Org=" & Org & "&IdUra=" & IdUra)
%>