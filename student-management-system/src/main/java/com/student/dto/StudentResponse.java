package com.student.dto;

public class StudentResponse {
	private Long studentId;
	private String studentName;
	private String email;
	private String message;
	private String temporaryPassword;

	private String displayStudentId;

	public String getDisplayStudentId() {
		return displayStudentId;
	}

	public void setDisplayStudentId(String displayStudentId) {
		this.displayStudentId = displayStudentId;
	}

	public Long getStudentId() {
		return studentId;
	}

	public void setStudentId(Long long1) {
		this.studentId = long1;
	}

	public String getStudentName() {
		return studentName;
	}

	public void setStudentName(String studentName) {
		this.studentName = studentName;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getMessage() {
		return message;
	}

	public void setMessage(String message) {
		this.message = message;
	}

	public String getTemporaryPassword() {
		return temporaryPassword;
	}

	public void setTemporaryPassword(String temporaryPassword) {
		this.temporaryPassword = temporaryPassword;
	}

}
