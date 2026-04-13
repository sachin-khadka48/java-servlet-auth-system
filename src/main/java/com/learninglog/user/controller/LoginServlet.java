package com.learninglog.user.controller;

import com.learninglog.user.model.dao.userDao;
import com.learninglog.user.model.user;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("pages/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (email == null || password == null || email.trim().isEmpty() || password.trim().isEmpty()) {
            req.setAttribute("error", "Email and password are required");
            req.getRequestDispatcher("pages/login.jsp").forward(req, resp);
            return;
        }

        userDao dao = new userDao();
        try {
            user loggedInUser = dao.findByEmailAndPassword(email.trim(), password.trim());
            if (loggedInUser != null) {
                HttpSession session = req.getSession();
                session.setAttribute("loggedInUser", loggedInUser);
                resp.sendRedirect(req.getContextPath() + "/pages/dashboard.jsp");
                return;
            }

            req.setAttribute("error", "Invalid email or password");
            req.getRequestDispatcher("pages/login.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("pages/login.jsp").forward(req, resp);
        }
    }
}

