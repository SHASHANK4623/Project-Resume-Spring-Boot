package com.shashank.code.controller;

import com.shashank.code.entity.Problem;
import com.shashank.code.service.ProblemService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/problems")
@RequiredArgsConstructor
@Tag(name = "Problem Management", description = "APIs for managing DSA problems")
public class ProblemController {
    private final ProblemService problemService;
    
    @GetMapping
    @Operation(summary = "Get all problems")
    public ResponseEntity<List<Problem>> getAllProblems() {
        List<Problem> problems = problemService.getAllProblems();
        return ResponseEntity.ok(problems);
    }
    
    @GetMapping("/{id}")
    @Operation(summary = "Get problem by ID")
    public ResponseEntity<Problem> getProblemById(@PathVariable Long id) {
        try {
            Problem problem = problemService.getProblemById(id);
            return ResponseEntity.ok(problem);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @GetMapping("/difficulty/{difficulty}")
    @Operation(summary = "Get problems by difficulty")
    public ResponseEntity<List<Problem>> getProblemsByDifficulty(@PathVariable Problem.Difficulty difficulty) {
        List<Problem> problems = problemService.getProblemsByDifficulty(difficulty);
        return ResponseEntity.ok(problems);
    }
    
    @GetMapping("/tag/{tag}")
    @Operation(summary = "Get problems by tag")
    public ResponseEntity<List<Problem>> getProblemsByTag(@PathVariable String tag) {
        List<Problem> problems = problemService.getProblemsByTag(tag);
        return ResponseEntity.ok(problems);
    }
    
    @PostMapping
    @Operation(summary = "Create a new problem")
    public ResponseEntity<Problem> createProblem(@RequestBody Problem problem) {
        Problem created = problemService.createProblem(problem);
        return ResponseEntity.ok(created);
    }
}
