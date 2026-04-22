package org.example.billing.controller;

import org.example.billing.dao.BillDAO;
import org.example.billing.dao.ProductDAO;
import org.example.billing.model.Bill;
import org.example.billing.model.BillItem;
import org.example.billing.model.Product;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@WebServlet(name = "BillServlet", urlPatterns = {"/bills"})
public class BillServlet extends HttpServlet {
    private final BillDAO billDAO = new BillDAO();
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        String idStr = req.getParameter("id");
        if ("create".equals(action)) {
            List<Product> products = productDAO.listAll();
            req.setAttribute("products", products);
            RequestDispatcher rd = req.getRequestDispatcher("/billing.jsp");
            rd.forward(req, resp);
            return;
        }
        if (idStr != null) {
            try {
                long id = Long.parseLong(idStr);
                Bill b = billDAO.findById(id);
                req.setAttribute("bill", b);
                RequestDispatcher rd = req.getRequestDispatcher("/billView.jsp");
                rd.forward(req, resp);
                return;
            } catch (NumberFormatException ignored) {}
        }
        req.setAttribute("bills", billDAO.listAll());
        RequestDispatcher rd = req.getRequestDispatcher("/viewBills.jsp");
        rd.forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String customerIdStr = req.getParameter("customerId");
        String[] productIds = req.getParameterValues("productId");
        String[] quantities = req.getParameterValues("quantity");
        if (productIds == null || quantities == null) {
            resp.sendRedirect(req.getContextPath() + "/bills?action=create");
            return;
        }
        Bill bill = new Bill();
        bill.setCustomerId(Long.parseLong(customerIdStr));
        bill.setDate(new Date());
        List<BillItem> items = new ArrayList<>();
        double total = 0.0;
        for (int i = 0; i < productIds.length; i++) {
            long pid = Long.parseLong(productIds[i]);
            int qty = Integer.parseInt(quantities[i]);
            Product p = productDAO.findById(pid);
            if (p == null) continue;
            BillItem it = new BillItem();
            it.setProductId(p.getId());
            it.setQuantity(qty);
            it.setPrice(p.getPrice());
            total += p.getPrice() * qty;
            items.add(it);
        }
        bill.setTotalAmount(total);
        bill.setItems(items);
        billDAO.create(bill);
        resp.sendRedirect(req.getContextPath() + "/bills");
    }
}
