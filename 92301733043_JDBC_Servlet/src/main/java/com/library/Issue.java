package com.library;

import javax.persistence.*;
import java.time.LocalDate;

/**
 * Issue Entity Class - Annotated with JPA/Hibernate annotations
 * Represents the ISSUE table in the database
 * Demonstrates proper ORM mapping with Many-to-One relationships and date handling
 */
@Entity
@Table(name = "issue")
public class Issue {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "issue_id")
    private int issueId;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "book_id", nullable = false)
    private Book book;

    @Column(name = "issue_date", nullable = false)
    private LocalDate issueDate;

    @Column(name = "return_date")
    private LocalDate returnDate;

    @Column(name = "fine")
    private int fine = 0;

    // Constructors
    public Issue() {
    }

    public Issue(User user, Book book, LocalDate issueDate) {
        this.user = user;
        this.book = book;
        this.issueDate = issueDate;
    }

    public Issue(int issueId, User user, Book book, LocalDate issueDate, LocalDate returnDate, int fine) {
        this.issueId = issueId;
        this.user = user;
        this.book = book;
        this.issueDate = issueDate;
        this.returnDate = returnDate;
        this.fine = fine;
    }

    // Getters and Setters
    public int getIssueId() {
        return issueId;
    }

    public void setIssueId(int issueId) {
        this.issueId = issueId;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Book getBook() {
        return book;
    }

    public void setBook(Book book) {
        this.book = book;
    }

    public LocalDate getIssueDate() {
        return issueDate;
    }

    public void setIssueDate(LocalDate issueDate) {
        this.issueDate = issueDate;
    }

    public LocalDate getReturnDate() {
        return returnDate;
    }

    public void setReturnDate(LocalDate returnDate) {
        this.returnDate = returnDate;
    }

    public int getFine() {
        return fine;
    }

    public void setFine(int fine) {
        this.fine = fine;
    }

    @Override
    public String toString() {
        return "Issue{" +
                "issueId=" + issueId +
                ", userId=" + (user != null ? user.getUserId() : "null") +
                ", bookId=" + (book != null ? book.getBookId() : "null") +
                ", issueDate=" + issueDate +
                ", returnDate=" + returnDate +
                ", fine=" + fine +
                '}';
    }
}
