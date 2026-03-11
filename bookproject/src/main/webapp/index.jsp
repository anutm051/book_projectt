<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Portal</title>

<style>

body{
margin:0;
font-family:'Segoe UI',sans-serif;
height:100vh;

background:linear-gradient(rgba(0,0,0,0.65),rgba(0,0,0,0.65)),
url("https://images.pexels.com/photos/1106468/pexels-photo-1106468.jpeg");

background-size:cover;
background-position:center;
display:flex;
justify-content:center;
align-items:center;
color:white;
}

/* Main container */
.container{
text-align:center;
background:rgba(0,0,0,0.55);
padding:60px;
border-radius:15px;
box-shadow:0 10px 40px rgba(0,0,0,0.7);
}

/* Heading */
h1{
font-size:45px;
margin-bottom:10px;
letter-spacing:1px;
}

.tagline{
font-size:18px;
margin-bottom:40px;
color:#ddd;
}

/* Buttons container */
.buttons{
display:flex;
gap:20px;
justify-content:center;
flex-wrap:wrap;
}

/* Buttons */
button{
padding:14px 28px;
font-size:16px;
font-weight:bold;
border:none;
border-radius:10px;
cursor:pointer;
color:white;

background:linear-gradient(45deg,#6a11cb,#2575fc);

transition:all 0.3s ease;
box-shadow:0 5px 15px rgba(0,0,0,0.4);
}

button:hover{
transform:scale(1.08);
box-shadow:0 10px 25px rgba(0,0,0,0.6);
}

/* Responsive */
@media(max-width:600px){
h1{
font-size:32px;
}

.container{
padding:40px;
}

}

</style>
</head>

<body>

<div class="container">

<h1>Welcome Book Lovers</h1>

<p class="tagline">
Serve your hunger for reading by exploring and managing your favorite books.
</p>

<div class="buttons">

<a href="addBook.jsp">
<button> Open Dashboard</button>
</a>



</div>

</div>

</body>
</html>
