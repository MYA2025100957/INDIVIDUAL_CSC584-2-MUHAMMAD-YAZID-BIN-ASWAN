package com.service.servlet;

import com.service.util.DBUtil;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String studentId = request.getParameter("studentId");
        String fullName  = request.getParameter("fullName");
        String nickName  = request.getParameter("nickName");
        String ageStr    = request.getParameter("age");
        String program   = request.getParameter("program");
        String email     = request.getParameter("email");
        String hobbies   = request.getParameter("hobbies");
        String selfIntro = request.getParameter("selfIntro");

        int age = 0;
        if (ageStr != null && !ageStr.isEmpty()) {
            age = Integer.parseInt(ageStr);
        }

        try {
            Connection con = DBUtil.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE profiles SET full_name=?, nick_name=?, age=?, program=?, email=?, hobbies=?, self_intro=? WHERE student_id=?"
            );

            ps.setString(1, fullName);
            ps.setString(2, nickName);
            ps.setInt(3, age);
            ps.setString(4, program);
            ps.setString(5, email);
            ps.setString(6, hobbies);
            ps.setString(7, selfIntro);
            ps.setString(8, studentId);

            ps.executeUpdate();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("viewProfiles.jsp");
    }
}
