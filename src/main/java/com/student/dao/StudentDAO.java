package com.student.dao;

import com.student.model.Student;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicInteger;

public class StudentDAO {
    // In-memory database for demo purposes
    private static List<Student> students = new ArrayList<>();
    private static AtomicInteger counter = new AtomicInteger(1);

    static {
        // Pre-populate some dummy data
        students.add(new Student(counter.getAndIncrement(), "Alice Smith", "alice@example.com", "Computer Science"));
        students.add(new Student(counter.getAndIncrement(), "Bob Johnson", "bob@example.com", "Mathematics"));
    }

    public void insertStudent(Student student) {
        student.setId(counter.getAndIncrement());
        students.add(student);
    }

    public Student selectStudent(int id) {
        Optional<Student> student = students.stream().filter(s -> s.getId() == id).findFirst();
        return student.orElse(null);
    }

    public List<Student> selectAllStudents() {
        return new ArrayList<>(students);
    }

    public boolean deleteStudent(int id) {
        return students.removeIf(s -> s.getId() == id);
    }

    public boolean updateStudent(Student student) {
        for (int i = 0; i < students.size(); i++) {
            if (students.get(i).getId() == student.getId()) {
                students.set(i, student);
                return true;
            }
        }
        return false;
    }
}
