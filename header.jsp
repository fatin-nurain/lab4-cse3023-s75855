<%-- 
    Document   : header
    Created on : 21 Apr 2026, 1:50:06 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String currentPage = request.getRequestURI();
%>

<!DOCTYPE html>
<html>
<head>
    <title>BMI Calculator</title>
    <style>
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            margin: 0;
            background: #f5f9ff;
            color: #0d47a1;
        }

        /* ===== NAV BAR ===== */
        nav {
            background: linear-gradient(90deg, #1565c0, #1e88e5);
            display: flex;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        nav a {
            color: white;
            padding: 16px 28px;
            text-decoration: none;
            font-weight: 500;
        }

        nav a:hover {
            background: rgba(255,255,255,0.15);
        }

        nav a.active {
            background: #0d47a1;
            font-weight: bold;
        }

        /* ===== CONTAINER ===== */
        .container {
            padding: 30px;
        }

        /* ===== CARD ===== */
        .card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(30,136,229,0.15);
            max-width: 600px;
            margin: auto;
        }

        /* ===== FORM ===== */
        input[type=text] {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #bbdefb;
            margin-top: 5px;
        }

        input[type=submit] {
            background: #1e88e5;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        input[type=submit]:hover {
            background: #1565c0;
        }

        /* ===== TABLE ===== */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th {
            background: #1e88e5;
            color: white;
            padding: 12px;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid #e3f2fd;
            text-align: center;
        }

        tr:hover {
            background: #e3f2fd;
        }

        footer {
            background: #e3f2fd;
            text-align: center;
            padding: 12px;
            margin-top: 40px;
            color: #1565c0;
        }
        .btn {
    display: inline-block;
    background: #1e88e5;
    color: white;
    padding: 12px 28px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
    margin-top: 20px;
}

.btn:hover {
    background: #1565c0;
}
    </style>
</head>
<body>

<nav>
    <a href="bmiCalculator.jsp"
       class="<%= currentPage.contains("bmiCalculator.jsp") ? "active" : "" %>">
        BMI Calculator
    </a>
    
    <a href="healthInfo.jsp"
       class="<%= currentPage.contains("healthInfo.jsp") ? "active" : "" %>">
        Health Info
    </a>
</nav>

<div class="container">