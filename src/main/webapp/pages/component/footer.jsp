<%--
  Created by IntelliJ IDEA.
  User: nitro
  Date: 4/15/2026
  Time: 8:53 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    int currentYear = java.time.Year.now().getValue();
    String uri = request.getRequestURI();
    String query = request.getQueryString();
    boolean onLogin = uri.endsWith("/login") || uri.endsWith("/pages/login.jsp");
    boolean onRegister = uri.endsWith("/register") || uri.endsWith("/pages/register.jsp");
    boolean onTopics = uri.endsWith("/topic") || uri.endsWith("/pages/topic-list.jsp") || (query != null && query.contains("page=list"));
%>
<style>
    .app-footer {
        position: fixed;
        left: 0;
        right: 0;
        bottom: 0;
        padding: 12px 18px;
        color: #f3f7ff;
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(110deg, rgba(29, 43, 100, 0.9), rgba(85, 110, 210, 0.55), rgba(248, 205, 218, 0.5));
        backdrop-filter: blur(9px);
        border-top: 1px solid rgba(255, 255, 255, 0.24);
        box-shadow: 0 -8px 24px rgba(0, 0, 0, 0.22);
        z-index: 998;
        overflow: hidden;
    }

    .app-footer::before,
    .app-footer::after {
        content: "";
        position: absolute;
        width: 140px;
        height: 140px;
        border-radius: 50%;
        filter: blur(22px);
        opacity: 0.42;
        pointer-events: none;
        animation: footerFloat 6s ease-in-out infinite;
    }

    .app-footer::before {
        top: -70px;
        left: -20px;
        background: rgba(54, 209, 220, 0.5);
    }

    .app-footer::after {
        bottom: -74px;
        right: -10px;
        background: rgba(255, 126, 179, 0.42);
        animation-delay: 2s;
    }

    .app-footer-content {
        position: relative;
        z-index: 1;
        max-width: 980px;
        margin: 0 auto;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 14px;
        flex-wrap: wrap;
    }

    .app-footer-brand {
        margin: 0;
        font-size: 13px;
        letter-spacing: 0.2px;
    }

    .app-footer-brand strong {
        color: #ffffff;
    }

    .app-footer-links {
        display: flex;
        gap: 8px;
        align-items: center;
        flex-wrap: wrap;
    }

    .app-footer-link {
        text-decoration: none;
        color: #ffffff;
        font-size: 12px;
        font-weight: 600;
        padding: 5px 10px;
        border-radius: 999px;
        border: 1px solid rgba(255, 255, 255, 0.24);
        background: rgba(255, 255, 255, 0.1);
        transition: all 0.2s ease;
    }

    .app-footer-link-icon {
        display: inline-flex;
        width: 16px;
        height: 16px;
        align-items: center;
        justify-content: center;
        margin-right: 4px;
        border-radius: 999px;
        font-size: 10px;
        font-weight: 700;
        background: rgba(255, 255, 255, 0.2);
    }

    .app-footer-link:hover {
        background: rgba(255, 255, 255, 0.24);
        transform: translateY(-1px);
    }

    .app-footer-link-active {
        border-color: rgba(255, 255, 255, 0.52);
        background: linear-gradient(45deg, rgba(54, 209, 220, 0.9), rgba(91, 134, 229, 0.92));
        box-shadow: 0 4px 14px rgba(0, 0, 0, 0.2);
    }

    .app-footer-separator {
        width: 1px;
        height: 14px;
        background: rgba(255, 255, 255, 0.35);
    }

    .app-footer-note {
        font-size: 12px;
        opacity: 0.92;
    }

    .app-footer-spacer {
        height: 66px;
    }

    @keyframes footerFloat {
        0%,
        100% {
            transform: translateY(0);
        }
        50% {
            transform: translateY(-8px);
        }
    }

    @media (max-width: 700px) {
        .app-footer {
            padding: 10px 12px;
        }

        .app-footer-content {
            justify-content: center;
            text-align: center;
            gap: 8px;
        }

        .app-footer-note {
            width: 100%;
        }

        .app-footer-spacer {
            height: 94px;
        }
    }

    @media (prefers-reduced-motion: reduce) {
        .app-footer::before,
        .app-footer::after {
            animation: none;
        }

        .app-footer-link {
            transition: none;
        }
    }
</style>

<div class="app-footer-spacer"></div>
<footer class="app-footer">
    <div class="app-footer-content">
        <p class="app-footer-brand">Made with passion by <strong>Yogesh</strong> | Learning Log &copy; <%= currentYear %></p>
        <div class="app-footer-links">
            <a class="app-footer-link <%= onLogin ? "app-footer-link-active" : "" %>" href="<%= request.getContextPath() %>/login"><span class="app-footer-link-icon">L</span>Login</a>
            <a class="app-footer-link <%= onRegister ? "app-footer-link-active" : "" %>" href="<%= request.getContextPath() %>/register"><span class="app-footer-link-icon">R</span>Register</a>
            <a class="app-footer-link <%= onTopics ? "app-footer-link-active" : "" %>" href="<%= request.getContextPath() %>/topic?page=list"><span class="app-footer-link-icon">T</span>Topics</a>
            <span class="app-footer-separator"></span>
            <span class="app-footer-note">Keep learning every day</span>
        </div>
    </div>
</footer>
