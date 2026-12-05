package com.campusconnect.controller;

import com.campusconnect.model.Student;
import com.campusconnect.repository.StudentRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class StudentController {

    private final StudentRepository studentRepository;
    private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    public StudentController(StudentRepository studentRepository) {
        this.studentRepository = studentRepository;
    }

    // Public home page
    @GetMapping("/")
    public String home() {
        return "home";
    }

    // Show login page
    @GetMapping("/login")
    public String login() {
        return "login";
    }

    // Validate login credentials and create a session
    @PostMapping("/login")
    public String processLogin(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        String normalizedEmail = email == null ? "" : email.trim();
        Student student = studentRepository.findByEmail(normalizedEmail).orElse(null);

        boolean passwordMatches = false;
        if (student != null
                && student.getPassword() != null
                && student.getPassword().startsWith("$2")) {
            try {
                passwordMatches = passwordEncoder.matches(password, student.getPassword());
            } catch (IllegalArgumentException ignored) {
                // Existing accounts may have been created before password support was added.
                passwordMatches = false;
            }
        }

        if (!passwordMatches) {
            redirectAttributes.addFlashAttribute("errorMessage", "Invalid email or password. Please register a new account if this is an older account.");
            return "redirect:/login";
        }

        session.setAttribute("loggedInStudentId", student.getId());
        session.setAttribute("loggedInStudentName", student.getName());
        return "redirect:/students";
    }

    // Show registration page
    @GetMapping("/register")
    public String register() {
        return "register";
    }

    // Register a student
    @PostMapping("/register")
    public String saveStudent(
            @ModelAttribute Student student,
            RedirectAttributes redirectAttributes) {

        String email = student.getEmail() == null ? "" : student.getEmail().trim();
        String password = student.getPassword();

        if (student.getName() == null || student.getName().trim().isEmpty()
                || email.isEmpty() || password == null || password.length() < 6) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "Please enter your name, a valid email, and a password of at least 6 characters."
            );
            return "redirect:/register";
        }

        if (studentRepository.existsByEmail(email)) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", "This email is already registered!"
            );
            return "redirect:/register";
        }

        student.setEmail(email);
        student.setPassword(passwordEncoder.encode(password));
        studentRepository.save(student);

        redirectAttributes.addFlashAttribute(
                "successMessage", "Registration successful! Please log in."
        );
        return "redirect:/login";
    }

    // Display and search students (requires login)
    @GetMapping("/students")
    public String showStudents(
            @RequestParam(required = false) String q,
            Model model,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isLoggedIn(session)) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please log in to continue.");
            return "redirect:/login";
        }

        if (q == null || q.trim().isEmpty()) {
            model.addAttribute("students", studentRepository.findAll());
        } else {
            String search = q.trim();
            model.addAttribute(
                    "students",
                    studentRepository.findByNameContainingIgnoreCaseOrEmailContainingIgnoreCase(search, search)
            );
        }

        model.addAttribute("q", q);
        model.addAttribute("totalStudents", studentRepository.count());
        model.addAttribute("loggedInStudentName", session.getAttribute("loggedInStudentName"));
        return "students";
    }

    // Open the edit form
    @GetMapping("/students/edit/{id}")
    public String editStudent(
            @PathVariable Long id,
            Model model,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isLoggedIn(session)) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please log in to continue.");
            return "redirect:/login";
        }

        Student student = studentRepository.findById(id).orElse(null);
        if (student == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Student not found!");
            return "redirect:/students";
        }

        model.addAttribute("student", student);
        return "edit-student";
    }

    // Save edited student details
    @PostMapping("/students/update")
    public String updateStudent(
            @RequestParam Long id,
            @ModelAttribute Student updatedStudent,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isLoggedIn(session)) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please log in to continue.");
            return "redirect:/login";
        }

        Student student = studentRepository.findById(id).orElse(null);
        if (student == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Student not found!");
            return "redirect:/students";
        }

        String newEmail = updatedStudent.getEmail() == null ? "" : updatedStudent.getEmail().trim();
        if (newEmail.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Email address cannot be empty.");
            return "redirect:/students/edit/" + id;
        }

        if (!student.getEmail().equalsIgnoreCase(newEmail) && studentRepository.existsByEmail(newEmail)) {
            redirectAttributes.addFlashAttribute("errorMessage", "That email address is already used by another student.");
            return "redirect:/students/edit/" + id;
        }

        student.setName(updatedStudent.getName());
        student.setEmail(newEmail);
        student.setPhone(updatedStudent.getPhone());
        student.setDepartment(updatedStudent.getDepartment());
        student.setCourse(updatedStudent.getCourse());
        student.setGraduationYear(updatedStudent.getGraduationYear());
        student.setSkills(updatedStudent.getSkills());
        // Keep the existing password unchanged when editing profile details.
        studentRepository.save(student);

        redirectAttributes.addFlashAttribute("successMessage", "Student details updated successfully!");
        return "redirect:/students";
    }

    // Delete a student
    @PostMapping("/students/delete/{id}")
    public String deleteStudent(
            @PathVariable Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!isLoggedIn(session)) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please log in to continue.");
            return "redirect:/login";
        }

        if (!studentRepository.existsById(id)) {
            redirectAttributes.addFlashAttribute("errorMessage", "Student not found!");
            return "redirect:/students";
        }

        studentRepository.deleteById(id);
        redirectAttributes.addFlashAttribute("successMessage", "Student deleted successfully!");
        return "redirect:/students";
    }

    // Log out and end the current session
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    private boolean isLoggedIn(HttpSession session) {
        return session.getAttribute("loggedInStudentId") != null;
    }
}
