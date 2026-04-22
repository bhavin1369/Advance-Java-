package com.library;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Book Entity Class - Spring Boot Edition
 *
 * Spring Boot Improvements over traditional Servlet + JSP + Hibernate:
 * 1. Lombok @Data - Eliminates 50+ lines of getter/setter boilerplate
 * 2. Jakarta EE - Spring Boot 3.0+ standard (replaces javax.persistence)
 * 3. Built-in validation - Spring automatically validates on save
 * 4. Transaction management - No manual session/transaction handling
 * 5. Lazy loading - Automatic relationship management
 *
 * This single class replaces multiple files in traditional setup:
 * - Old: Book.java + HibernateUtil.java + BookDAO.java
 * - New: Just Book.java + Spring Data JPA handles everything else
 */
@Entity
@Table(name = "books")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Book {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "book_id")
    private Long bookId;

    @NotBlank(message = "Title cannot be blank")
    @Column(name = "title", nullable = false, length = 100)
    private String title;

    @NotBlank(message = "Author cannot be blank")
    @Column(name = "author", nullable = false, length = 100)
    private String author;

    @NotBlank(message = "Category cannot be blank")
    @Column(name = "category", nullable = false, length = 50)
    private String category;

    @Positive(message = "Quantity must be greater than 0")
    @Column(name = "quantity", nullable = false)
    private Integer quantity;

    /**
     * Constructor for creating new books without ID (for adding new books)
     */
    public Book(String title, String author, String category, Integer quantity) {
        this.title = title;
        this.author = author;
        this.category = category;
        this.quantity = quantity;
    }
}
