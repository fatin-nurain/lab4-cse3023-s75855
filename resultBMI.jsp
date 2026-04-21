<%-- 
    Document   : resultBMI
    Created on : 21 Apr 2026, 1:51:39 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="card">
    <h2>Your BMI Result</h2>

    <%
        String bmiStr = request.getParameter("bmi");
        String category = request.getParameter("category");
        String formattedBmi = "0.00";

        if (bmiStr != null && !bmiStr.isEmpty()) {
            try {
                // Tukar String ke Double
                double bmiValue = Double.parseDouble(bmiStr);
                // Format kepada 2 titik perpuluhan
                formattedBmi = String.format("%.2f", bmiValue);
            } catch (NumberFormatException e) {
                formattedBmi = "Invalid Value";
            }
        }
    %>

    <p><strong>BMI:</strong> <%= formattedBmi %></p>
    <p><strong>Category:</strong> <%= category %></p>

    <br>

    <a href="bmiCalculator.jsp" class="btn">Calculate Again</a>
</div>

<%@ include file="footer.jsp" %>