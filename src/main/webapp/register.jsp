<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("studentId") != null) {
        response.sendRedirect("student/dashboard");
        return;
    }

    String status = request.getParameter("status");
    String message = "";

    if ("exists".equals(status)) {
        message = "An account with this email already exists.";
    } else if ("invalid".equals(status)) {
        message = "Please enter valid details. Password must be at least 8 characters.";
    } else if ("failed".equals(status)) {
        message = "Registration failed. Please try again.";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | CAMPUSLY</title>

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
            font-family: 'DM Sans', sans-serif;
            min-height: 100vh;
            background: #f4f2ff;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 16px;
            color: #24213b;
        }

        .container {
            width: 100%;
            max-width: 1000px;
            min-height: 620px;
            display: grid;
            grid-template-columns: 0.9fr 1.1fr;
            background: #ffffff;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(54, 42, 105, 0.12);
        }

        .intro {
            background: linear-gradient(145deg, #403477, #7162b5);
            color: white;
            padding: 55px 42px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .brand {
            font-size: 27px;
            font-weight: 800;
            letter-spacing: 1px;
        }

        .brand span {
            color: #d8d0ff;
        }

        .intro-content {
            margin: 50px 0;
        }

        .intro h1 {
            font-size: 35px;
            line-height: 1.25;
            margin-bottom: 18px;
        }

        .intro p {
            color: #e3defa;
            line-height: 1.8;
            font-size: 14px;
        }

        .intro-footer {
            color: #d8d0ff;
            font-size: 12px;
        }

        .form-section {
            padding: 55px 60px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-section h2 {
            font-size: 28px;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #858197;
            font-size: 14px;
            margin-bottom: 28px;
        }

        .form-group {
            margin-bottom: 17px;
        }

        label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 13px 15px;
            border: 1px solid #e5e1f0;
            border-radius: 10px;
            outline: none;
            font-family: inherit;
            font-size: 14px;
            transition: 0.2s;
        }

        input:focus {
            border-color: #7968c5;
            box-shadow: 0 0 0 3px rgba(121, 104, 197, 0.12);
        }

        .submit-btn {
            width: 100%;
            padding: 14px;
            margin-top: 8px;
            border: none;
            border-radius: 10px;
            background: #6252a5;
            color: white;
            font-family: inherit;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.2s;
        }

        .submit-btn:hover {
            background: #493b87;
            transform: translateY(-1px);
        }

        .login-link {
            text-align: center;
            margin-top: 22px;
            color: #777287;
            font-size: 13px;
        }

        .login-link a {
            color: #6252a5;
            font-weight: 700;
            text-decoration: none;
        }

        .error-message {
            background: #fff0f0;
            color: #b83232;
            border: 1px solid #ffd5d5;
            border-radius: 9px;
            padding: 11px;
            font-size: 13px;
            margin-bottom: 18px;
        }

        @media (max-width: 760px) {
            .container {
                grid-template-columns: 1fr;
            }

            .intro {
                padding: 30px;
            }

            .intro-content {
                margin: 30px 0 10px;
            }

            .intro h1 {
                font-size: 27px;
            }

            .intro-footer {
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

    <section class="intro">
        <div class="brand">CAMPUS<span>LY</span></div>

        <div class="intro-content">
            <h1>Your next learning journey starts here.</h1>
            <p>
                Discover new skills, explore exciting courses and
                connect your ambitions with opportunities.
            </p>
        </div>

        <div class="intro-footer">
            YOUR CAMPUS. YOUR COURSES. YOUR FUTURE.
        </div>
    </section>

    <section class="form-section">

        <h2>Create your account</h2>
        <p class="subtitle">Join CAMPUSLY and explore your learning possibilities.</p>

        <% if (!message.isEmpty()) { %>
            <div class="error-message"><%= message %></div>
        <% } %>

        <form action="register" method="post" id="registerForm">

            <div class="form-group">
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name"
                       placeholder="Enter your full name" required>
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email"
                       placeholder="name@example.com" required>
            </div>

            <div class="form-group">
                <label for="mobile">Mobile Number</label>
                <input type="tel" id="mobile" name="mobile"
                       placeholder="Enter your mobile number"
                       pattern="[0-9]{10,15}" required>
            </div>

            <div class="form-group">
                <label for="password">Create Password</label>
                <input type="password" id="password" name="password"
                       placeholder="Minimum 8 characters"
                       minlength="8" required>
            </div>

            <button type="submit" class="submit-btn">
                Create Account →
            </button>

        </form>

        <div class="login-link">
            Already have an account?
            <a href="login.jsp">Sign in</a>
        </div>

    </section>

</div>

</body>
</html>
