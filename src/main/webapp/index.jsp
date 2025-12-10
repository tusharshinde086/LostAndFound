<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Lost & Found</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f5f5f5;
        margin: 0;
        padding: 0;
        display: flex;
        flex-direction: column;
        align-items: center;
        min-height: 100vh;
    }

    h2 {
        background-color: #4CAF50;
        color: white;
        padding: 25px 50px;
        margin: 50px 0 40px 0;
        border-radius: 8px;
        text-align: center;
        font-size: 32px;
        box-shadow: 0 4px 6px rgba(0,0,0,0.2);
    }

    .menu {
        display: flex;
        flex-direction: column;
        gap: 20px;
        align-items: center;
    }

    a {
        display: inline-block;
        padding: 15px 40px;
        background-color: #4CAF50;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        font-weight: bold;
        font-size: 18px;
        transition: 0.3s;
        text-align: center;
    }

    a:hover {
        background-color: #45a049;
        transform: translateY(-2px);
        box-shadow: 0 3px 6px rgba(0,0,0,0.2);
    }

    footer {
        margin-top: auto;
        padding: 15px 0;
        color: #555;
        font-size: 14px;
        text-align: center;
    }
</style>
</head>
<body>

<h2>Lost & Found Management</h2>

<div class="menu">
    <a href="ItemServlet?action=LIST">View Items</a>
    <a href="add-item.jsp">Add Item</a>
</div>

<footer>
    &copy; 2025 Lost & Found Management System
</footer>

</body>
</html>
