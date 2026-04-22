<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Target with Parameters - Forward Demonstration</title>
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
            padding: 15px;
            margin: 15px 0;
            border-radius: 3px;
            border: 1px solid #b3d9ff;
        }
        .data-table {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0;
        }
        .data-table th, .data-table td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }
        .data-table th {
            background-color: #f8f9fa;
            font-weight: bold;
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
        <h1>✓ Target Page with Parameters</h1>

        <div class="info-box">
            <strong>Success!</strong>
            <p>The request was successfully forwarded with parameters using &lt;jsp:forward&gt; with &lt;jsp:param&gt; tags.</p>
        </div>

        <h2>Forwarded Parameters Received:</h2>

        <table class="data-table">
            <tr>
                <th>Parameter Name</th>
                <th>Value</th>
            </tr>
            <tr>
                <td>name</td>
                <td><strong><%= request.getParameter("name") != null ? request.getParameter("name") : "Not provided" %></strong></td>
            </tr>
            <tr>
                <td>email</td>
                <td><strong><%= request.getParameter("email") != null ? request.getParameter("email") : "Not provided" %></strong></td>
            </tr>
            <tr>
                <td>processedBy</td>
                <td><strong><%= request.getParameter("processedBy") != null ? request.getParameter("processedBy") : "Not provided" %></strong></td>
            </tr>
        </table>

        <h2>Request Attributes:</h2>

        <div class="detail-box">
            <strong>User Info (from request attribute):</strong><br>
            <%= request.getAttribute("userInfo") != null ? request.getAttribute("userInfo") : "Not set" %>
        </div>

        <div class="detail-box">
            <strong>Processed By (from request attribute):</strong><br>
            <%= request.getAttribute("processedAt") != null ? request.getAttribute("processedAt") : "Not set" %>
        </div>

        <h2>jsp:forward with jsp:param</h2>
        <ul>
            <li><strong>Purpose:</strong> Pass additional parameters to the forwarded page</li>
            <li><strong>Syntax:</strong> &lt;jsp:param name="..." value="..." /&gt; inside &lt;jsp:forward&gt;</li>
            <li><strong>Availability:</strong> Parameters are accessible via request.getParameter() on the target page</li>
            <li><strong>Combination:</strong> Can combine with request attributes for flexible data passing</li>
        </ul>

        <h2>Example Syntax:</h2>
        <div style="background-color: #f5f5f5; padding: 15px; border-radius: 3px; overflow-x: auto; font-family: monospace;">
            &lt;%<br>
            &nbsp;&nbsp;&nbsp;&nbsp;String name = request.getParameter("name");<br>
            &nbsp;&nbsp;&nbsp;&nbsp;String email = request.getParameter("email");<br>
            %&gt;<br><br>
            &lt;jsp:forward page="target_page.jsp"&gt;<br>
            &nbsp;&nbsp;&nbsp;&nbsp;&lt;jsp:param name="name" value="&lt;%= name %&gt;" /&gt;<br>
            &nbsp;&nbsp;&nbsp;&nbsp;&lt;jsp:param name="email" value="&lt;%= email %&gt;" /&gt;<br>
            &lt;/jsp:forward&gt;
        </div>

        <br><br>
        <a href="index.jsp">&larr; Back to Main Page</a>
    </div>
</body>
</html>
