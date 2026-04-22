package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import dao.BillDAO;
import dao.CustomerDAO;
import dao.ProductDAO;
import model.Bill;
import model.BillItem;
import model.Customer;
import model.Product;

@WebServlet("/billing")
public class BillingServlet extends HttpServlet {
    private BillDAO billDAO = new BillDAO();
    private CustomerDAO customerDAO = new CustomerDAO();
    private ProductDAO productDAO = new ProductDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("viewAll".equals(action)) {
            List<Bill> bills = billDAO.getAllBills();
            request.setAttribute("bills", bills);
            request.getRequestDispatcher("jsp/viewBills.jsp").forward(request, response);
        } else {
            List<Customer> customers = customerDAO.getAllCustomers();
            List<Product> products = productDAO.getAllProducts();
            request.setAttribute("customers", customers);
            request.setAttribute("products", products);
            request.getRequestDispatcher("jsp/billing.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int customerId = Integer.parseInt(request.getParameter("customerId"));
        String[] productIds = request.getParameterValues("productId[]");
        String[] quantities = request.getParameterValues("quantity[]");

        Bill bill = new Bill();
        bill.setCustomerId(customerId);
        
        List<BillItem> items = new ArrayList<>();
        double totalAmount = 0;

        for (int i = 0; i < productIds.length; i++) {
            if (productIds[i] == null || productIds[i].isEmpty()) continue;
            
            int pid = Integer.parseInt(productIds[i]);
            int qty = Integer.parseInt(quantities[i]);
            
            Product p = productDAO.getProductById(pid);
            if (p != null) {
                BillItem item = new BillItem();
                item.setProductId(pid);
                item.setQuantity(qty);
                item.setPrice(p.getPrice());
                items.add(item);
                totalAmount += (p.getPrice() * qty);
            }
        }
        
        bill.setItems(items);
        bill.setTotalAmount(totalAmount);
        
        billDAO.generateBill(bill);
        response.sendRedirect("billing?action=viewAll");
    }
}
