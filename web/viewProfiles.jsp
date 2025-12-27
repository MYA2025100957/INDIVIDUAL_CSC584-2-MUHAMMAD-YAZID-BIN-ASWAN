<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="wrapper">
    <h1>All Student Profiles</h1>

    <!-- SEARCH + SORT -->
    <div class="form-shell">
        <form method="get" action="viewProfiles.jsp" class="two-col">
            <input type="text" name="search" placeholder="Search Student ID">
            <select name="sortField">
                <option value="student_id">Sort by Student ID</option>
                <option value="program">Sort by Programme</option>
                <option value="hobbies">Sort by Hobby</option>
            </select>
            <select name="sortOrder">
                <option value="ASC">Ascending</option>
                <option value="DESC">Descending</option>
            </select>
            <button type="submit" class="btn-submit">Apply</button>
        </form>
    </div>

    <br>

<%
    String search = request.getParameter("search");
    String sortField = request.getParameter("sortField");
    String sortOrder = request.getParameter("sortOrder");

    if (sortField == null) sortField = "student_id";
    if (sortOrder == null) sortOrder = "ASC";

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/student_profiles?useSSL=false",
            "root", ""
        );

        String sql = "SELECT * FROM profiles";

        if (search != null && !search.trim().isEmpty()) {
            sql += " WHERE student_id LIKE ?";
        }

        sql += " ORDER BY " + sortField + " " + sortOrder;

        ps = con.prepareStatement(sql);

        if (search != null && !search.trim().isEmpty()) {
            ps.setString(1, "%" + search + "%");
        }

        rs = ps.executeQuery();

        while (rs.next()) {
%>

    <!-- PROFILE CARD -->
    <div class="profile-box">

        <div class="profile-details">
            <p><b>Student ID:</b> <%= rs.getString("student_id") %></p>
            <p><b>Name:</b> <%= rs.getString("full_name") %></p>
            <p><b>Programme:</b> <%= rs.getString("program") %></p>
            <p><b>Hobbies:</b> <%= rs.getString("hobbies") %></p>
            <p><b>Email:</b> <%= rs.getString("email") %></p>
        </div>

        <div class="profile-actions">
            <form action="editProfile.jsp" method="get">
                <input type="hidden" name="studentId" value="<%= rs.getString("student_id") %>">
                <button class="btn-edit">EDIT</button>
            </form>

            <form action="deleteProfile" method="post" 
                  onsubmit="return confirm('Delete this profile?');">
                <input type="hidden" name="studentId" value="<%= rs.getString("student_id") %>">
                <button class="btn-reset">DELETE</button>
            </form>
        </div>

    </div>

<%
        }
    } catch (Exception e) {
        out.println(e);
    } finally {
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (con != null) con.close();
    }
%>

    <!-- BACK BUTTON -->
    <div style="margin-top: 40px; text-align: center;">
        <button class="btn-reset" onclick="history.back()">BACK</button>
    </div>

</div>

</body>
</html>
