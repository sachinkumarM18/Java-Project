package com.student.service;

import java.security.SecureRandom;
import java.util.Optional;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.student.dto.StudentRequest;
import com.student.dto.StudentResponse;
import com.student.entity.StudentEntity;
import com.student.repository.StudentRepository;

@Service
public class StudentService {

	private static final Logger logger = LogManager.getLogger(StudentService.class);

	@Autowired
	private StudentRepository studentRepository;

	private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

	public StudentResponse registerStudent(StudentRequest studentRequest) {
		logger.info("Student registration started");

		// Check Whether email already exists or Not
		if (studentRepository.existsByEmail(studentRequest.getEmail())) {
			logger.warn("Registration failed. Email already exists: {}", studentRequest.getEmail());
			StudentResponse response = new StudentResponse();
			response.setMessage("This email is already registered.");
			return response;
		}

		StudentEntity studentEntity = new StudentEntity();
		studentEntity.setStudentName(studentRequest.getStudentName());
		studentEntity.setEmail(studentRequest.getEmail());
		studentEntity.setMobileNumber(studentRequest.getMobileNumber());
		studentEntity.setCourse(studentRequest.getCourse());
		studentEntity.setDepartment(studentRequest.getDepartment());

		String temporaryPassword = generatePassword();
		String hashedPassword = passwordEncoder.encode(temporaryPassword);

		studentEntity.setPassword(hashedPassword);
		studentEntity.setCreatedBy(studentRequest.getStudentName());
		studentEntity.setUpdatedBy(studentRequest.getStudentName());

		StudentEntity savedStudent = studentRepository.save(studentEntity);
		String displayStudentId = String.format("STU%03d", savedStudent.getStudentId());

		logger.info("Student registered successfully. Student ID: {}", savedStudent.getStudentId());

		StudentResponse studentResponse = new StudentResponse();
		studentResponse.setStudentId(savedStudent.getStudentId());
		studentResponse.setStudentName(savedStudent.getStudentName());
		studentResponse.setEmail(savedStudent.getEmail());
		studentResponse.setMessage("Student registed Successfully");
		studentResponse.setTemporaryPassword(temporaryPassword);
		studentResponse.setDisplayStudentId(displayStudentId);
		return studentResponse;

	}

	public StudentEntity loginStudent(String email, String password) {

		logger.info("Student login started");

		Optional<StudentEntity> optionalStudent = studentRepository.findByEmail(email);

		if (optionalStudent.isEmpty()) {
			logger.warn("Login failed: Student email not found");
			return null;
		}

		StudentEntity student = optionalStudent.get();

		boolean passwordMatches = passwordEncoder.matches(password, student.getPassword());

		if (!passwordMatches) {
			logger.warn("Login failed: Invalid password");
			return null;
		}

		logger.info("Student login successful");

		return student;
	}
	
	// Generate Student OTP
	public String generateStudentOTP(String identifier) {

		Optional<StudentEntity> optionalStudent;

		if (identifier.contains("@")) {
			optionalStudent = studentRepository.findByEmail(identifier);
		} else {
			optionalStudent = studentRepository.findByMobileNumber(identifier);
		}

		if (optionalStudent.isEmpty()) {
			logger.warn("OTP generation failed: Student not found");
			return null;
		}

		String otp = generateOTP();

		logger.info("Generated OTP: {}", otp);

		return otp;
	}
	
	// Reset Student Password
	public boolean resetStudentPassword(String identifier, String newPassword) {

		Optional<StudentEntity> optionalStudent;

		if (identifier.contains("@")) {
			optionalStudent = studentRepository.findByEmail(identifier);
		} else {
			optionalStudent = studentRepository.findByMobileNumber(identifier);
		}

		if (optionalStudent.isEmpty()) {
			logger.warn("Password reset failed: Student not found");
			return false;
		}

		StudentEntity student = optionalStudent.get();

		String hashedPassword = passwordEncoder.encode(newPassword);

		student.setPassword(hashedPassword);

		studentRepository.save(student);

		logger.info("Student password updated successfully");

		return true;
	}
	
	// Generate Password
	private String generatePassword() {
		String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ" + "abcdefghijklmnopqrstuvwxyz" + "0123456789" + "@#$%&";
		StringBuilder password = new StringBuilder();
		java.security.SecureRandom random = new java.security.SecureRandom();

		for (int i = 0; i < 10; i++) {
			int index = random.nextInt(characters.length());
			password.append(characters.charAt(index));
		}
		return password.toString();
	}
	
	// Generate OTP
	private String generateOTP() {
		SecureRandom random = new SecureRandom();
		int otp = 100000 + random.nextInt(900000);
		return String.valueOf(otp);
	}

}
