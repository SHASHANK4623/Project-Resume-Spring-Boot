package com.shashank.code.entity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(name = "users")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false)
    private String name;
    
    @Column(nullable = false, unique = true)
    private String email;
    
    @Column(nullable = false)
    private String password;
    
    @Column(name = "problems_solved", columnDefinition = "int default 0")
    private Integer problemsSolved = 0;
    
    @Column(name = "accuracy", columnDefinition = "double default 0.0")
    private Double accuracy = 0.0;
    
    @Column(name = "total_submissions", columnDefinition = "int default 0")
    private Integer totalSubmissions = 0;
    
    @Column(name = "created_at")
    private LocalDateTime createdAt = LocalDateTime.now();
}