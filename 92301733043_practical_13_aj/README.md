# JSP Forward Action Tag Demonstration

## Project Overview
This project demonstrates the **jsp:forward** action tag in Java Server Pages (JSP). The `<jsp:forward>` tag is used to forward a request from one JSP page to another resource.

## Project Structure

```
92301733043_practical_13_aj/
├── pom.xml
├── src/
│   └── main/
│       └── webapp/
│           ├── index.jsp                  (Main demo page)
│           ├── forward.jsp                (Simple forward example)
│           ├── target.jsp                 (Simple forward target)
│           ├── forward_with_params.jsp    (Forward with parameters example)
│           ├── target_with_params.jsp     (Forward with parameters target)
│           └── WEB-INF/
│               └── web.xml
```

## Files Description

### 1. **index.jsp** - Main Page
- Entry point of the application
- Displays information about jsp:forward action tag
- Contains two examples with forms:
  - Simple forward example
  - Forward with parameters example
- Includes styling and explanations

### 2. **forward.jsp** - Simple Forward Example
- Receives request from index.jsp
- Sets request attributes:
  - `source`: Name of the forwarding page
  - `message`: A message for the target page
  - `timestamp`: Current timestamp
- Uses `<jsp:forward page="target.jsp" />` to forward to target.jsp
- No output is sent to the browser from this page

### 3. **target.jsp** - Simple Forward Target
- Receives the forwarded request from forward.jsp
- Displays received attributes
- Shows request details (method, path)
- Provides explanation of how jsp:forward works
- Includes syntax examples
- Links back to index.jsp

### 4. **forward_with_params.jsp** - Forward with Parameters Example
- Receives form data (name, email) from index.jsp
- Demonstrates forwarding with additional parameters
- Uses:
  ```jsp
  <jsp:forward page="target_with_params.jsp">
    <jsp:param name="name" value="<%= name %>" />
    <jsp:param name="email" value="<%= email %>" />
    <jsp:param name="processedBy" value="Parameter Forwarding Example" />
  </jsp:forward>
  ```

### 5. **target_with_params.jsp** - Forward with Parameters Target
- Receives parameters from forward_with_params.jsp
- Displays received parameters in a table format
- Shows how to access parameters using `request.getParameter()`
- Includes explanation and syntax examples

## Key Features of jsp:forward

1. **Complete Transfer of Control**
   - Terminates execution of the source page
   - No output from source page is sent to browser

2. **URL Unchanged**
   - Browser URL remains unchanged
   - User sees the source page URL, not the target URL

3. **Request Attributes Available**
   - All request attributes set in source page are available in target
   - Can access via `request.getAttribute()`

4. **Parameter Passing**
   - Original request parameters are passed
   - Additional parameters can be passed using `<jsp:param>`
   - Target accesses via `request.getParameter()`

5. **Resource Flexibility**
   - Can forward to JSP pages
   - Can forward to HTML pages
   - Can forward to servlet pages

## Syntax

### Basic Forward:
```jsp
<jsp:forward page="target_page.jsp" />
```

### Forward with Parameters:
```jsp
<jsp:forward page="target_page.jsp">
  <jsp:param name="param1" value="value1" />
  <jsp:param name="param2" value="value2" />
</jsp:forward>
```

## How to Run

### Using Maven:
```bash
# Build the project
mvn clean package

# Deploy to Tomcat or other servlet container
# Place the generated WAR file in the webapp directory
```

### Using IDE:
1. Import the project into your IDE (Eclipse, IntelliJ, NetBeans)
2. Configure Tomcat or any servlet container
3. Deploy the project
4. Access via: `http://localhost:8080/92301733043_practical_13_aj/`

## Testing the Application

1. **Simple Forward Example:**
   - Click "Forward to Target Page" button
   - You should see the target page with attributes from forward.jsp
   - URL remains as forward.jsp in the address bar (from browser perspective)

2. **Forward with Parameters Example:**
   - Enter name and email
   - Click "Forward with Parameters" button
   - You should see the parameters displayed in a table on the target page

## Important Notes

- **No Buffering:** jsp:forward must be called before any output is written to the response
- **Single Forward:** Only one jsp:forward per page execution
- **Performance:** More efficient than redirect because it doesn't require round-trip to browser
- **State Management:** Better for maintaining request-scoped data

## Differences from jsp:include

| Feature | jsp:forward | jsp:include |
|---------|-------------|-------------|
| Execution | Transfers completely | Current page continues |
| Output | Only target output | Both outputs combined |
| URL | Unchanged in browser | Unchanged in browser |
| Control | Complete transfer | Shared control |
| Use Case | Page delegation | Page composition |

## Developer Information
- **Student ID:** 92301733043
- **Assignment:** Practical 13
- **Topic:** JSP Forward Action Tag Demonstration

