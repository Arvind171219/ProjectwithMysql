package com.example.mysql.service;
import com.example.mysql.entity.User;
import com.example.mysql.repository.Userrepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class UserService {

    @Autowired
    private Userrepository userRepository;

     // Get all users
        public List<User> getAllUsers() {
            return userRepository.findAll();
        }

        // Get user by ID
        public Optional<User> getUserById(Long id) {
            return userRepository.findById(id);
        }

        // Create new user
        public User createUser(User user) {
            return userRepository.save(user);
        }

        // Update user
        public User updateUser(Long id, User userDetails) {
            Optional<User> optionalUser = userRepository.findById(id);
            if (optionalUser.isPresent()) {
                User user = optionalUser.get();
                user.setName(userDetails.getName());
                user.setEmail(userDetails.getEmail());
                return userRepository.save(user);
            }
            return null;
        }

        // Delete user
        public boolean deleteUser(Long id) {
            if (userRepository.existsById(id)) {
                userRepository.deleteById(id);
                return true;
            }
            return false;
        }

        // Find user by email
        public Optional<User> getUserByEmail(String email) {
            return userRepository.findByEmail(email);
        }

        // Find users by name
        public List<User> getUsersByName(String name) {
            return userRepository.findByNameContainingIgnoreCase(name);
        }
        
}

