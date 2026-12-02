package com.assignment.marks.controller;

import java.io.IOException;
import com.assignment.marks.model.StudentMarks;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/calculate")
public class MarksController extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String roll = value(request.getParameter("rollNumber"));
        String name = value(request.getParameter("name"));
        try {
            int javaMarks = Integer.parseInt(request.getParameter("javaMarks"));
            int dbmsMarks = Integer.parseInt(request.getParameter("dbmsMarks"));
            int webMarks = Integer.parseInt(request.getParameter("webMarks"));

            if (roll.isBlank() || name.isBlank() || !valid(javaMarks) || !valid(dbmsMarks) || !valid(webMarks)) {
                request.setAttribute("error", "Enter all details and marks between 0 and 100.");
                request.getRequestDispatcher("/index.jsp").forward(request, response);
                return;
            }
            StudentMarks student = new StudentMarks(roll, name, javaMarks, dbmsMarks, webMarks);
            request.setAttribute("student", student);
            request.getRequestDispatcher("/result.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Marks must be valid whole numbers.");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        }
    }

    private boolean valid(int marks) { return marks >= 0 && marks <= 100; }
    private String value(String input) { return input == null ? "" : input.trim(); }
}
