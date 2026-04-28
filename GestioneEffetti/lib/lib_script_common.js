function a(id) { return document.all[id]; }
function ndef(v) { return typeof(v)=="undefined"; }
function sDisp(el,isDisp) { el.style.display = (isDisp)?"inline":"none"; }
function newEl(tag,props) {
	el = document.createElement(tag);
	for (p in props) el.setAttribute(p,props[p]);
	return el;
}

function radioSel(r) {
	if (r==null||ndef(r)) return new Object;
	if (ndef(r.length)) return r;
	for(i=0;i<r.length;i++) if (r[i].checked) return r[i];
	return new Object;
}

function popwin(url,width,height) {
	return window.open(url,null,"height="+height+",width="+width+",directories=0,location=0,menubar=0,status=0,toolbar=0,resizable=1,scrollbars=1");
}            

function pad(n,l) { 
	if (arguments.length == 1) l = 2;  n = String(parseInt(n)); 
	while (n.length<l) n = "0"+n; return n;
}

function str_trim() { return this.replace(/^\s+/g,'').replace(/\s+$/g,''); }
String.prototype.trim = str_trim;     
