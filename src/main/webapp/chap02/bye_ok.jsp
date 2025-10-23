<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>bye_ok.jsp</title>
    <style>
        a {
            text-decoration: none;
            color: blue;
        }
    </style>
</head>
<body>
    <%
        String msg = (String)request.getAttribute("msg");
    %>

    <h3>bye ok 결과페이지 입니다.</h3>

    <p><%= msg %>

        <%--<a href="chap02/bye.jsp">서블릿요청(절대경로)</a>--%>
        <a href="../bye.jsp">서블릿요청(상대경로)</a>
</body>
</html>
