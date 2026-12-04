<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("studentId") != null) {
        response.sendRedirect("student/dashboard");
        return;
    }

    String status = request.getParameter("status");
    String message = "";

    if ("invalid".equals(status)) {
        message = "Incorrect email or password. Please try again.";
    } else if ("logout".equals(status)) {
        message = "You have successfully logged out.";
    } else if ("registered".equals(status)) {
        message = "Account created successfully! Please sign in.";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In | CAMPUSLY</title>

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
            padding: 25px;
            color: #24213b;
        }

        .container {
            width: 100%;
            max-width: 1000px;
            min-height: 570px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            background: white;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(54, 42, 105, 0.12);
        }

        .welcome {
            background: linear-gradient(145deg, #403477, #7162b5);
            color: white;
            padding: 55px 45px;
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

        .welcome-content {
            margin: 45px 0;
        }

        .welcome h1 {
            font-size: 36px;
            line-height: 1.25;
            margin-bottom: 18px;
        }

        .welcome p {
            color: #e3defa;
            font-size: 14px;
            line-height: 1.8;
        }

        .welcome-footer {
            color: #d8d0ff;
            font-size: 12px;
        }

        .login-section {
            padding: 55px 60px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .login-section h2 {
            font-size: 29px;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #858197;
            font-size: 14px;
            margin-bottom: 32px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            margin-bottom: 9px;
        }

        input {
            width: 100%;
            padding: 14px 15px;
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

        .register-link {
            text-align: center;
            margin-top: 25px;
            color: #777287;
            font-size: 13px;
        }

        .register-link a {
            color: #6252a5;
            text-decoration: none;
            font-weight: 700;
        }

        .message {
            padding: 12px;
            border-radius: 9px;
            font-size: 13px;
            margin-bottom: 20px;
            background: #f0edff;
            color: #51428d;
            border: 1px solid #ded7ff;
        }

        .error-message {
            background: #fff0f0;
            color: #b83232;
            border-color: #ffd5d5;
        }

        @media (max-width: 760px) {
            .container {
                grid-template-columns: 1fr;
            }

            .welcome {
                padding: 30px;
            }

            .welcome-content {
                margin: 30px 0 10px;
            }

            .welcome h1 {
                font-size: 27px;
            }

            .welcome-footer {
                display: none;
            }

            .login-section {
                padding: 35px 25px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <section class="welcome">
        <div class="brand">CAMPUS<span>LY</span></div>

        <div class="welcome-content">
            <h1>Welcome back to your learning space.</h1>
            <p>
                Pick up where you left off, explore new opportunities
                and keep moving towards your goals.
            </p>
        </div>

        <div class="welcome-footer">
            YOUR CAMPUS. YOUR COURSES. YOUR FUTURE.
        </div>
    </section>

    <section class="login-section">

        <h2>Welcome back!</h2>
        <p class="subtitle">Sign in to access your student dashboard.</p>

        <% if (!message.isEmpty()) { %>
            <div class="message <%= "invalid".equals(status) ? "error-message" : "" %>">
                <%= message %>
            </div>
        <% } %>

        <form action="login" method="post" id="loginForm">

            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email"
                       id="email"
                       name="email"
                       placeholder="Enter your registered email"
                       required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password"
                       id="password"
                       name="password"
                       placeholder="Enter your password"
                       required>
            </div>

            <button type="submit" class="submit-btn">
                Sign In →
            </button>

        </form>

        <div class="register-link">
            New to CAMPUSLY?
            <a href="register.jsp">Create an account</a>
        </div>

    </section>

</div>

</body>
</html>
