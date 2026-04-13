<%--
  Created by IntelliJ IDEA.
  User: nitro
  Date: 4/13/2026
  Time: 11:38 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.learninglog.user.model.user" %>
<%
    user loggedInUser = (user) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<html>
<head>
    <title>Dashboard</title>
</head>
<body style="margin:0;font-family:'Segoe UI',sans-serif;background:linear-gradient(135deg,#1d2b64,#f8cdda);min-height:100vh;display:flex;justify-content:center;align-items:center;">
<div style="background:rgba(255,255,255,0.12);color:#fff;padding:32px;border-radius:18px;backdrop-filter:blur(14px);box-shadow:0 12px 30px rgba(0,0,0,0.25);width:420px;text-align:center;">
    <h2 style="margin-top:0;">Welcome to Dashboard</h2>
    <p style="margin:8px 0 0;">Hello, <strong><%= loggedInUser.getName() %></strong></p>
    <p style="opacity:0.9;margin:6px 0 20px;">You are logged in as <%= loggedInUser.getEmail() %></p>
    <a href="<%= request.getContextPath() %>/topic?page=list" style="display:inline-block;padding:10px 16px;border-radius:10px;text-decoration:none;color:#fff;background:linear-gradient(45deg,#36d1dc,#5b86e5);font-weight:600;">View Topics</a>
</div>
</body>
</html>
