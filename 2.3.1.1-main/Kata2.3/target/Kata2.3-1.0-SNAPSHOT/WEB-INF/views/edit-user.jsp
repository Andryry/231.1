<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Edit User</title>
</head>
<body>
<h2>Edit User</h2>
<form action="${pageContext.request.contextPath}/edit" method="post">
    <input type="hidden" name="id" value="${user.id}">
    First Name: <input type="text" name="firstName" value="${user.firstName}" required><br>
    Last Name: <input type="text" name="lastName" value="${user.lastName}" required><br>
    Email: <input type="email" name="email" value="${user.email}" required><br>
    Age: <input type="number" name="age" value="${user.age}"><br>
    <input type="submit" value="Update User">
</form>
<a href="${pageContext.request.contextPath}/">Back to List</a>
</body>
</html>