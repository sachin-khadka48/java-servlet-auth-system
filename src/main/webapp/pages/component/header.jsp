<%--
  Created by IntelliJ IDEA.
  User: nitro
  Date: 4/15/2026
  Time: 8:53 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String uri = request.getRequestURI();
    String query = request.getQueryString();
    boolean onLogin = uri.endsWith("/login") || uri.endsWith("/pages/login.jsp");
    boolean onRegister = uri.endsWith("/register") || uri.endsWith("/pages/register.jsp");
    boolean onDashboard = uri.endsWith("/dashboard") || uri.endsWith("/pages/dashboard.jsp");
    boolean onTopics = uri.endsWith("/topic") || uri.endsWith("/pages/topic-list.jsp") || (query != null && query.contains("page=list"));
%>
<style>
    .app-header {
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        z-index: 1000;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 12px 18px;
        color: #ffffff;
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(110deg, rgba(29, 43, 100, 0.88), rgba(85, 110, 210, 0.58), rgba(248, 205, 218, 0.55));
        backdrop-filter: blur(10px);
        border-bottom: 1px solid rgba(255, 255, 255, 0.24);
        box-shadow: 0 10px 24px rgba(0, 0, 0, 0.24);
    }

    .app-header-left {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .app-header-logo {
        width: 34px;
        height: 34px;
        border-radius: 10px;
        display: grid;
        place-items: center;
        background: rgba(255, 255, 255, 0.18);
        border: 1px solid rgba(255, 255, 255, 0.25);
        font-size: 16px;
        box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.32);
    }

    .app-header-brand {
        font-size: 19px;
        font-weight: 700;
        letter-spacing: 0.5px;
        margin: 0;
        text-shadow: 0 1px 2px rgba(0, 0, 0, 0.2);
    }

    .app-header-nav {
        display: flex;
        gap: 8px;
        align-items: center;
        flex-wrap: wrap;
    }

    .app-header-link {
        text-decoration: none;
        color: #ffffff;
        font-size: 14px;
        font-weight: 600;
        padding: 8px 12px;
        border-radius: 8px;
        border: 1px solid rgba(255, 255, 255, 0.22);
        background: rgba(255, 255, 255, 0.1);
        transition: all 0.2s ease;
        box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.2);
    }

    .app-header-link:hover {
        background: rgba(255, 255, 255, 0.26);
        transform: translateY(-1px) scale(1.01);
    }

    .app-header-link-active {
        background: linear-gradient(45deg, rgba(54, 209, 220, 0.9), rgba(91, 134, 229, 0.92));
        border-color: rgba(255, 255, 255, 0.45);
    }

    .app-header-spacer {
        height: 70px;
    }

    @media (max-width: 700px) {
        .app-header {
            gap: 10px;
            padding: 10px 12px;
            flex-direction: column;
            align-items: stretch;
        }

        .app-header-left {
            justify-content: center;
        }

        .app-header-nav {
            justify-content: center;
        }

        .app-header-link {
            font-size: 13px;
            padding: 7px 10px;
        }

        .app-header-spacer {
            height: 108px;
        }
    }
</style>

<header class="app-header">
    <div class="app-header-left">
        <div class="app-header-logo">LL</div>
        <h1 class="app-header-brand">Learning Log</h1>
    </div>

    <nav class="app-header-nav">
        <a class="app-header-link <%= onLogin ? "app-header-link-active" : "" %>" href="<%= request.getContextPath() %>/login">Login</a>
        <a class="app-header-link <%= onRegister ? "app-header-link-active" : "" %>" href="<%= request.getContextPath() %>/register">Register</a>
        <a class="app-header-link <%= onDashboard ? "app-header-link-active" : "" %>" href="<%= request.getContextPath() %>/pages/dashboard.jsp">Dashboard</a>
        <a class="app-header-link <%= onTopics ? "app-header-link-active" : "" %>" href="<%= request.getContextPath() %>/topic?page=list">Topics</a>
    </nav>
</header>
<div class="app-header-spacer"></div>
