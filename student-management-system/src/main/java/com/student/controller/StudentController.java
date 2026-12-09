package com.student.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.student.dto.StudentRequest;
import com.student.dto.StudentResponse;
import com.student.entity.StudentEntity;
import com.student.service.StudentService;

import jakarta.servlet.http.HttpSession;

@Controller
public class StudentController {

	@Autowired
	private StudentService studentService;

	@PostMapping("/register")
	public String registerStudent(@ModelAttribute StudentRequest studentRequest, Model model) {

		StudentResponse response = studentService.registerStudent(studentRequest);

		if (response.getStudentId() == null) {
			model.addAttribute("errorMessage", response.getMessage());
			return "student-register";
		}

		model.addAttribute("registrationResponse", response);
		return "registration-success";
	}

	@GetMapping("/register")
	public String showRegistrationForm() {
		return "student-register";
	}

	@GetMapping("/login")
	public String showLoginPage() {
		return "login";
	}

	@PostMapping("/login")
	public String loginStudent(@RequestParam("email") String email, @RequestParam("password") String password,
			Model model, HttpSession session) {

		StudentEntity student = studentService.loginStudent(email, password);

		if (student == null) {
			model.addAttribute("errorMessage", "Invalid email or password");
			return "login";
		}

		session.setAttribute("loggedInStudentName", student.getStudentName());
		session.setAttribute("loggedInStudentEmail", student.getEmail());

		return "student-dashboard";
	}

	@GetMapping("/forgot-password")
	public String showForgotPasswordPage() {
		return "forgot-password";
	}

	@PostMapping("/forgot-password")
	public String generateOTP(@RequestParam("identifier") String identifier, Model model, HttpSession session) {

		String otp = studentService.generateStudentOTP(identifier);

		if (otp == null) {
			model.addAttribute("message",
					"If your account exists, an OTP has been generated. Check the application console.");
			return "forgot-password";
		}

		session.setAttribute("resetOTP", otp);
		session.setAttribute("resetIdentifier", identifier);
		session.setAttribute("otpGeneratedAt", System.currentTimeMillis());

		return "verify-otp";
	}

	@PostMapping("/verify-otp")
	public String verifyOTP(@RequestParam("otp") String enteredOTP, Model model, HttpSession session) {

		String generatedOTP = (String) session.getAttribute("resetOTP");

		Long otpGeneratedAt = (Long) session.getAttribute("otpGeneratedAt");

		if (generatedOTP == null || otpGeneratedAt == null) {
			model.addAttribute("errorMessage", "OTP session expired. Please generate a new OTP.");
			return "forgot-password";
		}

		// Check OTP expiration (2 minutes)
		long currentTime = System.currentTimeMillis();

		if (currentTime - otpGeneratedAt > 120000) {

			session.removeAttribute("resetOTP");
			session.removeAttribute("otpGeneratedAt");

			model.addAttribute("errorMessage", "OTP expired. Please generate a new OTP.");

			return "forgot-password";
		}

		// Verify OTP
		if (!generatedOTP.equals(enteredOTP)) {

			model.addAttribute("errorMessage", "Invalid OTP. Please try again.");
			model.addAttribute("generatedOTP", generatedOTP);

			return "verify-otp";
		}

		// OTP verified successfully
		session.removeAttribute("resetOTP");
		session.removeAttribute("otpGeneratedAt");

		session.setAttribute("otpVerified", true);

		return "reset-password";
	}

	@PostMapping("/reset-password")
	public String resetPassword(@RequestParam("newPassword") String newPassword,
			@RequestParam("confirmPassword") String confirmPassword, Model model, HttpSession session) {

		Boolean otpVerified = (Boolean) session.getAttribute("otpVerified");

		if (!Boolean.TRUE.equals(otpVerified)) {
			model.addAttribute("errorMessage", "Please verify your OTP first.");
			return "forgot-password";
		}

		if (!newPassword.equals(confirmPassword)) {
			model.addAttribute("errorMessage", "New password and confirm password do not match.");
			return "reset-password";
		}

		String identifier = (String) session.getAttribute("resetIdentifier");

		if (identifier == null) {
			model.addAttribute("errorMessage", "Password reset session expired. Please try again.");
			return "forgot-password";
		}

		boolean isUpdated = studentService.resetStudentPassword(identifier, newPassword);

		if (!isUpdated) {
			model.addAttribute("errorMessage", "Unable to update password. Please try again.");
			return "forgot-password";
		}

		session.removeAttribute("otpVerified");
		session.removeAttribute("resetIdentifier");
		session.removeAttribute("resetOTP");
		session.removeAttribute("otpGeneratedAt");

		model.addAttribute("successMessage", "Password updated successfully. Please login.");

		return "login";
	}

}
