<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- 1. Подключаем библиотеку тегов Spring --%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<html>
<head>
    <title>Add User</title>
    <style>
        /* Небольшой стиль, чтобы ошибки сразу бросались в глаза */
        .error-message {
            color: red;
            font-size: 12px;
            margin-left: 10px;
        }
    </style>
</head>
<body>
<h2>Add New User</h2>

<form:form action="${pageContext.request.contextPath}/add" method="post" modelAttribute="user">

    <div>
        First Name:
            <form:input path="firstName" />
             <form:errors path="firstName" cssClass="error-message" />
    </div>
    <br>

    <div>
        Last Name:
        <form:input path="lastName" />
        <form:errors path="lastName" cssClass="error-message" />
    </div>
    <br>

    <div>
        Email:
            <form:input path="email" />
        <form:errors path="email" cssClass="error-message" />
    </div>
    <br>

    <div>
        Age:
            <form:input path="age" type="number" />
        <form:errors path="age" cssClass="error-message" />
    </div>
    <br>

    <input type="submit" value="Add User">
</form:form>

<br>
<a href="${pageContext.request.contextPath}/">Back to List</a>
</body>
</html>