package com.shashank.code.dto;

import lombok.*;
import java.util.List;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class ProblemWithSolutionsDto {
    private Long id;
    private String title;
    private String difficulty;
    private String description;
    private String tags;
    private String sampleInput;
    private String sampleOutput;
    private Integer timeLimit;
    private Integer memoryLimit;
    private List<SolutionDto> solutions;

    @Getter
    @Setter
    @AllArgsConstructor
    @NoArgsConstructor
    @Builder
    public static class SolutionDto {
        private Long id;
        private String name;
        private String logic;
        private String timeComplexity;
        private String spaceComplexity;
        private String example;
    }
}