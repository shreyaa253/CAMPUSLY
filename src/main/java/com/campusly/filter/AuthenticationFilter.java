package com.campusly.filter;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter(urlPatterns = {"/student/*", "/admin/*"})
public class AuthenticationFilter implements Filter {

    @Override
    public void doFilter(
            jakarta.servlet.ServletRequest request,
            jakarta.servlet.ServletResponse response,
            FilterChain chain
    ) throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String requestURI = req.getRequestURI();
        String contextPath = req.getContextPath();

        HttpSession session = req.getSession(false);

        // Allow the admin login page without authentication
        if (requestURI.equals(contextPath + "/admin/login")) {
            chain.doFilter(request, response);
            return;
        }

        // Protect student pages
        if (requestURI.startsWith(contextPath + "/student/")) {

            if (session == null ||
                session.getAttribute("studentId") == null ||
                !"STUDENT".equals(session.getAttribute("role"))) {

                res.sendRedirect(contextPath + "/login.jsp");
                return;
            }
        }

        // Protect admin pages
        if (requestURI.startsWith(contextPath + "/admin/")) {

            if (session == null ||
                session.getAttribute("adminEmail") == null ||
                !"ADMIN".equals(session.getAttribute("role"))) {

                res.sendRedirect(contextPath + "/admin-login.jsp");
                return;
            }
        }

        // User is authorized
        chain.doFilter(request, response);
    }
}
