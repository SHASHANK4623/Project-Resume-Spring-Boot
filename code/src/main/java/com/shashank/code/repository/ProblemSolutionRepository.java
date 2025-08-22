package com.shashank.code.repository;

import com.shashank.code.entity.ProblemSolution;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ProblemSolutionRepository extends JpaRepository<ProblemSolution, Long> {
    List<ProblemSolution> findByProblemId(Long problemId);
}
