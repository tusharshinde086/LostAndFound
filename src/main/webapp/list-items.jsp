<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.lnf.model.Item" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>List Items</title>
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

    table {
        margin: 30px auto;
        border-collapse: collapse;
        width: 90%;
        background-color: white;
        box-shadow: 0 0 10px rgba(0,0,0,0.2);
        border-radius: 5px;
        overflow: hidden;
    }

    th, td {
        padding: 12px 15px;
        border: 1px solid #ddd;
        text-align: center;
    }

    th {
        background-color: #4CAF50;
        color: white;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    a {
        color: white;
        background-color: #4CAF50;
        padding: 6px 12px;
        text-decoration: none;
        border-radius: 4px;
        font-size: 14px;
        transition: 0.3s;
    }

    a:hover {
        background-color: #45a049;
    }

    .add-link {
        display: inline-block;
        margin: 20px 0;
        padding: 12px 25px;
        background-color: #4CAF50;
        color: white;
        text-decoration: none;
        border-radius: 5px;
        font-weight: bold;
        transition: 0.3s;
    }

    .add-link:hover {
        background-color: #45a049;
    }
</style>
</head>
<body>

<h2>Lost/Found Items List</h2>

<table>
    <tr>
        <th>ID</th><th>Name</th><th>Description</th><th>Status</th><th>Contact</th><th>Action</th>
    </tr>
<%
List<Item> list = (List<Item>) request.getAttribute("items");
if (list != null && !list.isEmpty()) {
    for(Item item : list){
%>
<tr>
    <td><%=item.getId()%></td>
    <td><%=item.getItemName()%></td>
    <td><%=item.getDescription()%></td>
    <td><%=item.getStatus()%></td>
    <td><%=item.getContact()%></td>
    <td>
        <a href="ItemServlet?action=EDIT&id=<%=item.getId()%>">Edit</a> |
        <a href="ItemServlet?action=DELETE&id=<%=item.getId()%>" onclick="return confirm('Are you sure?');">Delete</a>
    </td>
</tr>
<%
    }
} else {
%>
<tr><td colspan="6" style="text-align:center;">No items found.</td></tr>
<%
}
%>
</table>

<a href="add-item.jsp" class="add-link">Add New Item</a>

</body>
</html>
