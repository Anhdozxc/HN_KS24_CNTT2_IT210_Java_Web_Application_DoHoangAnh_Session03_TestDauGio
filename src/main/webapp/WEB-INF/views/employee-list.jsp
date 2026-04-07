<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: dohoa
  Date: 07/04/2026
  Time: 7:40 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Danh sach nhan vien</title>
</head>
<body>
<h2>Danh sach nhan vien</h2>
<table border="1">
    <tr>
        <th>ID</th>
        <th>Ten</th>
        <th>Phong ban</th>
        <th>Luong</th>
        <th>Danh gia</th>
    </tr>
    <c:forEach var = "e" items="${employees}">
        <tr>
            <td>${e.id}</td>
            <td>${e.fullnamename}</td>
            <td>${e.department}</td>
            <td>${e.salary}</td>
            <td>
                <c: choose>
                    <c:when test="${e.salary} >= 10000">
                        Muc luong cao
                    </c:when>
                    <c:otherwise>Muc luong co ban</c:otherwise>
                </c: choose>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>
