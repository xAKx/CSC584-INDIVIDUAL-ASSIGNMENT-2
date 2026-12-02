package com.pwp.controller;

import com.pwp.model.ProfileBean;
import com.pwp.util.DBConnection;
import java.io.IOException;
import java.net.URLEncoder;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    private static final String PROFILE_COLUMNS
            = "studentID, name, programme, email, hobbies, introduction";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            if ("edit".equals(action)) {
                showEditForm(request, response);
            } else if ("delete".equals(action)) {
                deleteProfile(request, response);
            } else if ("search".equals(action)) {
                searchProfiles(request, response);
            } else {
                listProfiles(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Unable to process the profile request.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        ProfileBean profile = readProfile(request);
        request.setAttribute("profile", profile);

        String validationError = validate(profile);
        if (validationError != null) {
            request.setAttribute("error", validationError);
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
            return;
        }

        try {
            if ("update".equals(action)) {
                updateProfile(profile);
                redirectToList(request, response, "Profile updated successfully");
            } else {
                insertProfile(profile);
                request.setAttribute("message", "Profile saved successfully!");
                request.getRequestDispatcher("/profile.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            if ("23505".equals(e.getSQLState()) && !"update".equals(action)) {
                request.setAttribute("error", "A profile with this student ID already exists.");
                request.getRequestDispatcher("/profile.jsp").forward(request, response);
                return;
            }
            throw new ServletException("Unable to save the profile to the database.", e);
        }
    }

    private void listProfiles(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        String sql = "SELECT " + PROFILE_COLUMNS + " FROM Profile ORDER BY name";
        try (Connection connection = DBConnection.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql);
                ResultSet results = statement.executeQuery()) {
            request.setAttribute("profiles", readProfiles(results));
        }
        request.getRequestDispatcher("/viewProfiles.jsp").forward(request, response);
    }

    private void searchProfiles(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        String query = request.getParameter("query");
        query = query == null ? "" : query.trim();
        boolean hasSearch = !query.isEmpty();

        request.setAttribute("searchQuery", query);
        request.setAttribute("hasSearch", hasSearch);
        request.setAttribute("searchSummary", query);

        if (!hasSearch) {
            request.setAttribute("profiles", Collections.emptyList());
            request.setAttribute("error", "Enter a student ID or name to search.");
        } else {
            String sql = "SELECT " + PROFILE_COLUMNS
                    + " FROM Profile WHERE studentID = ? OR LOWER(name) LIKE ? ORDER BY name";
            try (Connection connection = DBConnection.getConnection();
                    PreparedStatement statement = connection.prepareStatement(sql)) {
                statement.setString(1, query);
                statement.setString(2, "%" + query.toLowerCase(Locale.ENGLISH) + "%");
                try (ResultSet results = statement.executeQuery()) {
                    request.setAttribute("profiles", readProfiles(results));
                }
            }
        }
        request.getRequestDispatcher("/viewProfiles.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        String sql = "SELECT " + PROFILE_COLUMNS + " FROM Profile WHERE studentID = ?";
        ProfileBean profile = null;
        try (Connection connection = DBConnection.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, request.getParameter("studentID"));
            try (ResultSet results = statement.executeQuery()) {
                if (results.next()) {
                    profile = readProfile(results);
                }
            }
        }

        if (profile == null) {
            response.sendRedirect(request.getContextPath()
                    + "/ProfileServlet?action=list&error="
                    + URLEncoder.encode("Student ID not found", "UTF-8"));
            return;
        }
        request.setAttribute("profile", profile);
        request.getRequestDispatcher("/editProfile.jsp").forward(request, response);
    }

    private void deleteProfile(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String sql = "DELETE FROM Profile WHERE studentID = ?";
        try (Connection connection = DBConnection.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, request.getParameter("studentID"));
            statement.executeUpdate();
        }
        redirectToList(request, response, "Profile deleted successfully");
    }

    private void insertProfile(ProfileBean profile) throws SQLException {
        String sql = "INSERT INTO Profile (" + PROFILE_COLUMNS + ") VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection connection = DBConnection.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            bindProfile(statement, profile);
            statement.executeUpdate();
        }
    }

    private void updateProfile(ProfileBean profile) throws SQLException {
        String sql = "UPDATE Profile SET name = ?, programme = ?, email = ?, "
                + "hobbies = ?, introduction = ? WHERE studentID = ?";
        try (Connection connection = DBConnection.getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, profile.getName());
            statement.setString(2, profile.getProgramme());
            statement.setString(3, profile.getEmail());
            statement.setString(4, profile.getHobbies());
            statement.setString(5, profile.getIntroduction());
            statement.setString(6, profile.getStudentID());
            statement.executeUpdate();
        }
    }

    private ProfileBean readProfile(HttpServletRequest request) {
        return new ProfileBean(
                request.getParameter("studentID"),
                request.getParameter("name"),
                request.getParameter("programme"),
                request.getParameter("email"),
                request.getParameter("hobbies"),
                request.getParameter("introduction"));
    }

    private ProfileBean readProfile(ResultSet results) throws SQLException {
        return new ProfileBean(
                results.getString("studentID"),
                results.getString("name"),
                results.getString("programme"),
                results.getString("email"),
                results.getString("hobbies"),
                results.getString("introduction"));
    }

    private List<ProfileBean> readProfiles(ResultSet results) throws SQLException {
        List<ProfileBean> profiles = new ArrayList<ProfileBean>();
        while (results.next()) {
            profiles.add(readProfile(results));
        }
        return profiles;
    }

    private void bindProfile(PreparedStatement statement, ProfileBean profile)
            throws SQLException {
        statement.setString(1, profile.getStudentID());
        statement.setString(2, profile.getName());
        statement.setString(3, profile.getProgramme());
        statement.setString(4, profile.getEmail());
        statement.setString(5, profile.getHobbies());
        statement.setString(6, profile.getIntroduction());
    }

    private String validate(ProfileBean profile) {
        if (isBlank(profile.getStudentID()) || isBlank(profile.getName())
                || isBlank(profile.getProgramme()) || isBlank(profile.getEmail())) {
            return "Complete all required profile fields before submitting.";
        }
        if (profile.getStudentID().length() > 20 || profile.getName().length() > 100
                || profile.getProgramme().length() > 100 || profile.getEmail().length() > 100
                || profile.getHobbies().length() > 255 || profile.getIntroduction().length() > 500) {
            return "One or more fields exceed the allowed length.";
        }
        if (!profile.getEmail().matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            return "Enter a valid email address.";
        }
        return null;
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    private void redirectToList(HttpServletRequest request, HttpServletResponse response,
            String message) throws IOException {
        response.sendRedirect(request.getContextPath()
                + "/ProfileServlet?action=list&message="
                + URLEncoder.encode(message, "UTF-8"));
    }
}
