<%-- 
    Document   : profile
    Created on : Dec 2, 2026
    Author     : akmal
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Profile</title>
    <link rel="stylesheet" href="CSS/style.css">
</head>
<body>
    <a class="skip-link" href="#profile-content">Skip to profile</a>
    <header class="site-header">
        <a class="wordmark" href="index.html">Your Profile</a>
        <nav class="nav-links" aria-label="Profile management">
            <a href="ProfileServlet?action=list">Browse profiles</a>
        </nav>
    </header>
    <main id="profile-content" class="layout">
        <c:choose>
            <c:when test="${not empty error}">
                <section class="intro">
                    <p class="eyebrow">A LITTLE CHECK FIRST</p>
                    <h1 class="profile-title">Almost<br><em>there.</em></h1>
                </section>
                <section class="form-card">
                    <h2>Please check your details.</h2>
                    <p class="alert-error"><c:out value="${error}" /></p>
                    <p>Use your browser's Back button to return to your entries, or start a new form below.</p>
                    <a class="profile-back" href="index.html">Start a new form</a>
                </section>
            </c:when>
            <c:otherwise>
                <section class="intro">
                    <p class="eyebrow">A LITTLE SNAPSHOT OF YOU</p>
                    <h1 class="profile-title">Hello,<br><em><c:out value="${profile.name}" />.</em></h1>
                    <p class="intro-copy">Your story, in your own words. Here is your little corner of the web.</p>
                </section>
                <section class="form-card profile-card">
                    <p class="section-number">02 / YOUR PROFILE</p>
                    <h2>Nice to meet you.</h2>
                    <c:if test="${not empty message}">
                        <div class="alert-success"><c:out value="${message}" /></div>
                    </c:if>
                    <dl class="profile-details">
                        <div class="profile-detail profile-detail-wide">
                            <dt>Full name</dt>
                            <dd><c:out value="${profile.name}" /></dd>
                        </div>
                        <div class="profile-detail">
                            <dt>Student ID</dt>
                            <dd><c:out value="${profile.studentID}" /></dd>
                        </div>
                        <div class="profile-detail">
                            <dt>Programme</dt>
                            <dd><c:out value="${profile.programme}" /></dd>
                        </div>
                        <div class="profile-detail profile-detail-wide">
                            <dt>Email address</dt>
                            <dd><c:out value="${profile.email}" /></dd>
                        </div>
                        <div class="profile-detail profile-detail-wide">
                            <dt>Hobbies</dt>
                            <dd><c:out value="${profile.hobbies}" /></dd>
                        </div>
                        <div class="profile-detail profile-detail-wide">
                            <dt>Short self-introduction</dt>
                            <dd><c:out value="${profile.introduction}" /></dd>
                        </div>
                    </dl>
                    <div class="form-actions profile-actions">
                        <p>Your profile is saved in StudentProfilesDB.<br>Your details are part of the student directory.</p>
                        <a class="profile-back" href="ProfileServlet?action=list">Browse profiles</a>
                    </div>
                </section>
            </c:otherwise>
        </c:choose>
    </main>
</body>
</html>
