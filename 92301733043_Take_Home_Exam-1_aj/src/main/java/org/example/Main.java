package org.example;

import java.util.List;

public class Main {
    public static void main(String[] args) {
        BookDAO dao = new BookDAO();

        // Add a book
        Book book1 = new Book(0, "Java Programming", "John Doe", 10);
        dao.addBook(book1);

        // Add another book
        Book book2 = new Book(0, "Python Basics", "Jane Smith", 5);
        dao.addBook(book2);

        // View all books
        System.out.println("All Books:");
        List<Book> allBooks = dao.getAllBooks();
        for (Book b : allBooks) {
            System.out.println(b);
        }

        // Search by title
        System.out.println("Search by title 'Java':");
        List<Book> javaBooks = dao.searchByTitle("Java");
        for (Book b : javaBooks) {
            System.out.println(b);
        }

        // Search by author
        System.out.println("Search by author 'Jane':");
        List<Book> janeBooks = dao.searchByAuthor("Jane");
        for (Book b : janeBooks) {
            System.out.println(b);
        }

        // Update book (assume id 1 exists)
        Book updateBook = new Book(1, "Java Programming Updated", "John Doe", 15);
        dao.updateBook(updateBook);

        // Delete book (assume id 2)
        dao.deleteBook(2);
    }
}
