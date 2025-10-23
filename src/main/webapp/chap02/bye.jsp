<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>bye jsp</title>
    <style>
        a {
            list-style: none;
            text-decoration: none;
            color: blue;
        }
    </style>
</head>
<body>
<%
    String msg = (String)request.getAttribute("msg");
%>

    <h3>bye 페이지로 이동.</h3>
    <p><%= msg %>
    <a href="../bye_ok.jsp">이동하기</a>
</body>
</html>
