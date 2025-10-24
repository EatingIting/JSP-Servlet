<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri ="jakarta.tags.core"%>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Document</title>
</head>
<style>
    .gugudan-table {
        border-collapse: collapse;
        margin-top: 20px;
        font-family: 'Arial', sans-serif;
    }
    .gugudan-table th, .gugudan-table td {
        border: 1px solid #ccc;
        padding: 8px 12px;
        text-align: center;
        min-width: 100px;
    }
    .gugudan-table th {
        background-color: #f4f4f4;
        font-weight: bold;
    }
</style>
<body>
    <%--
        jsp에서 자바코드를 사용하려면 <% %>를 사용해야되는데,
        자바의 제어문이나 값을 바로 받아서 사용할 수 있게 해주는 jstl 구문
    --%>
    <% String msg = (String)request.getAttribute("msg"); %>
    ${msg} <%-- EL문법 --%> <br>
    ${isMember} <br>
    ${list} <br>
    <%--<%
        boolean isMember = (boolean) request.getAttribute("isMember");
    %>
    <% if(isMember) { %>
        회원만 사용 가능한 컨텐츠 입니다.
    <% } %>--%>
    <c:if test="${isMember}">
        회원만 사용 가능한 컨텐츠 입니다.
    </c:if>

    <%--<%
        List<String> list = (List)request.getAttribute("list");
    %>

    <% for(String s : list) { %>
        <%= s %>
    <% } %>--%>

    <c:forEach var="a" items="${list}">
        ${a}
    </c:forEach>
    <hr>

    <c:forEach var="i" begin="1" end="10" step="1">
        ${i}
    </c:forEach>

    <hr>

    <h3>forEach문으로 구구단 2~9단 까지 출력</h3>
    <table class="gugudan-table">
        <tr>
            <c:forEach var="dan" begin="2" end="9">
                <th>${dan}단</th>
            </c:forEach>
        </tr>
        <c:forEach var="su" begin="1" end="9">
            <tr>
                <c:forEach var="dan" begin="2" end="9">
                    <td>
                            ${dan} X ${su} = ${dan * su}
                    </td>
                </c:forEach>

            </tr>
        </c:forEach>
    </table>
</body>
</html>