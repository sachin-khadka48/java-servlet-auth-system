package com.learninglog.user.controller;

import com.learninglog.user.model.dao.userDao;
import com.learninglog.user.model.user;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        RequestDispatcher rq = req.getRequestDispatcher("pages/register.jsp") ;
        rq.forward(req, resp);
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        RequestDispatcher rq = req.getRequestDispatcher("pages/register.jsp");
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (name == null || email == null || password == null
                || name.trim().isEmpty() || email.trim().isEmpty() || password.trim().isEmpty()) {
            req.setAttribute("error", "Please fill out all fields");
            rq.forward(req, resp);
            return;
        }

        name = name.trim();
        email = email.trim();
        userDao dao = new userDao();
        user userObj = new user();
        userObj.setName(name);
        userObj.setEmail(email);
        userObj.setPassword(password);
        try {
            boolean isInserted = dao.insertUser(userObj);
            if (isInserted) {
                resp.sendRedirect(req.getContextPath() + "/pages/login.jsp");
            } else {
                req.setAttribute("error", "something went wrong");
                req.getRequestDispatcher("pages/register.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("pages/register.jsp").forward(req, resp);

        }

    }

}
