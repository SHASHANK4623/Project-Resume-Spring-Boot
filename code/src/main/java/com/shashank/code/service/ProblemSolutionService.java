package com.shashank.code.service;

import com.shashank.code.entity.ProblemSolution;
import com.shashank.code.repository.ProblemSolutionRepository;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class ProblemSolutionService {

    private final ProblemSolutionRepository solutionRepository;

    public ProblemSolutionService(ProblemSolutionRepository solutionRepository) {
        this.solutionRepository = solutionRepository;
    }

    public List<ProblemSolution> getSolutionsByProblem(Long problemId) {
        return solutionRepository.findByProblemId(problemId);
    }
}
