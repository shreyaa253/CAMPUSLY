<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if ("ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        return;
    }

    String status = request.getParameter("status");
    String message = "";

    if ("invalid".equals(status)) {
        message = "Invalid administrator credentials. Please try again.";
    } else if ("error".equals(status)) {
        message = "Something went wrong. Please try again.";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Portal | CAMPUSLY</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px;
            background: #f3f1fa;
            font-family: 'DM Sans', sans-serif;
            color: #292641;
        }

        .container {
            width: 100%;
            max-width: 950px;
            min-height: 550px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            background: white;
            border-radius: 23px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(54,42,105,0.12);
        }

        .visual {
            background: linear-gradient(145deg, #302751, #6554a2);
            color: white;
            padding: 45px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .brand {
            font-size: 26px;
            font-weight: 800;
            letter-spacing: 1px;
        }

        .brand span {
            color: #c9bfff;
        }

        .visual-content {
            margin: 45px 0;
        }

        .visual-content .tag {
            color: #d5ceff;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 2px;
            margin-bottom: 18px;
        }

        .visual h1 {
            font-size: 34px;
            line-height: 1.3;
            margin-bottom: 16px;
        }

        .visual p {
            color: #e3defa;
            font-size: 13px;
            line-height: 1.9;
        }

        .visual-footer {
            font-size: 11px;
            color: #d5ceff;
        }

        .form-section {
            padding: 55px 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .admin-icon {
            width: 48px;
            height: 48px;
            display: grid;
            place-items: center;
            background: #f0edff;
            color: #6252a5;
            border-radius: 13px;
            font-size: 22px;
            margin-bottom: 23px;
        }

        h2 {
            font-size: 27px;
            margin-bottom: 8px;
        }

        .subtitle {
            font-size: 13px;
            color: #89849c;
            margin-bottom: 30px;
            line-height: 1.7;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            margin-bottom: 9px;
        }

        input {
            width: 100%;
            padding: 14px;
            border: 1px solid #e5e1f0;
            border-radius: 10px;
            outline: none;
            font-family: inherit;
            font-size: 13px;
        }

        input:focus {
            border-color: #7968c5;
            box-shadow: 0 0 0 3px rgba(121,104,197,0.12);
        }

        button {
            width: 100%;
            padding: 14px;
            background: #51428d;
            border: none;
            border-radius: 10px;
            color: white;
            font-family: inherit;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            transition: 0.2s;
        }

        button:hover {
            background: #392d6d;
            transform: translateY(-2px);
        }

        .message {
            background: #fff0f0;
            color: #b83232;
            border: 1px solid #ffd5d5;
            padding: 12px;
            border-radius: 9px;
            font-size: 12px;
            margin-bottom: 20px;
        }

        .back-link {
            text-align: center;
            margin-top: 25px;
            font-size: 12px;
        }

        .back-link a {
            color: #6252a5;
            font-weight: 700;
            text-decoration: none;
        }

        @media(max-width: 700px) {
            .container {
                grid-template-columns: 1fr;
            }

            .visual {
                padding: 30px;
            }

            .visual h1 {
                font-size: 27px;
            }

            .visual-content {
                margin: 30px 0;
            }

            .visual-footer {
                display: none;
            }

            .form-section {
                padding: 35px 25px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <section class="visual">

        <div class="brand">CAMPUS<span>LY</span></div>

        <div class="visual-content">
            <div class="tag">ADMINISTRATION PORTAL</div>

            <h1>Manage learning. Make an impact.</h1>

            <p>
                Access your administration workspace to manage courses,
                monitor registrations and keep the learning platform organized.
            </p>
        </div>

        <div class="visual-footer">
            CAMPUSLY · ADMINISTRATOR ACCESS
        </div>

    </section>

    <section class="form-section">

        <div class="admin-icon">A</div>

        <h2>Admin Sign In</h2>

        <p class="subtitle">
            Sign in using your authorized administrator account.
        </p>

        <% if (!message.isEmpty()) { %>
            <div class="message"><%= message %></div>
        <% } %>

        <form action="<%= request.getContextPath() %>/admin/login"
              method="post">

            <div class="form-group">
                <label for="email">Administrator Email</label>

                <input type="email"
                       id="email"
                       name="email"
                       placeholder="Enter administrator email"
                       required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>

                <input type="password"
                       id="password"
                       name="password"
                       placeholder="Enter administrator password"
                       required>
            </div>

            <button type="submit">Access Admin Dashboard →</button>

        </form>

        <div class="back-link">
            <a href="<%= request.getContextPath() %>/courses">
                ← Back to CAMPUSLY
            </a>
        </div>

    </section>

</div>

</body>
</html>
