package com.assignment.tags;

import java.io.IOException;
import jakarta.servlet.jsp.JspException;
import jakarta.servlet.jsp.tagext.SimpleTagSupport;

public class CollegeTag extends SimpleTagSupport {
    @Override
    public void doTag() throws JspException, IOException {
        getJspContext().getOut().write(
            "<div class='notice'>" +
            "<h2>Thakur College of Engineering and Technology</h2>" +
            "<p><b>Location:</b> Kandivali East, Mumbai, Maharashtra</p>" +
            "<p><b>Type:</b> Engineering College</p>" +
            "<p><b>Department:</b> Computer Engineering</p>" +
            "</div>"
        );
    }
}
