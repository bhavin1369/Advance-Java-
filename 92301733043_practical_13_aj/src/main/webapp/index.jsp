<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>JSP Forward Action Tag Demo</title>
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
            color: #333;
            border-bottom: 2px solid #007bff;
            padding-bottom: 10px;
        }
        .description {
            color: #666;
            line-height: 1.6;
            margin: 15px 0;
        }
        .form-group {
            margin: 15px 0;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }
        input[type="text"], input[type="email"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
            box-sizing: border-box;
        }
        button {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            font-size: 16px;
        }
        button:hover {
            background-color: #0056b3;
        }
        .info-box {
            background-color: #e7f3ff;
            border-left: 4px solid #007bff;
            padding: 10px;
            margin: 15px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>JSP Forward Action Tag Demonstration</h1>

        <div class="info-box">
            <strong>About jsp:forward:</strong>
            <p>The &lt;jsp:forward&gt; action tag forwards a request from one JSP page to another resource.
            It transfers control completely to the target page and doesn't allow the source page to produce any output.</p>
        </div>

        <div class="description">
            <h2>Example 1: Simple Forward</h2>
            <p>Click the button below to forward to a simple target page:</p>
            <form action="forward.jsp" method="POST">
                <button type="submit" name="example" value="simple">Forward to Target Page</button>
            </form>
        </div>

        <div class="description">
            <h2>Example 2: Forward with Parameters</h2>
            <p>Enter your details and forward to the target page:</p>
            <form action="forward_with_params.jsp" method="POST">
                <div class="form-group">
                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name" required>
                </div>
                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" required>
                </div>
                <button type="submit">Forward with Parameters</button>
            </form>
        </div>

        <div class="description">
            <h2>Key Points About jsp:forward:</h2>
            <ul>
                <li>It terminates the current page execution</li>
                <li>No output from the source page is sent to the client</li>
                <li>The URI of the browser doesn't change</li>
                <li>Request parameters and attributes are passed to the target page</li>
                <li>It can forward to JSP, HTML, or servlet pages</li>
            </ul>
        </div>
    </div>
</body>
</html>
