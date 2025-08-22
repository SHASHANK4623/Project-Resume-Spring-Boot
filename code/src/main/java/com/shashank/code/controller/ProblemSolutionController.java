package com.shashank.code.controller;

import com.shashank.code.dto.ProblemWithSolutionsDto;
import com.shashank.code.entity.Problem;
import com.shashank.code.entity.ProblemSolution;
import com.shashank.code.repository.ProblemRepository;
import com.shashank.code.service.ProblemSolutionService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/solutions")
public class ProblemSolutionController {

    private final ProblemSolutionService solutionService;
    private final ProblemRepository problemRepository;

    public ProblemSolutionController(ProblemSolutionService solutionService,
                                     ProblemRepository problemRepository) {
        this.solutionService = solutionService;
        this.problemRepository = problemRepository;
    }

    @GetMapping("/{problemId}")
    public List<ProblemSolution> getSolutions(@PathVariable Long problemId) {
        return solutionService.getSolutionsByProblem(problemId);
    }

    @GetMapping("/problem/{problemId}")
    public ProblemWithSolutionsDto getProblemWithSolutions(@PathVariable Long problemId) {
        Problem problem = problemRepository.findById(problemId)
            .orElseThrow(() -> new RuntimeException("Problem not found"));

        List<ProblemSolution> solutions = solutionService.getSolutionsByProblem(problemId);

        List<ProblemWithSolutionsDto.SolutionDto> solutionDtos = solutions.stream()
            .map(s -> ProblemWithSolutionsDto.SolutionDto.builder()
                .id(s.getId())
                .name(s.getName())
                .logic(s.getLogic())
                .timeComplexity(s.getTimeComplexity())
                .spaceComplexity(s.getSpaceComplexity())
                .example(s.getExample())
                .build())
            .toList();

        return ProblemWithSolutionsDto.builder()
            .id(problem.getId())
            .title(problem.getTitle())
            .difficulty(problem.getDifficulty().name()) // <-- FIXED
            .description(problem.getDescription())
            .tags(problem.getTags())
            .sampleInput(problem.getSampleInput())
            .sampleOutput(problem.getSampleOutput())
            .timeLimit(problem.getTimeLimit())
            .memoryLimit(problem.getMemoryLimit())
            .solutions(solutionDtos)
            .build();
    }
}