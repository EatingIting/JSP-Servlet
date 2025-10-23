<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>bye jsp</title>
    <style>
        a {
            text-decoration: none;
            color: blue;
        }
    </style>
</head>
<body>
    <h3>경로 확인하기</h3>

    <a href="../../index.jsp">index.jsp 이동 (상대경로)</a>
    <a href="/index.jsp">index.jsp 이동 (절대경로)</a>
    <a href="../../hello">HelloServlet (상대경로)</a>
    <a href="/hello">HelloServlet (절대경로)</a>
</body>
</html>
