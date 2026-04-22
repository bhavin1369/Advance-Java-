package com.library;

import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

/**
 * ReturnServlet - Handles book returns and fine calculation
 * NOW USING HIBERNATE ORM instead of JDBC for data access
 */
@WebServlet("/returnBook")
public class ReturnServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) {
        try {
            int issueId = Integer.parseInt(req.getParameter("issue_id"));

            // Fetch issue using Hibernate DAO
            Issue issue = IssueDAO.getIssueById(issueId);

            if (issue != null) {
                // Set return date
                issue.setReturnDate(LocalDate.now());

                // Calculate fine (Rs. 5 per day for days after 7 days)
                long daysIssued = ChronoUnit.DAYS.between(issue.getIssueDate(), LocalDate.now());
                if (daysIssued > 7) {
                    int fine = (int) ((daysIssued - 7) * 5);
                    issue.setFine(fine);
                }

                // Update issue using Hibernate DAO
                if (IssueDAO.updateIssue(issue)) {
                    // Increase book quantity
                    Book book = issue.getBook();
                    book.setQuantity(book.getQuantity() + 1);
                    BookDAO.updateBook(book);

                    System.out.println("[ReturnServlet] Book returned successfully");
                    res.sendRedirect("dashboard.jsp");
                } else {
                    res.sendRedirect("dashboard.jsp?error=Failed to process return");
                }
            } else {
                res.sendRedirect("dashboard.jsp?error=Issue record not found");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("dashboard.jsp?error=Error processing return");
        }
    }
}