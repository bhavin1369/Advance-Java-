package org.example.billing.controller;

import org.example.billing.dao.ProductDAO;
import org.example.billing.model.Product;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebInitParam;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ProductServlet", urlPatterns = {"/products"}, initParams = {@WebInitParam(name = "currency", value = "USD")})
public class ProductServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
    private String currency = "USD";

    @Override
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
        String cur = config.getInitParameter("currency");
        if (cur != null) currency = cur;
        // store app-wide attribute using ServletContext
        config.getServletContext().setAttribute("currency", currency);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            String idStr = req.getParameter("id");
            if (idStr != null) {
                try {
                    long id = Long.parseLong(idStr);
                    Product p = productDAO.findById(id);
                    req.setAttribute("product", p);
                } catch (NumberFormatException ignored) {}
            }
            List<Product> products = productDAO.listAll();
            req.setAttribute("products", products);
            RequestDispatcher rd = req.getRequestDispatcher("/addProduct.jsp");
            rd.forward(req, resp);
            return;
        }
        // default: list products and show add form
        List<Product> products = productDAO.listAll();
        req.setAttribute("products", products);
        RequestDispatcher rd = req.getRequestDispatcher("/addProduct.jsp");
        rd.forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("update".equals(action)) {
            String idStr = req.getParameter("id");
            String name = req.getParameter("name");
            double price = Double.parseDouble(req.getParameter("price"));
            int qty = Integer.parseInt(req.getParameter("quantity"));
            try {
                long id = Long.parseLong(idStr);
                Product p = new Product();
                p.setId(id);
                p.setName(name);
                p.setPrice(price);
                p.setQuantity(qty);
                productDAO.update(p);
            } catch (NumberFormatException e) {
                // ignore - fallback to create
            }
            resp.sendRedirect(req.getContextPath() + "/products");
            return;
        } else if ("delete".equals(action)) {
            String idStr = req.getParameter("id");
            try {
                long id = Long.parseLong(idStr);
                productDAO.delete(id);
            } catch (NumberFormatException ignored) {}
            resp.sendRedirect(req.getContextPath() + "/products");
            return;
        }
        // create
        String name = req.getParameter("name");
        double price = Double.parseDouble(req.getParameter("price"));
        int qty = Integer.parseInt(req.getParameter("quantity"));
        Product p = new Product();
        p.setName(name);
        p.setPrice(price);
        p.setQuantity(qty);
        productDAO.create(p);
        resp.sendRedirect(req.getContextPath() + "/products");
    }
}
