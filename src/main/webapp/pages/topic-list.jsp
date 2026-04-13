<%--
  Created by IntelliJ IDEA.
  User: nitro
  Date: 4/10/2026
  Time: 10:42 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.learninglog.topic.Topic" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>Topic-list</title>
</head>
<body>
<h2>Topic List</h2>
<%
    String error = (String) request.getAttribute("error");
    List<Topic> topics = (List<Topic>) request.getAttribute("topics");
%>

<% if (error != null && !error.trim().isEmpty()) { %>
<p style="color: red;"><%= error %></p>
<% } %>

<% if (topics == null || topics.isEmpty()) { %>
<p>No topics found.</p>
<% } else { %>
<table border="1" cellpadding="8" cellspacing="0">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>User ID</th>
        <th>Created At</th>
    </tr>
    <% for (Topic topic : topics) { %>
    <tr>
        <td><%= topic.getId() %></td>
        <td><%= topic.getName() %></td>
        <td><%= topic.getUserId() %></td>
        <td><%= topic.getCreatedAt() %></td>
    </tr>
    <% } %>
</table>
<% } %>
</body>
</html>
