
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Book</title>
<style>
body{font-family:'Segoe UI',sans-serif; background:#f4f6f9;}
.form-box{
    background:white;
    width:400px;
    margin:50px auto;
    padding:35px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.15);
    text-align:center;
}
input{
    width:90%;
    padding:12px;
    margin:10px 0;
    border-radius:8px;
    border:1px solid #ccc;
    font-size:14px;
}
button{
    width:95%;
    padding:12px;
    border:none;
    border-radius:8px;
    background:linear-gradient(45deg,#ff7e5f,#feb47b);
    color:white;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
}
button:hover{
    transform:scale(1.05);
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
}
</style>
</head>
<body>

<div class="form-box">
<h2>✏️ Edit Book</h2>
<form action="update">
<input type="hidden" name="id" value="<%= request.getParameter("id") %>">
<input type="text" name="title" value="<%= request.getParameter("title") %>" required>
<input type="text" name="author" value="<%= request.getParameter("author") %>" required>
<input type="number" name="price" value="<%= request.getParameter("price") %>" required>
<button>Update Book</button>
</form>
</div>

</body>
</html>