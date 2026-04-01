package com.student.studentapp.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.student.studentapp.model.Student;
import com.student.studentapp.repository.StudentRepository;

@Service
public class StudentService {

    private final StudentRepository repository;

    public StudentService(StudentRepository repository) {
        this.repository = repository;
    }

    public List<Student> getStudents() {
        return repository.findAll();
    }
}
