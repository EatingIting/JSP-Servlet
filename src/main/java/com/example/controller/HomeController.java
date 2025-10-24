package com.example.controller;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Controller
public class HomeController {

    @RequestMapping("/")
    public String home(HttpServletRequest request, HttpServletResponse response) {
        System.out.println("HomeController 실행됨.");
        request.setAttribute("message", "컨트롤러에서 보낸 데이터!!!");
        return "home";
    }

    @RequestMapping("/jstl")
    public String jstl(HttpServletRequest request, HttpServletResponse response) {
        request.setAttribute("msg", "컨트롤러에서 보낸 jstml 메세지!!");
        request.setAttribute("isMember", true);
        List<String> list = Arrays.asList("a", "b", "c");
        request.setAttribute("list", list);
        return "jstl";
    }
}
