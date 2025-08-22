package com.shashank.code.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "problem_solutions")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ProblemSolution {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "problem_id", nullable = false)
    private Problem problem;

    private String name; // Brute Force, Improved, Optimized
    @Column(columnDefinition = "TEXT")
    private String logic;

    private String timeComplexity;
    private String spaceComplexity;

    @Column(columnDefinition = "TEXT")
    private String example;
}
