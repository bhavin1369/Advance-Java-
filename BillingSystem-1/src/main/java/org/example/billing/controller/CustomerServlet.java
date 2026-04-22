package org.example.billing.controller;

import org.example.billing.dao.CustomerDAO;
import org.example.billing.model.Customer;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "CustomerServlet", urlPatterns = {"/customers"})
public class CustomerServlet extends HttpServlet {
    private CustomerDAO customerDAO = new CustomerDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Customer> customers = customerDAO.listAll();
        req.setAttribute("customers", customers);
        RequestDispatcher rd = req.getRequestDispatcher("/addCustomer.jsp");
        rd.forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        Customer c = new Customer();
        c.setName(name);
        c.setPhone(phone);
        customerDAO.create(c);
        resp.sendRedirect(req.getContextPath() + "/customers");
    }
}
