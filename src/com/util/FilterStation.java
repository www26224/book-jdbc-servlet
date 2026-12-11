package com.util;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

@WebFilter("/main.jsp")
public class FilterStation extends HttpServlet implements Filter {
    private FilterConfig filterConfig;
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        Filter.super.init(filterConfig);
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain filterChain) throws IOException, ServletException {
        HttpSession session = ((HttpServletRequest)request).getSession();
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        if (session.getAttribute("username")==null){
            PrintWriter out = response.getWriter();
            out.print("<script type='text/javascript'>"
                    + "alert('请先登录！');"
                    + "window.location.href='login.jsp';"
                    + "</script>");
        }else{
            filterChain.doFilter(request,response);
        }

    }
    public void destroy(){}
}
