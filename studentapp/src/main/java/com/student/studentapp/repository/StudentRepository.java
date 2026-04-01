package com.student.studentapp.repository;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Repository;

import com.student.studentapp.model.Student;

@Repository
public class StudentRepository {
    private List<Student> students = new ArrayList<>();

    public StudentRepository() {
        students.add(new Student(1, "Aarav", "aarav@example.com"));
        students.add(new Student(2, "Diya", "diya@example.com"));
        students.add(new Student(3, "Rohan", "rohan@example.com"));
    }

    public List<Student> findAll() {
        return students;
    }
}
