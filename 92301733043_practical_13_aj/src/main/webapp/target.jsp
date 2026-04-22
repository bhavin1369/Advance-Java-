<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Target Page - Forward Demonstration</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            padding: 20px;
        }
        .container {
            background-color: white;
            padding: 30px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            max-width: 600px;
            margin: 0 auto;
        }
        h1 {
            color: #28a745;
            border-bottom: 2px solid #28a745;
            padding-bottom: 10px;
        }
        .info-box {
            background-color: #d4edda;
            border-left: 4px solid #28a745;
            padding: 15px;
            margin: 15px 0;
        }
        .detail-box {
            background-color: #e7f3ff;
            padding: 10px;
            margin: 10px 0;
            border-radius: 3px;
        }
        a {
            color: #007bff;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>✓ Target Page Received Forward Request</h1>

        <div class="info-box">
            <strong>Success!</strong>
            <p>The request was successfully forwarded to this page using &lt;jsp:forward&gt; action tag.</p>
        </div>

        <h2>Request Details:</h2>

        <div class="detail-box">
            <strong>Source Page:</strong> <%= request.getAttribute("source") != null ? request.getAttribute("source") : "Not specified" %>
        </div>

        <div class="detail-box">
            <strong>Message from Source:</strong> <%= request.getAttribute("message") != null ? request.getAttribute("message") : "No message" %>
        </div>

        <div class="detail-box">
            <strong>Timestamp:</strong> <%= request.getAttribute("timestamp") != null ? request.getAttribute("timestamp") : "Not available" %>
        </div>

        <div class="detail-box">
            <strong>Request Method:</strong> <%= request.getMethod() %>
        </div>

        <div class="detail-box">
            <strong>Current JSP Page:</strong> <%= request.getServletPath() %>
        </div>

        <h2>About jsp:forward:</h2>
        <ul>
            <li><strong>Purpose:</strong> Forwards a request from one page to another resource</li>
            <li><strong>Execution:</strong> The source page stops execution completely</li>
            <li><strong>URL:</strong> The browser URL remains unchanged (shows forward.jsp in the URI, not target.jsp)</li>
            <li><strong>Scope:</strong> Request attributes and parameters are available on the target page</li>
            <li><strong>Output:</strong> Only the target page output is sent to the browser</li>
            <li><strong>Usage:</strong> Useful for page delegation and process control</li>
        </ul>

        <h2>Syntax:</h2>
        <div style="background-color: #f5f5f5; padding: 10px; border-radius: 3px; overflow-x: auto;">
            <code>&lt;jsp:forward page="target_page.jsp" /&gt;</code><br><br>
            <code>&lt;jsp:forward page="target_page.jsp"&gt;</code><br>
            &nbsp;&nbsp;&nbsp;&nbsp;<code>&lt;jsp:param name="param1" value="value1" /&gt;</code><br>
            &nbsp;&nbsp;&nbsp;&nbsp;<code>&lt;jsp:param name="param2" value="value2" /&gt;</code><br>
            <code>&lt;/jsp:forward&gt;</code>
        </div>

        <br><br>
        <a href="index.jsp">&larr; Back to Main Page</a>
    </div>
</body>
</html>
