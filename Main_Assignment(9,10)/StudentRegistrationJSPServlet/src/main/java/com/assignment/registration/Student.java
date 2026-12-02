package com.assignment.registration;

public class Student {
    private final String name;
    private final String email;
    private final String course;
    private final String phone;

    public Student(String name, String email, String course, String phone) {
        this.name = name;
        this.email = email;
        this.course = course;
        this.phone = phone;
    }

    public String getName() { return name; }
    public String getEmail() { return email; }
    public String getCourse() { return course; }
    public String getPhone() { return phone; }
}
