import java.io.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.xml.parsers.*;
import javax.xml.transform.*;
import javax.xml.transform.dom.*;
import javax.xml.transform.stream.*;
import org.w3c.dom.*;

public class UserServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    private static final String XML_FILE_PATH = "emails.xml";
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Get parameters from HTML form
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        
        // Validate inputs
        if (username == null || username.isEmpty() || email == null || email.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Username and Email are required");
            return;
        }
        
        // Store email in XML file
        try {
            storeEmailInXML(email, username);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                             "Error storing email in XML: " + e.getMessage());
            return;
        }
        
        // Set response content type
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        // Generate HTML response to display values
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("    <title>User Information Display</title>");
        out.println("    <style>");
        out.println("        body {");
        out.println("            font-family: Arial, sans-serif;");
        out.println("            background-color: #f4f4f4;");
        out.println("            display: flex;");
        out.println("            justify-content: center;");
        out.println("            align-items: center;");
        out.println("            height: 100vh;");
        out.println("            margin: 0;");
        out.println("        }");
        out.println("        .container {");
        out.println("            background-color: white;");
        out.println("            padding: 40px;");
        out.println("            border-radius: 8px;");
        out.println("            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);");
        out.println("            width: 400px;");
        out.println("            text-align: center;");
        out.println("        }");
        out.println("        h1 {");
        out.println("            color: #4CAF50;");
        out.println("            margin-bottom: 30px;");
        out.println("        }");
        out.println("        .info-box {");
        out.println("            background-color: #f9f9f9;");
        out.println("            padding: 20px;");
        out.println("            margin: 15px 0;");
        out.println("            border-left: 4px solid #4CAF50;");
        out.println("            text-align: left;");
        out.println("        }");
        out.println("        .label {");
        out.println("            font-weight: bold;");
        out.println("            color: #333;");
        out.println("            margin-bottom: 5px;");
        out.println("        }");
        out.println("        .value {");
        out.println("            color: #666;");
        out.println("            font-size: 16px;");
        out.println("            word-break: break-word;");
        out.println("        }");
        out.println("        .success-message {");
        out.println("            background-color: #d4edda;");
        out.println("            color: #155724;");
        out.println("            padding: 15px;");
        out.println("            border-radius: 4px;");
        out.println("            margin-bottom: 20px;");
        out.println("        }");
        out.println("        .back-button {");
        out.println("            display: inline-block;");
        out.println("            margin-top: 20px;");
        out.println("            padding: 10px 30px;");
        out.println("            background-color: #4CAF50;");
        out.println("            color: white;");
        out.println("            text-decoration: none;");
        out.println("            border-radius: 4px;");
        out.println("            cursor: pointer;");
        out.println("        }");
        out.println("        .back-button:hover {");
        out.println("            background-color: #45a049;");
        out.println("        }");
        out.println("    </style>");
        out.println("</head>");
        out.println("<body>");
        out.println("    <div class=\"container\">");
        out.println("        <h1>✓ Data Received Successfully</h1>");
        out.println("        <div class=\"success-message\">");
        out.println("            Email has been stored in XML file successfully!");
        out.println("        </div>");
        out.println("        <div class=\"info-box\">");
        out.println("            <div class=\"label\">UserName:</div>");
        out.println("            <div class=\"value\">" + escapeHtml(username) + "</div>");
        out.println("        </div>");
        out.println("        <div class=\"info-box\">");
        out.println("            <div class=\"label\">Email-id:</div>");
        out.println("            <div class=\"value\">" + escapeHtml(email) + "</div>");
        out.println("        </div>");
        out.println("        <a href=\"index.html\" class=\"back-button\">Back to Form</a>");
        out.println("    </div>");
        out.println("</body>");
        out.println("</html>");
        
        out.close();
    }
    
    /**
     * Store email in XML file
     */
    private void storeEmailInXML(String email, String username) throws Exception {
        File xmlFile = new File(XML_FILE_PATH);
        Document doc;
        Element rootElement;
        
        try {
            DocumentBuilderFactory docFactory = DocumentBuilderFactory.newInstance();
            DocumentBuilder docBuilder = docFactory.newDocumentBuilder();
            
            // Check if XML file exists
            if (xmlFile.exists()) {
                doc = docBuilder.parse(xmlFile);
                rootElement = doc.getDocumentElement();
            } else {
                // Create new XML document
                doc = docBuilder.newDocument();
                rootElement = doc.createElement("users");
                doc.appendChild(rootElement);
            }
            
            // Create new user element
            Element userElement = doc.createElement("user");
            
            Element usernameElement = doc.createElement("username");
            usernameElement.appendChild(doc.createTextNode(username));
            userElement.appendChild(usernameElement);
            
            Element emailElement = doc.createElement("email");
            emailElement.appendChild(doc.createTextNode(email));
            userElement.appendChild(emailElement);
            
            Element timestampElement = doc.createElement("timestamp");
            timestampElement.appendChild(doc.createTextNode(
                LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"))
            ));
            userElement.appendChild(timestampElement);
            
            // Add user element to root
            rootElement.appendChild(userElement);
            
            // Write XML to file
            writeXMLToFile(doc, xmlFile);
            
        } catch (Exception e) {
            throw new Exception("Error processing XML: " + e.getMessage(), e);
        }
    }
    
    /**
     * Write XML document to file
     */
    private void writeXMLToFile(Document doc, File file) throws Exception {
        TransformerFactory transformerFactory = TransformerFactory.newInstance();
        Transformer transformer = transformerFactory.newTransformer();
        transformer.setOutputProperty(OutputKeys.INDENT, "yes");
        transformer.setOutputProperty("{http://xml.apache.org/xslt}indent-amount", "4");
        
        DOMSource source = new DOMSource(doc);
        StreamResult result = new StreamResult(file);
        transformer.transform(source, result);
    }
    
    /**
     * Escape HTML special characters for security
     */
    private String escapeHtml(String text) {
        if (text == null) return "";
        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;")
                   .replace("'", "&#39;");
    }
}
