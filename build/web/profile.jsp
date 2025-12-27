<%@ page contentType="text/html; charset=UTF-8" %>
<%
    String studentId = (String) request.getAttribute("studentId");
    String fullName  = (String) request.getAttribute("fullName");
    String nickName  = (String) request.getAttribute("nickName");
    String program   = (String) request.getAttribute("program");
    String email     = (String) request.getAttribute("email");
    String hobbies   = (String) request.getAttribute("hobbies");
    String selfIntro = (String) request.getAttribute("selfIntro");

    Integer ageObj = (Integer) request.getAttribute("age");
    String age = (ageObj != null) ? String.valueOf(ageObj) : "—";

    if (studentId == null) studentId = "—";
    if (fullName == null) fullName = "—";
    if (nickName == null) nickName = "—";
    if (program == null) program = "—";
    if (email == null) email = "—";
    if (hobbies == null) hobbies = "—";
    if (selfIntro == null) selfIntro = "—";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Profile Preview</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="profile-wrapper">

    <h1>Profile Preview</h1>

    <div class="profile-box">

        <div class="profile-photo">
            <div class="placeholder"></div>
        </div>

        <div class="profile-details">
            <p><strong>Student ID:</strong> <%= studentId %></p>
            <p><strong>Full Name:</strong> <%= fullName %></p>
            <p><strong>Nick Name:</strong> <%= nickName %></p>
            <p><strong>Age:</strong> <%= age %></p>
            <p><strong>Programme:</strong> <%= program %></p>
            <p><strong>Email:</strong> <%= email %></p>
            <p><strong>Hobbies:</strong> <%= hobbies %></p>

            <p><strong>ABOUT:</strong><br>
                <span class="about-text"><%= selfIntro %></span>
            </p>
        </div>

    </div>

    <!-- ✅ BUTTONS AREA -->
    <div class="profile-buttons">

        <!-- NEW: EDIT FORM button (replaces old View All placement) -->
        <a href="index.jsp" class="btn-edit">EDIT FORM</a>

        <!-- MOVED: View All Profiles BEFORE Print -->
        <a href="viewProfiles.jsp" class="btn-edit">VIEW ALL PROFILES</a>

        <button onclick="window.print()" class="btn-print">PRINT</button>

    </div>

</div>

</body>
</html>
