<%-- 
    Document   : viewProfiles
    Created on : Dec 2, 2026
    Author     : akmal
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>All Student Profiles</title>
        <link rel="stylesheet" href="CSS/style.css">
    </head>
    <body>
        <header class="navbar">
            <a href="index.html" class="brand">StudentProfilesDB</a>
            <nav class="nav-links" aria-label="Primary navigation">
                <a href="index.html">Add Profile</a>
                <a href="ProfileServlet?action=list" class="active">View All Profiles</a>
            </nav>
        </header>

        <main class="container container-wide">
            <h1>Student Profile Directory</h1>
            <p class="subtitle">Manage all registered student profiles stored in StudentProfilesDB.</p>

            <c:if test="${param.forwarded eq 'true'}">
                <div class="alert-error">No matching student profile found for the given search criteria. Showing all profiles below.</div>
            </c:if>

            <c:if test="${not empty param.message}">
                <div class="alert-success"><c:out value="${param.message}" /></div>
            </c:if>

            <c:if test="${not empty param.error}">
                <div class="alert-error"><c:out value="${param.error}" /></div>
            </c:if>

            <c:if test="${not empty error}">
                <div class="alert-error"><c:out value="${error}" /></div>
            </c:if>

            <form class="search-form" action="ProfileServlet" method="get">
                <input type="hidden" name="action" value="search">
                <div class="field">
                    <label for="profileQuery">Search by student ID or name</label>
                    <input type="search" id="profileQuery" name="query" value="<c:out value='${searchQuery}' />" placeholder="Enter a student ID or name" required>
                </div>
                <button type="submit" class="btn btn-primary">Search profiles</button>
                <c:if test="${hasSearch}">
                    <a href="ProfileServlet?action=list" class="btn btn-secondary">Show all profiles</a>
                </c:if>
            </form>

            <c:if test="${hasSearch}">
                <p class="search-status">Search results for <strong><c:out value="${searchSummary}" /></strong></p>
            </c:if>

            <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Programme</th>
                        <th>Email</th>
                        <th>Hobbies</th>
                        <th>Introduction</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${profiles}">
                        <tr>
                            <td><c:out value="${p.studentID}" /></td>
                            <td><c:out value="${p.name}" /></td>
                            <td><c:out value="${p.programme}" /></td>
                            <td><c:out value="${p.email}" /></td>
                            <td><c:out value="${p.hobbies}" /></td>
                            <td><c:out value="${p.introduction}" /></td>
                            <td>
                                <div class="table-actions">
                                <a href="ProfileServlet?action=edit&studentID=${p.studentID}" class="btn btn-edit">Edit</a>
                                <a href="ProfileServlet?action=delete&studentID=${p.studentID}" class="btn btn-delete" onclick="return confirm('Delete profile ${p.studentID}?');">Delete</a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty profiles}">
                        <tr>
                            <td colspan="7" class="empty-state">
                                <c:choose>
                                    <c:when test="${hasSearch}">No profiles matched this search. Try different search details.</c:when>
                                    <c:otherwise>No student profiles found in database.</c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
            </div>

            <br>
            <a href="index.html" class="btn btn-primary">+ Add New Profile</a>
        </main>
    </body>
</html>
