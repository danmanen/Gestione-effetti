<%
'§:  id:270 § cat:EXEC § help:0 § ver:1.1
'*********************************************************************
'	EXISTCONTRATTO      S	08	01	20011210				  
'	INSCONTRATTO        S	08	01	20011210				  
'	INSTRASSATO					S	08	01	20011210			
'	UPDTRASSATO         S	08	01	20011210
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

APPCsend "S","UPDDATASCADEFFETTO", coOrg, coTPro, coIdC, eIdV, DataAS400(DataScad), Id_UserAPPCrecv'Response.Write("UPDDATASCADEFFETTO$" & cstr(coOrg) & "$" & coTPro & "$" & coIdC & "$" & eIdV & "$" & DataAS400(DataScad) & "$" & Id_User & "$")'Response.End
APPCclose'Response.Write("tutto ok")
'Response.Redirect("ContrattoEffetti.asp?Id_User=" & Id_User & "&coOrg=" & coOrg & "&coTPro=" & coTPro & "&coIdC=" & coIdC& " &IdUra=" & IdUra & "&Org=" & coOrg)
'Response.Redirect("ContrattoEffetti.asp?Id_User=" & Id_User & "&coOrg=" & coOrg & "&coTPro=" & coTPro & "&coIdC=" & coIdC & "&Org=" & coOrg & "&IdUra=" & IdUra)
Response.Redirect("../xt_nodeExit.asp?Id_User=" & Id_User) '& "&Org=" & cStr(Org) 
%>