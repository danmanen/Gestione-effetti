<%@ language="JScript" %>
<body onselectstart="return (event.srcElement.id.substr(0,3) != 'btn')">
<%
/*
k = new ActiveXObject("WScript.Shell");
k.Run ("%windir%\\system32\\cscript.exe \"c:\\temp\\tests\\x.js\"",3);

k = new ActiveXObject("Scripting.FileSystemObject");
k.CreateTextFile("c:\\temp\\tests\\foo.txt");
*/

foldEx = ["_vti_cnf","_vti_bin","_vti_log","_vti_txt","_vti_pvt","_private","_ScriptLibrary",
          "dev","help","images","testtools",];
nRoot = "K:\\";
oRoot = "C:\\InetPub\\wwwroot\\"

gCount = 0;
function doFolder(Fold) {
	for (var i=0;i<foldEx.length;i++) if (String(Fold.Name) == foldEx[i]) return;
	
	Response.Write("[FOLD] " + Fold.Path + "<br>");

	var e = new Enumerator(Fold.SubFolders);
	for (;!e.atEnd();e.moveNext()) doFolder(e.item());

	e = new Enumerator(Fold.Files);
	for (;!e.atEnd();e.moveNext()) doFile(e.item());

}

function doFile (File) {
	var ext = String(File.Name).substr(String(File.Name).indexOf(".")+1);
	if (ext=="asp"&&File.Name!="test.asp") {
		var txt = File.OpenAsTextStream(1);
    if (!txt.atEndOfStream) txt.ReadLine(); else l = null;
    if (!txt.atEndOfStream) var l = txt.ReadLine(); else l = null;
		if (l==null || l.indexOf("§:")==-1) Response.Write("[ILLEGAL HEADER]<br>");
    else {
			var tmpS = l.replace("§:","").replace("'","").split("§");
			var el = [];
			for (var i=0;i<tmpS.length;i++) { 
				var tmpB = tmpS[i].split(":"); 
				el[tmpB[0].replace(/\s/g,"")] = tmpB[1].replace(/\s/g,""); 
			}
			for (i in el) Response.Write("[" + i + "]=[" + el[i] + "]");
			Response.Write("[NEWID]=[" + cntId + "]");

			%>	
			<span id="btn_<%=gCount%>" onclick="fn_<%=gCount%>.style.display=(fn_<%=gCount%>.style.display=='none')?'inline':'none'">[+]</span>
			<span id="fn_<%=gCount%>" style="display:none"><%=String(File.Path).replace(oRoot,nRoot)%></span>
			<br>		    
	    <%    
			wantHelp = (el["cat"]=="PAGE")?"1":"0";

			txt.Close();
			/*
			txt = File.OpenAsTextStream(1);
			alltxt = txt.ReadAll().replace(/ver:[0-9\.]+/,"ver:1.0");
			txt = File.OpenAsTextStream(2);									
			txt.Write(alltxt);
			txt.Close();
      */
			cntId++;
		}	

		gCount++;
	}
}

cntId = 50;	
k = new ActiveXObject("Scripting.FileSystemObject");
//doFolder(k.GetFolder(Server.MapPath("/")));


oShell = new ActiveXObject("WScript.Shell");
cmd = "cscript //T:0 \"" + Server.MapPath("/") + "\\update_help.js\"";
Response.Write(cmd + "<br>");
Response.Write(oShell.Run(cmd,1,true));


%>                         