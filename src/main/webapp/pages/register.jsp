<%--
  Created by IntelliJ IDEA.
  User: nitro
  Date: 3/20/2026
  Time: 11:13 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Animated Register</title>

    <style>
        @keyframes floatLabel {
            0% { transform: translateY(10px); opacity: 0; }
            100% { transform: translateY(0); opacity: 1; }
        }
    </style>

</head>

<body style="
margin:0;
height:100vh;
display:flex;
justify-content:center;
align-items:center;
font-family: 'Segoe UI', sans-serif;
background: linear-gradient(135deg, #1d2b64, #f8cdda);
">
<%
    String errorMessage = (String) request.getAttribute("error");

%>
<%
    if(errorMessage != null) {
        out.println("<p style='color: #ff6b6b; text-align: center;'>" + errorMessage + "</p>");
    }
%>
<form style="
width:340px;
padding:40px;
border-radius:20px;
background: rgba(255,255,255,0.1);
backdrop-filter: blur(20px);
box-shadow: 0 10px 40px rgba(0,0,0,0.3);
color:white;
animation: floatLabel 0.8s ease;
" method="post" action="${pageContext.request.contextPath}/register">

    <h2 style="text-align:center; margin-bottom:30px;">Register</h2>

    <!-- Full Name -->
    <div style="position:relative; margin-bottom:25px;">
        <input type="text" name="name" required style="
        width:100%;
        padding:12px;
        border:none;
        border-bottom:2px solid rgba(255,255,255,0.5);
        background:transparent;
        color:white;
        outline:none;
        font-size:16px;
    "
               onfocus="this.nextElementSibling.style.top='-10px'; this.nextElementSibling.style.fontSize='12px'; this.style.borderBottom='2px solid #ff7eb3';"
               onblur="if(!this.value){this.nextElementSibling.style.top='12px'; this.nextElementSibling.style.fontSize='16px'; this.style.borderBottom='2px solid rgba(255,255,255,0.5)';}"
        >
        <label style="
        position:absolute;
        left:0;
        top:12px;
        transition:0.3s;
        pointer-events:none;
        color:#ddd;
    ">Full Name</label>
    </div>

    <!-- Email -->
    <div style="position:relative; margin-bottom:25px;">
        <input type="text" name="email" required style="
        width:100%;
        padding:12px;
        border:none;
        border-bottom:2px solid rgba(255,255,255,0.5);
        background:transparent;
        color:white;
        outline:none;
        font-size:16px;
    "
               onfocus="this.nextElementSibling.style.top='-10px'; this.nextElementSibling.style.fontSize='12px'; this.style.borderBottom='2px solid #00f2fe';"
               onblur="if(!this.value){this.nextElementSibling.style.top='12px'; this.nextElementSibling.style.fontSize='16px'; this.style.borderBottom='2px solid rgba(255,255,255,0.5)';}"
        >
        <label style="
        position:absolute;
        left:0;
        top:12px;
        transition:0.3s;
        pointer-events:none;
        color:#ddd;
    ">Email</label>
    </div>

    <!-- Password -->
    <div style="position:relative; margin-bottom:30px;">
        <input type="password" name="password" required style="
        width:100%;
        padding:12px;
        border:none;
        border-bottom:2px solid rgba(255,255,255,0.5);
        background:transparent;
        color:white;
        outline:none;
        font-size:16px;
    "
               onfocus="this.nextElementSibling.style.top='-10px'; this.nextElementSibling.style.fontSize='12px'; this.style.borderBottom='2px solid #43e97b';"
               onblur="if(!this.value){this.nextElementSibling.style.top='12px'; this.nextElementSibling.style.fontSize='16px'; this.style.borderBottom='2px solid rgba(255,255,255,0.5)';}"
        >
        <label style="
        position:absolute;
        left:0;
        top:12px;
        transition:0.3s;
        pointer-events:none;
        color:#ddd;
    ">Password</label>
    </div>

    <!-- Button -->
    <button style="
width:100%;
padding:12px;
border:none;
border-radius:10px;
background: linear-gradient(45deg, #ff7eb3, #ff758c);
color:white;
font-size:16px;
font-weight:bold;
cursor:pointer;
transition:0.3s;
"
            onmouseover="this.style.transform='translateY(-3px) scale(1.03)'; this.style.boxShadow='0 8px 20px rgba(0,0,0,0.4)'"
            onmouseout="this.style.transform='none'; this.style.boxShadow='none'"
    >
        Register
    </button>

</form>

</body>
</html>