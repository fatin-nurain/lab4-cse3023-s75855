<%-- 
    Document   : processBMI
    Created on : 21 Apr 2026, 1:51:15 pm
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>

<%
    String w = request.getParameter("weight");
    String h = request.getParameter("height");

    double weight = Double.parseDouble(w);
    double height = Double.parseDouble(h);

    double bmi = weight / (height * height);

    String category;
    if (bmi < 18.5) {
        category = "Underweight";
    } else if (bmi < 25) {
        category = "Normal";
    } else {
        category = "Overweight";
    }

    
    request.setAttribute("bmi", bmi);
    request.setAttribute("category", category);
    request.setAttribute("weight", weight);
    request.setAttribute("height", height);
   
%>

    

<jsp:forward page="resultBMI.jsp" >
    <jsp:param name="bmi" value="<%= bmi%>" />
    <jsp:param name="category" value="<%= category%>" />
    <jsp:param name="weight" value="<%= weight%>" />
    <jsp:param name="height" value="<%= height%>" />

</jsp:forward>/>