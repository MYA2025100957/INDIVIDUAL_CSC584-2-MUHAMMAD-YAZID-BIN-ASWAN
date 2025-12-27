package com.service.servlet;

import com.service.model.ProfileBean;
import com.service.util.DBUtil;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@MultipartConfig(maxFileSize = 2 * 1024 * 1024)
public class ProfileServlet extends HttpServlet {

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
        if (ageStr != null && !ageStr.trim().isEmpty()) {
            try {
                age = Integer.parseInt(ageStr);
            } catch (Exception e) {
                age = 0;
            }
        }

        byte[] photoBytes = null;
        Part photoPart = request.getPart("photo");
        if (photoPart != null && photoPart.getSize() > 0) {
            InputStream is = photoPart.getInputStream();
            byte[] buffer = new byte[(int) photoPart.getSize()];
            is.read(buffer);
            photoBytes = buffer;
            is.close();
        }

        ProfileBean profile = new ProfileBean();
        profile.setStudentId(studentId);
        profile.setFullName(fullName);
        profile.setNickName(nickName);
        profile.setAge(age);
        profile.setProgram(program);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setSelfIntro(selfIntro);
        profile.setPhoto(photoBytes);

        String sql =
            "INSERT INTO profiles " +
            "(student_id, full_name, nick_name, age, program, email, hobbies, self_intro, photo) " +
            "VALUES (?,?,?,?,?,?,?,?,?)";

        try {
            Connection con = DBUtil.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, profile.getStudentId());
            ps.setString(2, profile.getFullName());
            ps.setString(3, profile.getNickName());
            ps.setInt(4, profile.getAge());
            ps.setString(5, profile.getProgram());
            ps.setString(6, profile.getEmail());
            ps.setString(7, profile.getHobbies());
            ps.setString(8, profile.getSelfIntro());
            ps.setBytes(9, profile.getPhoto());

            ps.executeUpdate();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("studentId", studentId);
        request.setAttribute("fullName", fullName);
        request.setAttribute("nickName", nickName);
        request.setAttribute("age", age);
        request.setAttribute("program", program);
        request.setAttribute("email", email);
        request.setAttribute("hobbies", hobbies);
        request.setAttribute("selfIntro", selfIntro);

        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }
}
