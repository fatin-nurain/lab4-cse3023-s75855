<%-- 
    Document   : healthInfo
    Created on : 21 Apr 2026, 1:52:03 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ include file="header.jsp" %>

<div class="card">
    <h2>BMI Categories</h2>

    <%
        ArrayList<String> categories = new ArrayList<>();
        categories.add("Underweight: BMI < 18.5");
        categories.add("Normal: 18.5 ≤ BMI < 25");
        categories.add("Overweight: BMI ≥ 25");
    %>

    <table>
        <tr><th>Category</th></tr>

        <%
            for(String c : categories){
        %>
        <tr>
            <td><%= c %></td>
        </tr>
        <%
            }
        %>
    </table>
</div>

<%@ include file="footer.jsp" %>