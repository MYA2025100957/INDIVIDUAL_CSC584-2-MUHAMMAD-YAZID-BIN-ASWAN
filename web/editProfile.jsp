<%@ page import="java.sql.*,com.service.util.DBUtil" %>

<%
String studentId = request.getParameter("studentId");

String fullName="", nickName="", program="", email="", hobbies="", selfIntro="";
int age = 0;

if (studentId != null) {
    Connection con = DBUtil.getConnection();
    PreparedStatement ps =
        con.prepareStatement("SELECT * FROM profiles WHERE student_id=?");
    ps.setString(1, studentId);
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        fullName  = rs.getString("full_name");
        nickName  = rs.getString("nick_name");
        age       = rs.getInt("age");
        program   = rs.getString("program");
        email     = rs.getString("email");
        hobbies   = rs.getString("hobbies");
        selfIntro = rs.getString("self_intro");
    }

    rs.close();
    ps.close();
    con.close();
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="wrapper">
<h1>Edit Profile</h1>

<form action="updateProfile" method="post">

<input type="hidden" name="studentId" value="<%= studentId %>">

<label>Full Name</label>
<input type="text" name="fullName" value="<%= fullName %>" required>

<label>Nick Name</label>
<input type="text" name="nickName" value="<%= nickName %>">

<label>Age</label>
<input type="number" name="age" value="<%= age %>">

<label>Programme</label>
<input type="text" name="program" value="<%= program %>" required>

<label>Email</label>
<input type="email" name="email" value="<%= email %>" required>

<label>Hobbies</label>
<input type="text" name="hobbies" value="<%= hobbies %>">

<label>About</label>
<textarea name="selfIntro"><%= selfIntro %></textarea>

<div class="form-actions">
    <button type="submit" class="btn-submit">UPDATE</button>
    <button type="button" class="btn-reset" onclick="history.back()">CANCEL</button>
</div>

</form>
</div>

</body>
</html>
