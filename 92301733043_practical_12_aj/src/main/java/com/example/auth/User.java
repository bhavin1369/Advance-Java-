package com.example.auth;

import java.sql.Timestamp;

public class User {
    private int id;
    private String username;
    private String role;
    private Timestamp lastAccessTime;

    // getters and setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    public Timestamp getLastAccessTime() { return lastAccessTime; }
    public void setLastAccessTime(Timestamp lastAccessTime) { this.lastAccessTime = lastAccessTime; }
}
