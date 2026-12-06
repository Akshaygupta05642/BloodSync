
function validateData(){
let name=document.getElementById("fName");
if(name.value.trim()===""){
alert("please enter full name");
return false;
}
let city=document.getElementById("cityName");
if(city.value.trim()===""){
alert("please enter city");
return false;
}
let num=document.getElementById("mnumber");
if(num.value.trim().length!==10|| isNaN(num.value.trim())){
	alert("please enter a 10 digit number");
	return false;
}
return true;
}
