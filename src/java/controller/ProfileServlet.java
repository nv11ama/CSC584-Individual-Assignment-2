
package controller;

import model.ProfileBean;
import model.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    // Save Profile
    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        ProfileBean profile = new ProfileBean();

        profile.setStudentID(request.getParameter("studentID"));
        profile.setName(request.getParameter("name"));
        profile.setProgramme(request.getParameter("programme"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));

        String sql = "INSERT INTO Profile "
                + "(studentID, name, programme, email, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection()) {

            if (conn == null) {
                throw new SQLException("Database connection failed.");
            }

            try (PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, profile.getStudentID());
                ps.setString(2, profile.getName());
                ps.setString(3, profile.getProgramme());
                ps.setString(4, profile.getEmail());
                ps.setString(5, profile.getHobbies());
                ps.setString(6, profile.getIntroduction());

                ps.executeUpdate();
            }

            request.setAttribute("profile", profile);

            request.getRequestDispatcher("profile.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500,
                    "Error saving profile: " + e.getMessage());
        }
    }

    // Retrieve All Profiles
    
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<ProfileBean> profiles = new ArrayList<>();

        String searchBy = request.getParameter("searchBy");
        String keyword = request.getParameter("keyword");

        String filterBy = request.getParameter("filterBy");
        String filterValue = request.getParameter("filterValue");

        String sql;
        String column = null;
        String value = null;

        // Check Search request
        if (keyword != null && !keyword.trim().isEmpty()) {

            if ("name".equals(searchBy)) {
                column = "name";
            } else {
                column = "studentID";
            }

            value = keyword.trim();

        } 
        // Check Filter request
        else if (filterValue != null && !filterValue.trim().isEmpty()) {

            if ("programme".equals(filterBy)) {
                column = "programme";
            } else if ("hobbies".equals(filterBy)) {
                column = "hobbies";
            }

            value = filterValue.trim();
        }

        // Prepare SQL query
        if (column != null) {
            sql = "SELECT * FROM Profile WHERE UPPER("
                    + column + ") LIKE UPPER(?)";
        } else {
            sql = "SELECT * FROM Profile";
        }

        try (Connection conn = DBConnection.getConnection()) {

            if (conn == null) {
                throw new SQLException("Database connection failed.");
            }

            try (PreparedStatement ps = conn.prepareStatement(sql)) {

                if (column != null) {
                    ps.setString(1, "%" + value + "%");
                }

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        ProfileBean profile = new ProfileBean();

                        profile.setStudentID(rs.getString("studentID"));
                        profile.setName(rs.getString("name"));
                        profile.setProgramme(rs.getString("programme"));
                        profile.setEmail(rs.getString("email"));
                        profile.setHobbies(rs.getString("hobbies"));
                        profile.setIntroduction(rs.getString("introduction"));

                        profiles.add(profile);
                    }
                }
            }

            request.setAttribute("profiles", profiles);

            request.getRequestDispatcher("/viewProfile.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500,
                    "Error retrieving profiles: " + e.getMessage());
        }
    }

}