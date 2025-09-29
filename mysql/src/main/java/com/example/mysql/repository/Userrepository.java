package com.example.mysql.repository;


import com.example.mysql.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface Userrepository extends JpaRepository<User,Long> {

    Optional<User>findByEmail(String email);

    List<User>findByNameContainingIgnoreCase(String name);
}
