package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.ProductDAO;
import model.Product;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "delete":
                int id = Integer.parseInt(request.getParameter("id"));
                productDAO.deleteProduct(id);
                response.sendRedirect("products");
                break;
            case "edit":
                int editId = Integer.parseInt(request.getParameter("id"));
                Product p = productDAO.getProductById(editId);
                request.setAttribute("product", p);
                request.getRequestDispatcher("jsp/addProduct.jsp").forward(request, response);
                break;
            default:
                List<Product> products = productDAO.getAllProducts();
                request.setAttribute("products", products);
                request.getRequestDispatcher("jsp/addProduct.jsp").forward(request, response);
                break;
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        Product product = new Product();
        product.setName(name);
        product.setPrice(price);
        product.setQuantity(quantity);

        if (idStr != null && !idStr.isEmpty()) {
            product.setId(Integer.parseInt(idStr));
            productDAO.updateProduct(product);
        } else {
            productDAO.addProduct(product);
        }

        response.sendRedirect("products");
    }
}
