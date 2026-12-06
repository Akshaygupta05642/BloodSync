function validateData(){
let name=document.getElementById("hName");
if(name.value.trim()===""){
alert("please enter full  hospital name");
return false;
}
let units=document.getElementById("bUnits");
let num=Number(units.value);
if(num<=0){
	alert("please enter a valid blood units");
	return false;
}
return true;
}
/**
 * 
 */