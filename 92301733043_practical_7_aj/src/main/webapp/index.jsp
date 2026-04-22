<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Arithmetic Operations</title>
</head>
<body>
<h1>Arithmetic Operations</h1>
<form method="post">
    <label for="num1">Enter Number 1:</label>
    <input type="number" id="num1" name="num1" required>
    <br>
    <label for="num2">Enter Number 2:</label>
    <input type="number" id="num2" name="num2" required>
    <br>
    <label for="operation">Select Operation:</label>
    <select id="operation" name="operation" required>
        <option value="add">Addition</option>
        <option value="subtract">Subtraction</option>
        <option value="multiply">Multiplication</option>
        <option value="divide">Division</option>
        <option value="modulus">Modulus</option>
    </select>
    <br>
    <button type="submit">Calculate</button>
</form>

<%
    String num1Str = request.getParameter("num1");
    String num2Str = request.getParameter("num2");
    String operation = request.getParameter("operation");

    if (num1Str != null && num2Str != null && operation != null) {
        int num1 = Integer.parseInt(num1Str);
        int num2 = Integer.parseInt(num2Str);
        int result = 0;
        String op = "";

        switch (operation) {
            case "add":
                result = num1 + num2;
                op = "Addition";
                break;
            case "subtract":
                result = num1 - num2;
                op = "Subtraction";
                break;
            case "multiply":
                result = num1 * num2;
                op = "Multiplication";
                break;
            case "divide":
                if (num2 != 0) {
                    result = num1 / num2;
                    op = "Division";
                } else {
                    out.println("<p>Division by zero is not allowed.</p>");
                    return;
                }
                break;
            case "modulus":
                result = num1 % num2;
                op = "Modulus";
                break;
        }
%>
<h2>Result</h2>
<p>Operation: <%= op %></p>
<p>Result: <%= result %></p>
<%
    }
%>
</body>
</html>
