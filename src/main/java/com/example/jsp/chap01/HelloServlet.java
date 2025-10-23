package com.example.jsp.chap01;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

// TODO: /hello 요청을 처리하는 서블릿
@WebServlet("/hello") //브라우저에서 hello 요청을 받아서 get메서드로 연결함
public class HelloServlet extends HttpServlet {

    //get 요청을 받는 메서드
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("hello서블릿 실행됨");
        //적절한 자바코드를 수행하고, 요청과 응답을 처리할 수 있음
        //TODO: 서블릿 코드 작성
        String uri = req.getRequestURI();
        System.out.println("요청주소 : " + uri);
        //클라이언트에서 보낸 파라미터 값을 받을 수 있음.
        String name = req.getParameter("name"); //화면에서 input태그의 name값이 들어감
        String id = req.getParameter("id");
        System.out.println("파라미터값 : " + name);
        System.out.println("id파라미터값 : " + id);
        System.out.println("=====================");

        // 응답
        // 응답을 보낼때에는 응답에 대한 데이터 타입, 인코딩 형식을 작성을 함 content-type 이라고 한다.
        resp.setContentType("text/html; charset=UTF-8");
        PrintWriter out = resp.getWriter();
        out.println("<h3>서블릿에서 응답보낸 HTML 입니다.</h3>");
        out.println("<h3>문자열로 작성하기 참 힘들다!</h3>");

        //
    }
}


