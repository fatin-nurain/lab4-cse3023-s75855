<%-- 
    Document   : bmiCalculator
    Created on : 21 Apr 2026, 1:50:51 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>

<div class="card">
    <h2>BMI Calculator</h2>

    <form action="processBMI.jsp" method="post">
        <label>Weight (kg)</label>
        <input type="text" name="weight" placeholder="e.g 45"required>

        <br><br>

        <label>Height (m)</label>
        <input type="text" name="height" placeholder="e.g 1.75" required>

        <br><br>

        <input type="submit" value="Calculate BMI">
    </form>
</div>

<%@ include file="footer.jsp" %>