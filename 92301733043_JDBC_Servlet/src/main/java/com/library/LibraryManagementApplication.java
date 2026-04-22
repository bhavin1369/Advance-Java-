package com.library;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

/**
 * Spring Boot Application Entry Point
 *
 * This class is the main entry point for the Spring Boot application.
 * It replaces the traditional web.xml configuration and servlet container setup.
 *
 * How it simplifies development compared to traditional Servlet + JSP + Hibernate:
 * 1. Embedded Tomcat - No need to install/configure separate application server
 * 2. Auto-configuration - Spring Boot automatically configures beans based on classpath
 * 3. Single entry point - No complex web.xml or filter chains to manage
 * 4. Built-in dependency injection - Manages all bean lifecycles automatically
 * 5. Convention over configuration - Follows sensible defaults
 */
@SpringBootApplication
public class LibraryManagementApplication {

    public static void main(String[] args) {
        SpringApplication.run(LibraryManagementApplication.class, args);
        System.out.println("=".repeat(60));
        System.out.println("Library Management System - Spring Boot Edition");
        System.out.println("Access at: http://localhost:8080");
        System.out.println("=".repeat(60));
    }

    /**
     * Password encoder bean for Spring Security
     * Replaces manual password hashing in traditional applications
     *
     * Benefits:
     * - BCrypt automatically handles salt generation
     * - Configurable strength levels
     * - Protects against rainbow table attacks
     * - Automatically managed by Spring Security
     */
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}
