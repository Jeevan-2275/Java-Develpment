package com.example.student2.service;

import com.example.student2.model.Student;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

@Service
public class StudentService {

    private final List<Student> students = new ArrayList<>(Arrays.asList(
            new Student(1, "Ravi Sharma", "ravi@gmail.com", "Java"),
            new Student(2, "Priya Patel", "priya@gmail.com", "Python"),
            new Student(3, "Amit Verma", "amit@gmail.com", "Web Dev")
    ));

    public List<Student> getAll() {
        return students;
    }

    public Optional<Student> getById(int id) {
        return students.stream()
                .filter(student -> student.getId() == id)
                .findFirst();
    }

    public List<Student> getByCourse(String course) {
        List<Student> result = new ArrayList<>();
        for (Student student : students) {
            if (student.getCourse().equalsIgnoreCase(course)) {
                result.add(student);
            }
        }
        return result;
    }

    public Student add(Student student) {
        students.add(student);
        return student;
    }

    public Optional<Student> update(int id, Student updatedStudent) {
        for (Student student : students) {
            if (student.getId() == id) {
                student.setName(updatedStudent.getName());
                student.setEmail(updatedStudent.getEmail());
                student.setCourse(updatedStudent.getCourse());
                return Optional.of(student);
            }
        }
        return Optional.empty();
    }

    public boolean delete(int id) {
        return students.removeIf(student -> student.getId() == id);
    }
}