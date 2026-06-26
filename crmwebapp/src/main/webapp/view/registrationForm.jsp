<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Form</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:linear-gradient(135deg,#4facfe,#00f2fe);
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.container{
    width:500px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0px 0px 15px rgba(0,0,0,0.2);
}

h1{
    text-align:center;
    margin-bottom:20px;
    color:#333;
}

.form-group{
    margin-bottom:15px;
}

label{
    display:block;
    margin-bottom:5px;
    font-weight:bold;
    color:#444;
}

input{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;
    font-size:15px;
}

input:focus{
    outline:none;
    border-color:#4facfe;
    box-shadow:0 0 5px rgba(79,172,254,0.5);
}

button{
    width:100%;
    padding:12px;
    background:#28a745;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
    transition:0.3s;
}

button:hover{
    background:#218838;
}

.back-btn{
    display:block;
    text-align:center;
    margin-top:15px;
}

.back-btn a{
    text-decoration:none;
    color:#007bff;
    font-weight:bold;
}
</style>

</head>
<body>

<div class="container">

    <h1>
        ${customer.id == null ? 'Register Customer' : 'Update Customer'}
    </h1>

    <form:form action="saveCustomer"
               method="post"
               modelAttribute="customer">

        <!-- Hidden field required for update -->
        <form:hidden path="id"/>

        <div class="form-group">
            <label>First Name</label>
            <form:input path="firstName" required="true"/>
        </div>

        <div class="form-group">
            <label>Last Name</label>
            <form:input path="lastName" required="true"/>
        </div>

        <div class="form-group">
            <label>City</label>
            <form:input path="city" required="true"/>
        </div>

        <button type="submit">
            ${customer.id == null ? 'Register Customer' : 'Update Customer'}
        </button>

    </form:form>

    <div class="back-btn">
        <a href="customersList">Back to Customers List</a>
    </div>

</div>

</body>
</html>