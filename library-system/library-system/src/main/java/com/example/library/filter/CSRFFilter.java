package com.example.library.filter;

import com.example.library.util.CSRFUtil;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class CSRFFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpSession session = httpRequest.getSession();
        
        if (session.getAttribute("csrf_token") == null) {
            CSRFUtil.generateToken(session);
        }
        
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}