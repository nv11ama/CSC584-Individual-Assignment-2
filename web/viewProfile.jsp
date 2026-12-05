<%-- 
    Document   : viewProfile
    Created on : Dec 5, 2026, 1:14:07 PM
    Author     : noviana
--%>

<%@page import="java.util.List"%>
<%@page import="model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <title>View Student Profiles</title>
        <meta charset="UTF-8">

        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #e6f5ff;
                padding: 30px;
            }

            .container {
                max-width: 1100px;
                margin: auto;
                background: white;
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }

            h2 {
                text-align: center;
                color: #345995;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 25px;
            }

            th, td {
                padding: 12px;
                border: 1px solid #ddd;
                text-align: left;
            }

            th {
                background-color: #345995;
                color: white;
            }

            tr:nth-child(even) {
                background-color: #f2f4f8;
            }

            .button {
                display: inline-block;
                background: #345995;
                color: white;
                padding: 12px 20px;
                text-decoration: none;
                border-radius: 5px;
                margin-top: 20px;
            }
        </style>
    </head>

    <body>

        <div class="container">

            <h2>All Student Profiles</h2>
            
            <form action="ProfileServlet" method="GET"
                  style="margin: 20px 0;">            
            
            <div style="display: flex; justify-content: space-between;
                        align-items: center; gap: 10px; flex-wrap: wrap;
                        margin: 25px 0;">

                <!-- Search Profile -->
                <form action="ProfileServlet" method="GET"
                      style="display:flex; align-items:center; gap:10px;">

                    <label>Search By:</label>

                    <select name="searchBy" required style="padding:10px;">
                        <option value="studentID">Student ID</option>
                        <option value="name">Name</option>
                    </select>

                    <input type="text" name="keyword"
                           placeholder="Enter Student ID or Name"
                           required style="padding:10px; width:220px;">

                    <button type="submit">Search</button>
                </form>

                <!-- Filter Profiles -->
                <form action="ProfileServlet" method="GET"
                      style="display:flex; align-items:center; gap:10px;">

                    <label>Filter By:</label>

                    <select name="filterBy" required style="padding:10px;">
                        <option value="programme">Programme</option>
                        <option value="hobbies">Hobbies</option>
                    </select>

                    <input type="text" name="filterValue"
                           placeholder="Enter Programme or Hobbies"
                           required style="padding:10px; width:220px;">

                    <button type="submit">Filter</button>
                </form>

            </div>

            <table>
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Programme</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Introduction</th>
                </tr>

                <%
                    List<ProfileBean> profiles =
                        (List<ProfileBean>) request.getAttribute("profiles");

                    if (profiles != null && !profiles.isEmpty()) {
                        for (ProfileBean p : profiles) {
                %>

                <tr>
                    <td><%= p.getStudentID() %></td>
                    <td><%= p.getName() %></td>
                    <td><%= p.getProgramme() %></td>
                    <td><%= p.getEmail() %></td>
                    <td><%= p.getHobbies() %></td>
                    <td><%= p.getIntroduction() %></td>
                </tr>

                <%
                        }
                    } else {
                %>

                <tr>
                    <td colspan="6" style="text-align:center;">
                        No profiles found.
                    </td>
                </tr>

                <%
                    }
                %>

            </table>

            <a href="index.html" class="button">Back to Profile Form</a>

        </div>

    </body>
</html>

