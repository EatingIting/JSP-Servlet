<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>jsp페이지</title>
</head>
<body>
    jsp태그 사용가능
    <%
        //자바코드를 적을 수 있음.
        String name = "홍길자";
        int age = 20;

        if(name.equals("홍길자")) {
            out.println("안녕하세요!!");
        } else {
            out.println("당신은 누구입니까?");
        }
    %>

    <% if(age >= 21) {%>
        <h3>성인 입니다! <%= age %>세 입니다.</h3>
    <% } else {%>
        <h3>미성년자 입니다!<%= age %>세 입니다.</h3>
    <% } %>
</body>
</html>
