
package com.campusconnect.controller;

import com.campusconnect.model.Student;
import com.campusconnect.repository.StudentRepository;
import java.util.Optional;

import jakarta.servlet.http.HttpSession;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class StudentController {

    private final StudentRepository studentRepository;

    private final BCryptPasswordEncoder passwordEncoder =
            new BCryptPasswordEncoder();

    public StudentController(StudentRepository studentRepository) {
        this.studentRepository = studentRepository;
    }

    // Home page
    @GetMapping("/")
    public String home() {
        return "home";
    }

    // Login page
    @GetMapping("/login")
    public String login() {
        return "login";
    }

    // Process login
    @PostMapping("/login")
    public String processLogin(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        Student student = studentRepository.findByEmail(email)
                .orElse(null);

        if (student == null ||
                student.getPassword() == null ||
                !passwordEncoder.matches(
                        password, student.getPassword())) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Invalid email or password!"
            );

            return "redirect:/login";
        }

        // Store logged-in student details in session
        session.setAttribute("loggedInStudentId", student.getId());
        session.setAttribute("loggedInStudentName", student.getName());

        return "redirect:/students";
    }

    // Registration page
    @GetMapping("/register")
    public String register() {
        return "register";
    }

    // Save a new student
    @PostMapping("/register")
    public String saveStudent(
            @ModelAttribute Student student,
            RedirectAttributes redirectAttributes) {

        if (studentRepository.existsByEmail(student.getEmail())) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "This email is already registered!"
            );

            return "redirect:/register";
        }

        // Encrypt password before saving
        student.setPassword(
                passwordEncoder.encode(student.getPassword())
        );

        studentRepository.save(student);

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Registration successful! Please log in."
        );

        return "redirect:/login";
    }

    // Display and search students
    @GetMapping("/students")
    public String showStudents(
            @RequestParam(required = false) String q,
            Model model) {

        if (q == null || q.trim().isEmpty()) {

            model.addAttribute(
                    "students",
                    studentRepository.findAll()
            );

        } else {

            model.addAttribute(
                    "students",
                    studentRepository
                            .findByNameContainingIgnoreCaseOrEmailContainingIgnoreCase(
                                    q.trim(), q.trim()
                            )
            );
        }

        model.addAttribute("q", q);

        model.addAttribute(
                "totalStudents",
                studentRepository.count()
        );

        return "students";
    }

    // Open edit student page
    @GetMapping("/students/edit/{id}")
    public String editStudent(
            @PathVariable Long id,
            Model model,
            RedirectAttributes redirectAttributes) {

        Student student = studentRepository.findById(id)
                .orElse(null);

        if (student == null) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Student not found!"
            );

            return "redirect:/students";
        }

        model.addAttribute("student", student);

        return "edit-student";
    }

    // Update student details
    @PostMapping("/students/update")
    public String updateStudent(
            @RequestParam Long id,
            @ModelAttribute Student updatedStudent,
            RedirectAttributes redirectAttributes) {

        Student student = studentRepository.findById(id)
                .orElse(null);

        if (student == null) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Student not found!"
            );

            return "redirect:/students";
        }

        student.setName(updatedStudent.getName());
        student.setEmail(updatedStudent.getEmail());
        student.setPhone(updatedStudent.getPhone());
        student.setDepartment(updatedStudent.getDepartment());
        student.setCourse(updatedStudent.getCourse());
        student.setGraduationYear(updatedStudent.getGraduationYear());
        student.setSkills(updatedStudent.getSkills());

        studentRepository.save(student);

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Student details updated successfully!"
        );

        return "redirect:/students";
    }

    // Delete student
    @PostMapping("/students/delete/{id}")
    public String deleteStudent(
            @PathVariable Long id,
            RedirectAttributes redirectAttributes) {

        if (!studentRepository.existsById(id)) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    "Student not found!"
            );

            return "redirect:/students";
        }

        studentRepository.deleteById(id);

        redirectAttributes.addFlashAttribute(
                "successMessage",
                "Student deleted successfully!"
        );

        return "redirect:/students";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/login";
    }
}
