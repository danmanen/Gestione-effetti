<%
'§:  id:137 § cat:CODE § help:0 § ver:1.1 
%>
<SCRIPT>
<%
'***************************************************************************
'                      ********* ATTENZIONE **********
'Se si include questa pagina normalmente nessuna delle funzioni JavaScript
'che contiene vengono inculse. 
'Per includere una funzione in una pagina e' necessario,nella pagina stessa, 
'prima della #include definire la variabile
'INCLUDE_[nome]__ = 1
'dove [nome] e' il nome della funzione da includere.
'***************************************************************************

If INCLUDE_VALIDATE_EMPTY__ = 1 Then 
%>
function ValidateEmpty(field, fieldname) 
{
if ( field.value.length == 0 ) {alert("Errore: " + fieldname + " e' un campo obbligatorio"); return false;}
return true;
}
<%
End If 

If INCLUDE_IS_NUMERO__ = 1 Then 
%>
function IsNumero(field, fieldname)
{
var re = /[^0-9]+/;
if (re.exec(field.value) != null) { alert("Errore: " + fieldname + " e' un campo numerico"); return false; }
return true;
}
<%
End If 

'*****************************************************************************
'                                  -- Is[Qualcosa]--
' Verifica che un dato sia effettivamente del tipo specificato nel nome della
' funzione. Lancia un alert di errore in caso il dato non sia valido.
'
' field = Object() che deve avere la proprieta' "value" pari al dato da 
'         verificare (es. un <INPUT> di una <FORM> ma anche un Object creato on
'         the fly)
' div = divisa (String) (vale solo per IsValuta) per cui il field.value deve essere verificato.
' fieldname = (String) descrizione di field da immettere nell'eventuale alert.
'*****************************************************************************

If INCLUDE_IS_VALUTA__ = 1 Then
%>
function IsValuta(field, div, fieldname)
{
<%'se EUR controlla : numero o virgola OR non abbia piu' di una virgola OR non ci sia una virgola senza numeri prima%>
var re = (div == "LIT") ? /[^0-9]+/ : /[^0-9,]+|,.*,|^,/ ;
if (re.exec(field.value) != null) { alert("Errore: " + fieldname + " non e' un campo valuta valido per la divisa " + div); return false; }
return true;
}
<%
End If 

If INCLUDE_IS_PERCENT__ = 1 Then
%>
function IsPercent(field, fieldname, maxint)
{
<%'controlla : numero o virgola OR non abbia piu' di una virgola OR non ci sia una virgola senza numeri prima%>
var re = /[^0-9,]+|,.*,|^,/ ;
if (re.exec(field.value)!= null || (field.value.split(",")[0].length > maxint)) { alert("Errore: " + fieldname + " non e' una percentuale valida"); return false; }
return true;
}
<%
End If 

If INCLUDE_IS_CARATTERE__ = 1 Then 
%>
function IsCarattere(field, fieldname)
{
var re = /[^ \t\n\rA-Z0-9a-z_\.\$\'\-\/\\\?\!\:\,\(\)\%£=\#\*\[\]\&\@\;ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏĞÑÒÓÔÕÖØÙÚÛÜİŞßàáâãäåæçèéêëìíîïğñòóôõöøùúûüış\^]+/;
if (re.exec(field.value) != null) { alert("                              Errore:\n" + fieldname + " non puo' contenere il carattere di\ndoppio apice (\") nè altri caratteri speciali."); return false; }
return true;
}
<%
End If

If INCLUDE_IS_DATA__ = 1 Then 
%>
function IsData(field, fieldname)
{
var re = new RegExp("^[0-9]{2}/[0-9]{2}$");
if (re.exec(field.value) != null) field.value += "/" + <%=Year(Date())%> ; 
re = new RegExp("^([0-9]{2})/([0-9]{2})/([0-9]{4})$");
if (re.exec(field.value) != null) {
	var g=RegExp.$1; var m=RegExp.$2; var a=RegExp.$3;
	if (a < 2100 && a > 1900 && g < 32 && g > 0) {                                    //<%'anni, mesi, giorni nei range massimi%>
	    if (m == 1 || m == 3 || m == 5 || m == 7 || m == 8 || m == 10 || m == 12) return true;  //<%'mesi da 31 gg%>
	    else if ((m == 4 || m == 6 || m == 9 || m == 11) && g != 31) return true;    //<%'mesi da 30 gg%>
						else if ((m == 2 && g == 29 && (a%4) == 0) || (m == 2 && g < 29)) return true;  //<%'febbraio negli anni bisestili (max 29gg) %>
	}
}
alert("Errore: " + fieldname + " non e' una data valida"); 
return false;
}
<%
End If 

If INCLUDE_VALORE_MINIMO__ = 1 Then 
%>
function ValoreMinimo(field, fieldname, minimo)
{
if (field.value <= minimo) {alert("Errore: " + fieldname + " deve essere maggiore di " + minimo); return false;}
return true;
}
<%
End If 

If INCLUDE_CONFRONTA_DATE__ = 1 Then 
%>
function ConfrontaDate(Data1, Data2)
{
var data;
var err = 0;
data = new Date();

if (data.getYear() == 99) {anno ="1999";}
else 	{anno= data.getYear();}

if (Data1.value.length == 5) 	{Data1.value = Data1.value + "/" + anno;}
if (Data2.value.length == 5) 	{Data2.value = Data2.value + "/" + anno;}

giornoInizio			= 		Data1.value.substring(0,2);
meseInizio 			=		Data1.value.substring(3,5);
annoInizio			=		Data1.value.substring(6,10);

giornoFine			= 		Data2.value.substring(0,2);
meseFine 			=		Data2.value.substring(3,5);
annoFine				=		Data2.value.substring(6,10);

if (annoInizio > annoFine) err = 1;
if (meseInizio > meseFine && annoInizio == annoFine ) err = 2;
if (giornoInizio > giornoFine &&  meseInizio == meseFine &&  annoInizio == annoFine) err = 3;

if ( err != 0 )  {alert("Errore: non sono date valide "); return false;}
return true;
}
<%
End If

'*******************************************************************
'// Verifica che Data sia posteriore al valore del parametro
'// formato data: gg/mm(/aaaa)
'// formato Posteriore: aaaammgg
'*******************************************************************

If INCLUDE_DATA_POSTERIORE__ = 1 Then 
%>
function DataPosteriore(Data, Posteriore)
{
var data;
var err = 0;
oggi = new Date();

if (oggi.getYear() == 99) {anno ="1999";}
else 	{anno=oggi.getYear();}
if (Data.value.length == 5) 	{Data.value = Data.value + "/" + anno;}

giorno			= 		Data.value.substring(0,2);
mese 			=		Data.value.substring(3,5);
anno			=		Data.value.substring(6,10);

giornoC			= 		Posteriore.substring(6,8);
meseC 			=		Posteriore.substring(4,6);
annoC			=		Posteriore.substring(0,4);

if (annoC > anno) err = 1;
if (meseC > mese && annoC == anno ) err = 2;
if (giornoC > giorno &&  meseC == mese &&  annoC == anno) err = 3;

if ( err != 0 )  {alert("Errore: non è una data valida  "); return false;}
return true;
}
<%
End If 

'*******************************************************************
'// Verifica che Data sia precedente al valore del parametro
'// formato data: gg/mm(/aaaa)
'// formato Anteriore: aaaammgg
'*******************************************************************

If INCLUDE_DATA_POSTERIORE__ = 1 Then 
%>
function DataAnteriore(Data, Anteriore)
{
var data;
var err = 0;
oggi = new Date();

if (oggi.getYear() == 99) {anno ="1999";}
else 	{anno=oggi.getYear();}
if (Data.value.length == 5) 	{Data.value = Data.value + "/" + anno;}

giorno			= 		Data.value.substring(0,2);
mese 			=		Data.value.substring(3,5);
anno				=		Data.value.substring(6,10);

giornoC			= 		Anteriore.substring(6,8);
meseC 			=		Anteriore.substring(4,6);
annoC			=		Anteriore.substring(0,4);

if (annoC < anno) err = 1;
if (meseC < mese && annoC == anno ) err = 2;
if (giornoC < giorno &&  meseC == mese &&  annoC == anno) err = 3;

if ( err != 0 )  {alert("Errore: non è una data valida  "); return false;}
return true;
}
<%
End If
%>
</SCRIPT>