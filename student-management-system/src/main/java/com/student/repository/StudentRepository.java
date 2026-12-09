package com.student.repository;

import java.util.Optional;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.student.entity.StudentEntity;

@Repository
public interface StudentRepository extends CrudRepository<StudentEntity, Long> {

	boolean existsByEmail(String email);

	Optional<StudentEntity> findByEmail(String email);

	Optional<StudentEntity> findByMobileNumber(String mobileNumber);
}
