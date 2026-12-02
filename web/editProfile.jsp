<%-- 
    Document   : editProfile
    Created on : Dec 2, 2026
    Author     : akmal
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Student Profile</title>
        <link rel="stylesheet" href="CSS/style.css">
    </head>
    <body>
        <header class="navbar">
            <a href="index.html" class="brand">StudentProfilesDB</a>
            <nav class="nav-links" aria-label="Primary navigation">
                <a href="index.html">Add Profile</a>
                <a href="ProfileServlet?action=list">View All Profiles</a>
            </nav>
        </header>

        <main class="container">
            <h1>Edit Student Profile</h1>
            <p class="subtitle">Update the student details below and save changes to StudentProfilesDB.</p>

            <jsp:useBean id="profile" class="com.pwp.model.ProfileBean" scope="request" />

            <form action="ProfileServlet" method="POST">
                <input type="hidden" name="action" value="update">

                <div class="form-group">
                    <label for="studentID">Student ID (Primary Key - Read Only)</label>
                    <input type="text" id="studentID" name="studentID" value="<c:out value='${profile.studentID}' />" readonly>
                </div>

                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text" id="name" name="name" value="<c:out value='${profile.name}' />" maxlength="100" required>
                </div>

                <div class="form-group">
                    <label for="programme">Programme</label>
                    <input type="text" id="programme" name="programme" value="<c:out value='${profile.programme}' />" maxlength="100" required>
                </div>

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" value="<c:out value='${profile.email}' />" maxlength="100" required>
                </div>

                <div class="form-group">
                    <label for="hobbies">Hobbies</label>
                    <input type="text" id="hobbies" name="hobbies" value="<c:out value='${profile.hobbies}' />" maxlength="255" required>
                </div>

                <div class="form-group">
                    <label for="introduction">Self Introduction</label>
                    <textarea id="introduction" name="introduction" rows="4" maxlength="500" required><c:out value='${profile.introduction}' /></textarea>
                </div>

                <button type="submit" class="btn btn-primary">Update Profile</button>
                <a href="ProfileServlet?action=list" class="btn btn-secondary">Cancel</a>
            </form>
        </main>
    </body>
</html>
