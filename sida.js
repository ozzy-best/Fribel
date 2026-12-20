(function(){var L=["sv","en","ar"],s;try{s=localStorage.getItem("klyra_lang")}catch(e){}var lang=L.indexOf(s)>-1?s:"sv";
function set(l,save){lang=l;if(save){try{localStorage.setItem("klyra_lang",l)}catch(e){}}var d=document.documentElement;d.lang=l;d.dir=l==="ar"?"rtl":"ltr";
document.querySelectorAll("[data-l]").forEach(function(e){e.hidden=e.getAttribute("data-l")!==l});
document.querySelectorAll(".lb button").forEach(function(b){b.classList.toggle("on",b.getAttribute("data-set")===l)});
var t=document.body.getAttribute("data-t-"+l);if(t)document.title=t}
document.querySelectorAll(".lb button").forEach(function(b){b.addEventListener("click",function(){set(b.getAttribute("data-set"),true)})});
document.querySelectorAll("[data-back]").forEach(function(a){a.addEventListener("click",function(e){try{if(history.length>1&&document.referrer&&new URL(document.referrer).origin===location.origin){e.preventDefault();history.back()}}catch(x){}})});
set(lang,false)})();
