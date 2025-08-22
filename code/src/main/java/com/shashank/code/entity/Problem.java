package com.shashank.code.entity;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

@Entity
@Table(name = "problems")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Problem {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false)
    private String title;
    
    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Difficulty difficulty;
    
    @Column(columnDefinition = "TEXT")
    private String description;
    
    private String tags;
    
    @Column(name = "sample_input", columnDefinition = "TEXT")
    private String sampleInput;
    
    @Column(name = "sample_output", columnDefinition = "TEXT")
    private String sampleOutput;
    
    @Column(name = "time_limit")
    private Integer timeLimit = 1000; // milliseconds
    
    @Column(name = "memory_limit")
    private Integer memoryLimit = 256; // MB
    
    public enum Difficulty {
        EASY, MEDIUM, HARD
    }
}
