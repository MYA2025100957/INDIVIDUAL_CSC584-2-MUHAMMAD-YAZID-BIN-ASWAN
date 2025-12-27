<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Profile Form</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="wrapper">
    <h1>Student Profile Form</h1>

    <form action="submitProfile" method="post" enctype="multipart/form-data">

        <div class="two-col">
            <div class="field-block">
                <label>Full Name *</label>
                <input type="text" name="fullName" required>
            </div>

            <div class="field-block">
                <label>Student ID *</label>
                <input type="text" name="studentId" required>
            </div>
        </div>

        <div class="two-col">
            <div class="field-block">
                <label>Nick Name</label>
                <input type="text" name="nickName">
            </div>

            <div class="field-block">
                <label>Age</label>
                <input type="number" name="age">
            </div>
        </div>

        <div class="field-block">
            <label>Programme *</label>
            <input type="text" name="program" required>
        </div>

        <div class="field-block">
            <label>Email *</label>
            <input type="email" name="email" required>
        </div>

        <div class="field-block">
            <label>Hobbies</label>
            <input type="text" name="hobbies">
        </div>

        <div class="field-block photo-row">
            <div class="photo-preview"></div>
            <div>
                <label>Upload Photo</label>
                <input type="file" name="photo">
            </div>
        </div>

        <div class="field-block">
            <label>Self Introduction</label>
            <textarea name="selfIntro" rows="4"></textarea>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn-submit">Send</button>
            <button type="reset" class="btn-reset">Clear</button>
        </div>

    </form>
</div>

</body>
</html>
