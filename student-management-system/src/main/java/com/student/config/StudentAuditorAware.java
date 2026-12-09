
package com.student.config;

import java.util.Optional;

import org.springframework.data.domain.AuditorAware;
import org.springframework.stereotype.Component;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Component
public class StudentAuditorAware implements AuditorAware<String> {

	private final HttpServletRequest request;

	public StudentAuditorAware(HttpServletRequest request) {
		this.request = request;
	}

	@Override
	public Optional<String> getCurrentAuditor() {

		HttpSession session = request.getSession(false);

		if (session == null) {
			return Optional.empty();
		}

		String studentName = (String) session.getAttribute("loggedInStudentName");

		return Optional.ofNullable(studentName);
	}
}
