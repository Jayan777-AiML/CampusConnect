
package com.campusconnect.model;

import jakarta.persistence.*;

@Entity     //Marks the class as a database entity
@Table(name = "students")       //	Specifies the database table name
public class Student {

    @Id     //Defines the primary key
    @GeneratedValue(strategy = GenerationType.IDENTITY)     //Automatically generates IDs when a new student is inserted.

    private Long id;

    @Column(nullable = false)       //	Configures database columns
    private String name;

    @Column(nullable = false)
    private String password;

    @Column(nullable = false, unique = true)
    private String email;

    private String phone;

    private String department;

    private String course;

    private Integer graduationYear;

    private String skills;

    // Default constructor
    public Student() {
    }

    // Parameterized constructor
    public Student(String name, String email,
                   String phone, String department,
                   String course, Integer graduationYear,
                   String skills) {

        this.name = name;
        this.email = email;
        this.phone = phone;
        this.department = department;
        this.course = course;
        this.graduationYear = graduationYear;
        this.skills = skills;
    }

    // Getters and Setters

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getDepartment() {
        return department;
    }

    public void setDepartment(String department) {
        this.department = department;
    }

    public String getCourse() {
        return course;
    }

    public void setCourse(String course) {
        this.course = course;
    }

    public Integer getGraduationYear() {
        return graduationYear;
    }

    public void setGraduationYear(Integer graduationYear) {
        this.graduationYear = graduationYear;
    }

    public String getSkills() {
        return skills;
    }

    public void setSkills(String skills) {
        this.skills = skills;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}
