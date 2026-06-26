<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customers List</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    background:#f4f6f9;
    padding:40px;
}

.container{
    width:90%;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0px 0px 15px rgba(0,0,0,0.1);
}

h1{
    text-align:center;
    margin-bottom:20px;
    color:#333;
}

.btn{
    text-decoration:none;
    padding:10px 20px;
    border-radius:5px;
    color:white;
    font-weight:bold;
}

.register-btn{
    background:#28a745;
}

.update-btn{
    background:#007bff;
}

.delete-btn{
    background:#dc3545;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

th,td{
    border:1px solid #ddd;
    padding:12px;
    text-align:center;
}

th{
    background:#343a40;
    color:white;
}

tr:nth-child(even){
    background:#f8f9fa;
}
</style>

</head>
<body>

<div class="container">

    <h1>Customer Management System</h1>

    <a href="registrationForm" class="btn register-btn">
        Register Customer
    </a>

    <table>

        <tr>
            <th>ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>City</th>
            <th>Actions</th>
        </tr>

        <c:forEach items="${customers}" var="customer">

            <tr>
                <td>${customer.id}</td>
                <td>${customer.firstName}</td>
                <td>${customer.lastName}</td>
                <td>${customer.city}</td>

                <td>

                    <a href="updateCustomer?id=${customer.id}"
                       class="btn update-btn">
                        Update
                    </a>

                    <a href="deleteCustomer?id=${customer.id}"
                       class="btn delete-btn"
                       onclick="return confirm('Are you sure?')">
                        Delete
                    </a>

                </td>
            </tr>

        </c:forEach>

    </table>

</div>

</body>
</html>