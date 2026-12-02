package com.assignment.registration;

import java.io.IOException;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
    @SuppressWarnings("unchecked")
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = clean(request.getParameter("name"));
        String email = clean(request.getParameter("email"));
        String phone = clean(request.getParameter("phone"));
        String course = clean(request.getParameter("course"));

        if (name.isBlank() || email.isBlank() || phone.isBlank() || course.isBlank()) {
            request.setAttribute("error", "Please fill in all fields.");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        List<Student> students = (List<Student>) getServletContext().getAttribute("students");
        if (students == null) {
            synchronized (getServletContext()) {
                students = (List<Student>) getServletContext().getAttribute("students");
                if (students == null) {
                    students = new CopyOnWriteArrayList<>();
                    getServletContext().setAttribute("students", students);
                }
            }
        }
        students.add(new Student(name, email, course, phone));
        response.sendRedirect(request.getContextPath() + "/students");
    }

    private String clean(String value) {
        return value == null ? "" : value.trim();
    }
}
