function doFolder(Fold,isHelp) {
	for (var i=0;i<foldEx.length;i++) if (String(Fold.Name) == foldEx[i]) return;

  if (!isHelp && Fold.Name=="help") isHelp = true;

	var sSQL = "INSERT INTO [SiteMap] ([pageId],[name],[parent],[category],[wantHelp],[version],[revision]) VALUES (" +
            "NULL,'" + Fold.Name + "'," +
            "'" + Fold.ParentFolder + "'," +
            "'FOLD',0,0,0)";
	DBc.Execute(sSQL);
	
	var e = new Enumerator(Fold.SubFolders);
	for (;!e.atEnd();e.moveNext()) doFolder(e.item(),isHelp);

	e = new Enumerator(Fold.Files);
	for (;!e.atEnd();e.moveNext()) doFile(e.item(),isHelp);

}

function doFile (File,isHelp) {
	var ext = String(File.Name).substr(String(File.Name).indexOf(".")+1);
	if (ext=="asp"&&File.Name!="test.asp") {
		var txt = File.OpenAsTextStream(1);
    if (!txt.atEndOfStream) txt.ReadLine(); else l = null;
    if (!txt.atEndOfStream) var l = txt.ReadLine(); else l = null;
		if (l==null || l.indexOf("§:")==-1) {
			sSQL = "INSERT INTO [SiteMap] ([name],[parent],[category],[wantHelp]) VALUES (" +
            "'" + File.Name + "'," +
            "'" + File.ParentFolder + "'," +
            "'ERR',0)" ;
      DBc.Execute(sSQL);
		}
    else {
			var tmpS = l.replace("§:","").replace("'","").split("§");
			var el = [];
			for (var i=0;i<tmpS.length;i++) { 
				var tmpB = tmpS[i].split(":"); 
				el[tmpB[0].replace(/\s/g,"")] = tmpB[1].replace(/\s/g,""); 
			}
			if (isHelp) el["cat"] = "HELP";
			sSQL = "INSERT INTO [SiteMap] ([pageID],[name],[parent],[category],[wantHelp],[version],[revision]) VALUES (" +
			            el["id"] + "," + 
			            "'" + File.Name + "'," +
			            "'" + File.ParentFolder + "'," +
			            "'" + el["cat"] + "'," +
			            el["help"] + "," +
                  el["ver"].split(".")[0] + "," +
                  el["ver"].split(".")[1] + ")";
      DBc.Execute(sSQL);
                        
			txt.Close();
		}	
	}
}

function date_JToFlat() {
	return "" + this.getFullYear() + 
	            ((this.getMonth()<9)?"0":"") + (this.getMonth()+1) + 
	            ((this.getDate()<10)?"0":"") + this.getDate() + 
	            ((this.getHours()<10)?"0":"") + this.getHours() + 
	            ((this.getMinutes()<10)?"0":"") + this.getMinutes() + 
	            ((this.getSeconds()<10)?"0":"") + this.getSeconds() +
	            ((this.getMilliseconds()<10)?"0":"") + ((this.getMilliseconds()<100)?"0":"") + this.getMilliseconds();
	            
}
Date.prototype.toFlat = date_JToFlat;

function flatDate_toJDate() {
	return new Date(parseInt(this.substr(0,4),10) , parseInt(this.substr(4,2),10)-1 , parseInt(this.substr(6,2),10)  , 
	                parseInt(this.substr(8,2),10) , parseInt(this.substr(10,2),10)  , parseInt(this.substr(12,2),10) , 
						 parseInt(this.substr(14,3),10)   );
}
String.prototype.toJDate = flatDate_toJDate;

fs = new ActiveXObject("Scripting.FileSystemObject");
path = WScript.ScriptFullName.substring(0,WScript.ScriptFullName.lastIndexOf("\\"));
gtxt = fs.CreateTextFile("c:\\this_is_a_test.txt");

DBc = new ActiveXObject("ADODB.Connection");
DBc.Open("Provider=MSDASQL;DSN=effetti_Pre;UID=effetti_prod;PWD=prod_effetti");

rs = DBc.Execute("SELECT * FROM [SiteConfig]");
root = String(rs("root"));
helproot = String(rs("helproot"));
lastupd = String(rs("lastupdate"));

foldEx = ["_vti_cnf","_vti_bin","_vti_log","_vti_txt","_vti_pvt","_private","_ScriptLibrary",
          "dev","images","testtools"];

DBc.Execute("DELETE FROM SiteMap")

DBc.Execute("UPDATE [SiteConfig] SET [IsUpdating] = 1")
gtxt.WriteLine("start");
try { doFolder(fs.GetFolder(root),false); } catch (e) { gtxt.WriteLine(e.description); gtxt.WriteLine(e.line); }
gtxt.WriteLine("end");
DBc.Execute("UPDATE [SiteConfig] SET [IsUpdating] = 0, [LastUpdate]= '" + new Date().toFlat())

rs.Close();
DBc.Close();
gtxt.Close();

						