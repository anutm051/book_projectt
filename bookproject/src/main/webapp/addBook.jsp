<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<%@ page import="java.util.List" %>
<%@ page import="bookproject.dto.Book" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Management Dashboard</title>

<style>
/* ---------- General ---------- */
body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    background:#f4f6f9;
}

/* ---------- Navbar ---------- */
.navbar {
  background: linear-gradient(90deg,#6a11cb,#2575fc);
  display: flex;
  justify-content: space-between;
  padding: 15px 50px;
  align-items: center;
  color: white;
}

.navbar a {
  color: white;
  text-decoration: none;
  margin: 0 10px;
  font-weight: bold;
  transition: 0.3s;
}

.navbar a:hover {
  text-decoration: underline;
}

/* ---------- Hero ---------- */
.hero{
    background-image:url("https://images.pexels.com/photos/1106468/pexels-photo-1106468.jpeg?cs=srgb&dl=pexels-abby-chung-371167-1106468.jpg&fm=jpg");
    height:100vh; /* full screen */
    background-size:cover;
    background-position:center;
    display:flex;
    flex-direction:column;
    align-items:center;
    justify-content:center;
    position:relative;
    text-align:center;
}

.hero::before{
    content:"";
    position:absolute;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.5);
    top:0;
    left:0;
}

.hero-text{
    position:relative;
    color:white;
    font-size:28px;
    font-weight:bold;
    line-height:1.4;
    text-shadow:3px 3px 10px black;
    margin-bottom:30px;
    max-width:80%;
}

.hero button{
    position:relative;
    padding: 12px 25px;
    font-size:16px;
    font-weight:bold;
    border:none;
    border-radius:8px;
    background: linear-gradient(45deg,#ff7e5f,#feb47b);
    color:white;
    cursor:pointer;
    transition:0.3s;
}

.hero button:hover{
    transform:scale(1.05);
    box-shadow:0 8px 20px rgba(0,0,0,0.25);
}

/* ---------- Add Book Form ---------- */
.form-box{
    display:none; /* hidden initially */
    background:white;
    width:400px;
    margin:40px auto;
    padding:35px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.15);
    text-align:center;
}

.form-box h2{
    color:#2c3e50;
    margin-bottom:20px;
}

input{
    width:90%;
    padding:12px;
    margin:10px 0;
    border-radius:8px;
    border:1px solid #ccc;
    font-size:14px;
}

input:focus{
    border-color:#3498db;
    outline:none;
    box-shadow:0 0 6px rgba(52,152,219,0.5);
}

button.submit-btn{
    width:95%;
    padding:12px;
    border:none;
    border-radius:8px;
    background:linear-gradient(45deg,#ff7e5f,#feb47b);
    color:white;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
    transition:0.3s;
}

button.submit-btn:hover{
    transform:scale(1.05);
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
}

/* ---------- Book Cards ---------- */
.books-container {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 25px;
  padding: 20px;
}

.book-card {
  width: 200px;
  background: white;
  border-radius: 12px;
  box-shadow: 0 6px 15px rgba(0,0,0,0.15);
  overflow: hidden;
  transition: transform 0.3s, box-shadow 0.3s;
}

.book-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 12px 25px rgba(0,0,0,0.25);
}

.book-card img {
  width: 100%;
  height: 250px;
  object-fit: cover;
}

.book-card .info {
  padding: 15px;
  text-align: center;
}

.book-card .info h3 {
  margin: 5px 0;
  font-size: 18px;
  color: #2c3e50;
}

.book-card .info p {
  margin: 5px 0;
  color: #34495e;
  font-size: 14px;
}

.book-card .rating {
  color: #f1c40f;
  margin-top: 5px;
}

.book-card .btn {
  padding: 6px 10px;
  background: linear-gradient(45deg,#ff7e5f,#feb47b);
  color:white;
  font-weight:bold;
  border:none;
  border-radius:8px;
  cursor:pointer;
  transition: all 0.3s ease;
  margin-top: 8px;
  display: inline-block;
  text-decoration:none;
  font-size:13px;
}

.book-card .btn:hover {
  transform: scale(1.05);
  box-shadow: 0 8px 20px rgba(0,0,0,0.25);
}
</style>

<script>
function toggleForm() {
    const form = document.getElementById('addBookForm');
    if (!form) return;
    if (form.style.display === 'block') {
        form.style.display = 'none';
    } else {
        form.style.display = 'block';
        form.scrollIntoView({behavior: 'smooth'});
    }
}
</script>

</head>
<body>

<!-- Navbar -->
<div class="navbar">
  <div class="logo"> BookPortal</div>
  <div>
    <a href="fall">View Books</a>
    <a href="dall">Delete All</a>
    <a href="editBook.jsp">Edit Book</a>
  </div>
</div>

<!-- Hero -->
<div class="hero">
    <div class="hero-text">
         Book lovers, explore, discover, and fill your shelves with books that inspire.
    </div>
    <button type="button" onclick="toggleForm()"> Add Book</button>
</div>

<!-- Add Book Form -->
<div class="form-box" id="addBookForm">
<h2>Add New Book</h2>
<form action="i" method="post">
<input type="text" name="title" placeholder="Enter Book Title" required>
<input type="text" name="author" placeholder="Enter Author Name" required>
<input type="number" name="price" placeholder="Enter Price" required>
<button type="submit" class="submit-btn">Add Book</button>
</form>
</div>

<!-- Book Cards -->
<div class="books-container">
<%
    List<Book> list = (List<Book>) request.getAttribute("data");
    if(list != null){
        for(Book book : list){
%>
    <div class="book-card">
        <img src="https://images.pexels.com/photos/414422/pexels-photo-414422.jpeg" alt="Book cover">
        <div class="info">
            <h3><%= book.getTitle() %></h3>
            <p>By <%= book.getAuthor() %></p>
            <p>â¹<%= book.getPrice() %></p>
            <div class="rating">â­ â­ â­ â­ â</div>
            <a class="btn" href="editBook.jsp?id=<%= book.getId()%>&title=<%= book.getTitle()%>&author=<%= book.getAuthor()%>&price=<%= book.getPrice()%>">Edit</a>
            <a class="btn" href="did?id=<%= book.getId()%>">Delete</a>
        </div>
    </div>
<%
        }
    }
%>
</div>

</body>
</html>