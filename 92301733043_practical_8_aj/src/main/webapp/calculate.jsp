<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%!
    // Helper to parse a string to Double. Returns null if invalid.
    private Double parseDouble(String s) {
        if (s == null) return null;
        s = s.trim();
        if (s.isEmpty()) return null;
        try {
            return Double.parseDouble(s);
        } catch (NumberFormatException e) {
            return null;
        }
    }
    private String fmt(Double d) {
        if (d == null) return "N/A";
        return String.format("%.2f", d);
    }
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Calculation Result</title>
    <style>
        .result-table { border: 1px solid #000; border-collapse: collapse; }
        .result-table th, .result-table td { border: 1px solid #000; padding: 8px; }
    </style>
</head>
<body>
<h2>Calculation Result</h2>
<%
    String num1Str = ((javax.servlet.http.HttpServletRequest)request).getParameter("num1");
    String num2Str = ((javax.servlet.http.HttpServletRequest)request).getParameter("num2");
    Double n1 = parseDouble(num1Str);
    Double n2 = parseDouble(num2Str);
    boolean valid = true;
    StringBuilder errors = new StringBuilder();
    if (num1Str == null || num1Str.trim().isEmpty()) {
        valid = false; errors.append("First number is required.<br/>");
    } else if (n1 == null) {
        valid = false; errors.append("First number is not a valid number.<br/>");
    }
    if (num2Str == null || num2Str.trim().isEmpty()) {
        valid = false; errors.append("Second number is required.<br/>");
    } else if (n2 == null) {
        valid = false; errors.append("Second number is not a valid number.<br/>");
    }
    if (!valid) {
%>
    <div style="color: red;"><%= errors.toString() %></div>
    <p><a href="index.jsp">Back</a></p>
<%
    } else {
        double sum = n1 + n2;
        double diff = n1 - n2;
        double prod = n1 * n2;
        String quotient;
        if (n2 == 0.0) {
            quotient = "Division by zero";
        } else {
            quotient = fmt(n1 / n2);
        }
%>
    <table class="result-table">
        <tr><th>Input</th><th>Value</th></tr>
        <tr><td>First number</td><td><%= fmt(n1) %></td></tr>
        <tr><td>Second number</td><td><%= fmt(n2) %></td></tr>
    </table>
    <br/>
    <table class="result-table">
        <tr><th>Operation</th><th>Result</th></tr>
        <tr><td>Addition (n1 + n2)</td><td><%= fmt(sum) %></td></tr>
        <tr><td>Subtraction (n1 - n2)</td><td><%= fmt(diff) %></td></tr>
        <tr><td>Multiplication (n1 * n2)</td><td><%= fmt(prod) %></td></tr>
        <tr><td>Division (n1 / n2)</td><td><%= quotient %></td></tr>
    </table>
    <br/>
    <p><a href="index.jsp">Calculate again</a></p>
<%
    }
%>
</body>
</html>
