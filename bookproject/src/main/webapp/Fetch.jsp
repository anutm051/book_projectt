<%@ page import="java.util.List" %>
<%@ page import="bookproject.dto.Book" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Books - Dark Vibrant</title>

<style>
body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    background:#121212; /* dark background */
    color:white;
}

/* ---------- Navbar ---------- */
.navbar {
  background: #1f1f1f;
  display: flex;
  justify-content: space-between;
  padding: 15px 50px;
  align-items: center;
  color: white;
  box-shadow: 0 4px 10px rgba(0,0,0,0.5);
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

/* ---------- Page Header ---------- */
.header{
    text-align:center;
    padding:30px 0;
    font-size:28px;
    font-weight:bold;
    text-shadow:2px 2px 6px #000;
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
  width: 220px;
  background: linear-gradient(135deg,#2c2c2c,#1a1a1a); /* dark gradient */
  border-radius: 15px;
  overflow: hidden;
  box-shadow: 0 8px 20px rgba(0,0,0,0.5);
  transition: transform 0.3s, box-shadow 0.3s;
  padding:20px;
  text-align:center;
  color:white;
}

.book-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 15px 30px rgba(0,0,0,0.7);
}

.book-card h3 {
  font-size: 18px;
  margin: 10px 0 5px 0;
  color:#ffffff;
}

.book-card p {
  font-size: 14px;
  margin: 5px 0;
  color:#cccccc;
}

.rating {
  color: #f1c40f;
  margin: 5px 0 10px 0;
}

/* ---------- Buttons ---------- */
.btn {
  display: inline-block;
  padding: 8px 12px;
  margin: 5px 5px 0 5px;
  font-size: 13px;
  font-weight:bold;
  border:none;
  border-radius:8px;
  cursor:pointer;
  color:white;
  text-decoration:none;
  background: linear-gradient(45deg,#6a11cb,#2575fc);
  transition: transform 0.3s, box-shadow 0.3s;
}

.btn:hover{
  transform: scale(1.05);
  box-shadow: 0 8px 20px rgba(0,0,0,0.7);
}
</style>
</head>

<body>

<!-- Navbar -->
<div class="navbar">
  <div class="logo"> BookPortal</div>
  <div>
    <a href="index.jsp">Dashboard</a>
    <a href="dall">Delete All</a>
  </div>
</div>

<!-- Header -->
<div class="header">
     Book Lovers Dark Library
</div>

<!-- Book Cards -->
<div class="books-container">
<%
    List<Book> list = (List<Book>) request.getAttribute("data");
    if(list != null && !list.isEmpty()){
        for(Book book : list){
%>
    <div class="book-card">
        <h3><%= book.getTitle() %></h3>
        <p>By <%= book.getAuthor() %></p>
        <p><%= book.getPrice() %></p>
        
        <a class="btn" href="editBook.jsp?id=<%= book.getId()%>&title=<%= book.getTitle()%>&author=<%= book.getAuthor()%>&price=<%= book.getPrice()%>">Edit</a>
        <a class="btn" href="did?id=<%= book.getId()%>">Delete</a>
        
    </div>
<%
        }
    } else {
%>
    <p style="text-align:center; font-size:18px; color:#aaa;">No books available yet. Add some!</p>
<%
    }
%>
</div>

</body>
</html>