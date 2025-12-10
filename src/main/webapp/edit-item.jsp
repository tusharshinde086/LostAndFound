<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.lnf.model.Item" %>
<%
Item item = (Item) request.getAttribute("item");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Item</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f5f5f5;
        margin: 0;
        padding: 0;
        text-align: center;
    }

    h2 {
        background-color: #4CAF50;
        color: white;
        padding: 20px 0;
        margin: 0;
    }

    form {
        background-color: white;
        display: inline-block;
        margin-top: 30px;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0,0,0,0.2);
        text-align: left;
    }

    label, input, textarea, select {
        display: block;
        width: 100%;
        margin-bottom: 15px;
        font-size: 16px;
    }

    input[type="text"], textarea, select {
        padding: 8px;
        border: 1px solid #ccc;
        border-radius: 4px;
        box-sizing: border-box;
    }

    input[type="submit"] {
        background-color: #4CAF50;
        color: white;
        border: none;
        padding: 12px 25px;
        border-radius: 5px;
        cursor: pointer;
        font-weight: bold;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background-color: #45a049;
    }
</style>
</head>
<body>

<h2>Edit Lost/Found Item</h2>

<form action="ItemServlet" method="post">
    <input type="hidden" name="id" value="<%=item.getId()%>">

    <label>Item Name:</label>
    <input type="text" name="itemName" value="<%=item.getItemName()%>" required>

    <label>Description:</label>
    <textarea name="description" rows="4" cols="30" required><%=item.getDescription()%></textarea>

    <label>Status:</label>
    <select name="status" required>
        <option value="lost" <%= "lost".equals(item.getStatus()) ? "selected" : "" %>>Lost</option>
        <option value="found" <%= "found".equals(item.getStatus()) ? "selected" : "" %>>Found</option>
    </select>

    <label>Contact:</label>
    <input type="text" name="contact" value="<%=item.getContact()%>" required>

    <input type="submit" value="Update Item">
</form>
</body>
</html>
