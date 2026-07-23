<!DOCTYPE html>
<html>
<head>
<title>Editable 3 Tab Website</title>

<style>
body {
  margin: 0;
  font-family: Arial, sans-serif;
  background: #eeeeee;
}

nav {
  background: #2563eb;
  display: flex;
  justify-content: center;
}

nav button {
  background: none;
  border: none;
  color: white;
  padding: 18px 30px;
  font-size: 18px;
  cursor: pointer;
}

nav button:hover {
  background: #1d4ed8;
}

.tab {
  display: none;
  padding: 30px;
  margin: 20px;
  background: white;
  border-radius: 15px;
}

.active {
  display: block;
}

.edit {
  cursor: text;
}

img {
  width: 250px;
  border-radius: 15px;
  cursor: pointer;
}

button.action {
  background: #2563eb;
  color: white;
  padding: 12px 20px;
  border-radius: 8px;
  border: none;
}

</style>

</head>

<body>


<nav>
<button onclick="openTab('home')">Home</button>
<button onclick="openTab('about')">About</button>
<button onclick="openTab('contact')">Contact</button>
</nav>


<div id="home" class="tab active">

<h1 class="edit" contenteditable="true">
Welcome To My Website
</h1>

<p class="edit" contenteditable="true">
This is the home page. Click this text to edit it.
</p>

<img id="mainImage"
src="https://via.placeholder.com/250"
onclick="changeImage()">

</div>



<div id="about" class="tab">

<h1 class="edit" contenteditable="true">
About Me
</h1>

<p class="edit" contenteditable="true">
Write anything here: your story, business information, hobbies, or projects.
</p>

<ul>
<li class="edit" contenteditable="true">My Skill 1</li>
<li class="edit" contenteditable="true">My Skill 2</li>
<li class="edit" contenteditable="true">My Skill 3</li>
</ul>

</div>



<div id="contact" class="tab">

<h1 class="edit" contenteditable="true">
Contact Page
</h1>

<p class="edit" contenteditable="true">
Email: your@email.com
</p>

<p class="edit" contenteditable="true">
Phone: 123-456-7890
</p>

<button class="action edit" contenteditable="true">
Send Message
</button>

</div>



<script>

function openTab(tabName){

let tabs=document.querySelectorAll(".tab");

tabs.forEach(tab=>{
tab.classList.remove("active");
});

document.getElementById(tabName)
.classList.add("active");

}


function changeImage(){

let newImage=prompt(
"Paste image URL:"
);

if(newImage){
document.getElementById("mainImage")
.src=newImage;
}

}

</script>


</body>
</html>
