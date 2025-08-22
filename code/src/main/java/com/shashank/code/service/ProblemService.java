package com.shashank.code.service;

import com.shashank.code.entity.Problem;
import com.shashank.code.repository.ProblemRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ProblemService {
    private final ProblemRepository problemRepository;
    
    public List<Problem> getAllProblems() {
        return problemRepository.findAll();
    }
    
    public Problem getProblemById(Long id) {
        return problemRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Problem not found"));
    }
    
    public List<Problem> getProblemsByDifficulty(Problem.Difficulty difficulty) {
        return problemRepository.findByDifficulty(difficulty);
    }
    
    public List<Problem> getProblemsByTag(String tag) {
        return problemRepository.findByTagsContaining(tag);
    }
    
    public Problem createProblem(Problem problem) {
        return problemRepository.save(problem);
    }
}
