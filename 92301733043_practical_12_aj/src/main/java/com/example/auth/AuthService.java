package com.example.auth;

import org.mindrot.jbcrypt.BCrypt;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Timestamp;
import java.util.Optional;
import java.util.Properties;

public class AuthService {
    private UserDao userDao;

    public AuthService() {
        Properties props = new Properties();
        try (InputStream in = getClass().getClassLoader().getResourceAsStream("jdbc.properties")) {
            if (in != null) props.load(in);
        } catch (IOException e) {
            e.printStackTrace();
        }
        String url = props.getProperty("jdbc.url");
        String user = props.getProperty("jdbc.user");
        String pwd = props.getProperty("jdbc.password");
        this.userDao = new UserDao(url, user, pwd);
    }

    public Optional<User> authenticate(String username, String password) {
        Optional<User> uOpt = userDao.findByUsername(username);
        if (!uOpt.isPresent()) return Optional.empty();
        String hash = userDao.getPasswordHash(username);
        if (hash != null && BCrypt.checkpw(password, hash)) {
            User u = uOpt.get();
            return Optional.of(u);
        }
        return Optional.empty();
    }

    public void updateLastAccess(User user) {
        Timestamp now = new Timestamp(System.currentTimeMillis());
        userDao.updateLastAccess(user.getId(), now);
    }
}
