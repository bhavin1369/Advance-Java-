<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Book - Library Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background-color: #f5f5f5;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 20px;
        }

        .container {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        .header {
            background-color: #0066cc;
            color: white;
            padding: 25px;
        }

        .header h1 {
            font-size: 26px;
            font-weight: 600;
            margin: 0;
        }

        .header p {
            font-size: 14px;
            opacity: 0.9;
            margin-top: 5px;
        }

        .content {
            padding: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
            font-size: 14px;
        }

        input[type="text"],
        input[type="number"],
        select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            transition: border-color 0.3s;
        }

        input[type="text"]:focus,
        input[type="number"]:focus,
        select:focus {
            outline: none;
            border-color: #0066cc;
            box-shadow: 0 0 0 3px rgba(0, 102, 204, 0.1);
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        @media (max-width: 600px) {
            .form-row {
                grid-template-columns: 1fr;
            }
        }

        .buttons {
            display: flex;
            gap: 10px;
            margin-top: 30px;
        }

        button,
        .btn-cancel {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-flex;
            justify-content: center;
            align-items: center;
        }

        button[type="submit"] {
            background-color: #0066cc;
            color: white;
        }

        button[type="submit"]:hover {
            background-color: #004499;
        }

        button[type="submit"]:active {
            background-color: #003366;
        }

        .btn-cancel {
            background-color: #f0f0f0;
            color: #333;
        }

        .btn-cancel:hover {
            background-color: #e0e0e0;
        }

        .help-text {
            font-size: 12px;
            color: #666;
            margin-top: 5px;
        }

        .field-hint {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .hint-icon {
            width: 14px;
            height: 14px;
            background-color: #d0d0d0;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 10px;
            color: white;
            cursor: help;
        }

        .section-title {
            font-size: 16px;
            font-weight: 600;
            color: #0066cc;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #e0e0e0;
        }

        .form-section {
            margin-bottom: 30px;
        }

        .back-link {
            display: inline-block;
            margin-bottom: 20px;
            color: #0066cc;
            text-decoration: none;
            font-size: 13px;
            font-weight: 500;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Add New Book</h1>
            <p>Fill in the details to add a new book to the library</p>
        </div>

        <div class="content">
            <a href="viewBooks.jsp" class="back-link">← Back to Books List</a>

            <form action="<%= request.getContextPath() %>/addBook" method="POST">
                <!-- Book Information Section -->
                <div class="form-section">
                    <div class="section-title">Book Information</div>

                    <div class="form-group">
                        <label for="title">
                            Book Title
                            <span style="color: red;">*</span>
                        </label>
                        <input
                            type="text"
                            id="title"
                            name="title"
                            required
                            placeholder="Enter the book title"
                            maxlength="100"
                        />
                        <div class="help-text">Example: "The Great Gatsby"</div>
                    </div>

                    <div class="form-group">
                        <label for="author">
                            Author Name
                            <span style="color: red;">*</span>
                        </label>
                        <input
                            type="text"
                            id="author"
                            name="author"
                            required
                            placeholder="Enter the author's name"
                            maxlength="100"
                        />
                        <div class="help-text">Example: "F. Scott Fitzgerald"</div>
                    </div>

                    <div class="form-group">
                        <label for="category">
                            Category
                            <span style="color: red;">*</span>
                        </label>
                        <select id="category" name="category" required>
                            <option value="">-- Select a category --</option>
                            <option value="Fiction">Fiction</option>
                            <option value="Non-Fiction">Non-Fiction</option>
                            <option value="Science">Science</option>
                            <option value="History">History</option>
                            <option value="Biography">Biography</option>
                            <option value="Mystery">Mystery</option>
                            <option value="Romance">Romance</option>
                            <option value="Technology">Technology</option>
                            <option value="Self-Help">Self-Help</option>
                            <option value="Children">Children</option>
                            <option value="Academic">Academic</option>
                        </select>
                        <div class="help-text">Choose from available categories</div>
                    </div>
                </div>

                <!-- Inventory Section -->
                <div class="form-section">
                    <div class="section-title">Inventory</div>

                    <div class="form-group">
                        <label for="quantity">
                            Number of Copies
                            <span style="color: red;">*</span>
                        </label>
                        <input
                            type="number"
                            id="quantity"
                            name="quantity"
                            required
                            min="1"
                            max="999"
                            placeholder="Enter quantity"
                            value="1"
                        />
                        <div class="help-text">Minimum: 1, Maximum: 999 copies</div>
                    </div>
                </div>

                <!-- Action Buttons -->
                <div class="buttons">
                    <button type="submit">✓ Add Book</button>
                    <a href="viewBooks.jsp" class="btn-cancel">Cancel</a>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Simple form validation
        document.querySelector('form').addEventListener('submit', function(e) {
            const title = document.getElementById('title').value.trim();
            const author = document.getElementById('author').value.trim();
            const category = document.getElementById('category').value;
            const quantity = parseInt(document.getElementById('quantity').value);

            if (!title) {
                alert('Please enter the book title');
                e.preventDefault();
                return;
            }

            if (!author) {
                alert('Please enter the author name');
                e.preventDefault();
                return;
            }

            if (!category) {
                alert('Please select a category');
                e.preventDefault();
                return;
            }

            if (quantity < 1) {
                alert('Quantity must be at least 1');
                e.preventDefault();
                return;
            }
        });

        // Auto-trim whitespace on blur
        document.getElementById('title').addEventListener('blur', function() {
            this.value = this.value.trim();
        });

        document.getElementById('author').addEventListener('blur', function() {
            this.value = this.value.trim();
        });
    </script>
</body>
</html>
