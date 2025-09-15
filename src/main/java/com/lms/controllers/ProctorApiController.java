package com.lms.controllers;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import com.lms.repository.ProctorRepository;

@RestController
@RequestMapping("/api/proctor")
public class ProctorApiController {

    private final ProctorRepository proctorRepo;

    public ProctorApiController(ProctorRepository proctorRepo) {
        this.proctorRepo = proctorRepo;
    }

    // Small DTO for incoming JSON
    public static record ProctorFlag(Integer studentId, Integer testId, Boolean cheated, List<String> reasons) {}

    @PostMapping("/flag")
    public ResponseEntity<?> flag(@RequestBody ProctorFlag body) {
        if (body == null || body.studentId() == null || body.testId() == null) {
            return ResponseEntity.badRequest().body("Missing studentId or testId");
        }
        if (Boolean.TRUE.equals(body.cheated())) {
            String reason = (body.reasons() == null || body.reasons().isEmpty())
                    ? "cheat_detected"
                    : String.join(",", body.reasons());
            proctorRepo.upsertCheatFlag(body.studentId(), body.testId(), reason);
        }
        return ResponseEntity.ok().build();
    }
}
