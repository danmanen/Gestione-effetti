function date_JToFlat() {
	return "" + this.getFullYear() + 
	            ((this.getMonth()<9)?"0":"") + (this.getMonth()+1) + 
	            ((this.getDate()<10)?"0":"") + this.getDate();
	            
}
Date.prototype.toFlat = date_JToFlat;

String.prototype.toJDate = new Function(
	"return new Date(parseInt(this.substr(0,4),10) , parseInt(this.substr(4,2),10)-1 , parseInt(this.substr(6,2),10));");

function str_readFlat() {
	var fstr = this.match(/([0-9]{2})\/([0-9]{2})\/([0-9]{4})/);
	if (fstr==null || fstr.length != 4) return "";
	return fstr[3]+fstr[2]+fstr[1];	
}
String.prototype.readFlat = str_readFlat;


function fld_disp(fstr) {
	var regs   = ["AA","A","M","G"];
	var regrep = [[0,4],[2,2],[4,2],[6,2]];
	var rep = "";
	for (var i=0; i<regs.length; i++) {
		rep = this.substr(regrep[i][0],regrep[i][1]);
		fstr = fstr.replace(new RegExp("\\[" + regs[i] + "\\]","g"), rep );
	}	
	return fstr;
}              
String.prototype.disp = fld_disp; 

function availmodes(d,m) {
	if (d==28&&m==2) return ["D","E","T"];
	if (d==31) return ["E"];	
	if (d==30 && [4,6,9,11].have(m)) return ["D","E"];
	return ["D"];
}

function calcday(d,m,sm,mode) {
	if (d<=27 || ((d==28||d==29)&&sm!=2) ) return d;
	var mnts = new Array(31,28,31,30,31,30,31,31,30,31,30,31);
	if (d==31) return mnts[m-1];
	if (d==30) { 
		if (![4,6,9,11].have(sm)) return 30;
		else (mode=="E"||m==2) ? mnts[m-1] : 30; 
	}
 	if (d==28 && sm==2) {
		if (mode=="D") return 28;
		return (mode=="E") ? mnts[m-1] : 30; 
	}
}                              

function fld_addMonths (months,mode) { 
	var y = parseInt(this.substr(0,4));
	var m = sm = parseInt(this.substr(4,2)) ; m += months;
  if (m>12) { y = y + Math.floor(m/12); m = (m % 12); }
  var d = calcday(parseInt(this.substr(6,2)),m,sm,mode);
  
	return String(y)+pad(m)+pad(d);
}
String.prototype.addMonths = fld_addMonths;