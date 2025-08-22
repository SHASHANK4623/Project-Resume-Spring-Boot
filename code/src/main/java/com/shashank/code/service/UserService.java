package com.shashank.code.service;

import com.shashank.code.dto.UserLoginDto;
import com.shashank.code.dto.UserRegistrationDto;
import com.shashank.code.entity.User;
import com.shashank.code.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class UserService {
    private final UserRepository userRepository;
    
    public User registerUser(UserRegistrationDto dto) {
        // Check if user already exists
        if (userRepository.findByEmail(dto.getEmail()).isPresent()) {
            throw new RuntimeException("User with email already exists");
        }
        
        User user = new User();
        user.setName(dto.getName());
        user.setEmail(dto.getEmail());
        user.setPassword(dto.getPassword()); // In production, hash the password
        
        return userRepository.save(user);
    }
    
    public User loginUser(UserLoginDto dto) {
        Optional<User> userOpt = userRepository.findByEmail(dto.getEmail());
        if (userOpt.isEmpty()) {
            throw new RuntimeException("User not found");
        }
        
        User user = userOpt.get();
        if (!user.getPassword().equals(dto.getPassword())) { // In production, verify hashed password
            throw new RuntimeException("Invalid password");
        }
        
        return user;
    }
    
    public User getUserById(Long id) {
        return userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("User not found"));
    }
    
    public List<User> getLeaderboard() {
        return userRepository.findTopUsersByProblemsAndAccuracy();
    }
    
    public void updateUserStats(User user, boolean isAccepted) {
        user.setTotalSubmissions(user.getTotalSubmissions() + 1);
        if (isAccepted) {
            user.setProblemsSolved(user.getProblemsSolved() + 1);
        }
        user.setAccuracy((double) user.getProblemsSolved() / user.getTotalSubmissions() * 100);
        userRepository.save(user);
    }
}