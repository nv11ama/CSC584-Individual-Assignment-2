<%-- 
    Document   : profile
    Created on : Dec 5, 2026, 1:12:17 PM
    Author     : noviana
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Student Profile</title>
        <meta charset="UTF-8">

        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #e6f5ff;
                padding: 30px;
            }

            .container {
                width: 500px;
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

            .detail {
                margin: 18px 0;
                padding-bottom: 10px;
                border-bottom: 1px solid #eee;
            }

            .detail strong {
                color: #555;
            }

            .button {
                display: block;
                text-align: center;
                background: #345995;
                color: white;
                padding: 12px;
                text-decoration: none;
                border-radius: 5px;
                margin-top: 20px;
            }
        </style>
    </head>

    <body>

        <div class="container">

            <h2>Profile Submitted Successfully!</h2>

            <div class="detail">
                <strong>Student ID:</strong>
                ${profile.studentID}
            </div>

            <div class="detail">
                <strong>Name:</strong>
                ${profile.name}
            </div>

            <div class="detail">
                <strong>Programme:</strong>
                ${profile.programme}
            </div>

            <div class="detail">
                <strong>Email:</strong>
                ${profile.email}
            </div>

            <div class="detail">
                <strong>Hobbies:</strong>
                ${profile.hobbies}
            </div>

            <div class="detail">
                <strong>Introduction:</strong>
                ${profile.introduction}
            </div>

            <a href="index.html" class="button">
                Back to Profile Form
            </a>

        </div>

    </body>
</html>

