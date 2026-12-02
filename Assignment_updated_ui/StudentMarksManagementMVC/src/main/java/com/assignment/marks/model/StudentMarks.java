package com.assignment.marks.model;

public class StudentMarks {
    private final String rollNumber;
    private final String name;
    private final int javaMarks;
    private final int dbmsMarks;
    private final int webMarks;

    public StudentMarks(String rollNumber, String name, int javaMarks, int dbmsMarks, int webMarks) {
        this.rollNumber = rollNumber;
        this.name = name;
        this.javaMarks = javaMarks;
        this.dbmsMarks = dbmsMarks;
        this.webMarks = webMarks;
    }

    public String getRollNumber() { return rollNumber; }
    public String getName() { return name; }
    public int getJavaMarks() { return javaMarks; }
    public int getDbmsMarks() { return dbmsMarks; }
    public int getWebMarks() { return webMarks; }
    public int getTotal() { return javaMarks + dbmsMarks + webMarks; }
    public double getPercentage() { return getTotal() / 3.0; }
    public String getResult() {
        return javaMarks >= 35 && dbmsMarks >= 35 && webMarks >= 35 ? "PASS" : "FAIL";
    }
}
