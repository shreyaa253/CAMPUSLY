<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String context = request.getContextPath();
    String studentName = (String) session.getAttribute("studentName");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Student Dashboard | CAMPUSLY</title>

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
            background: #f7f6fc;
            color: #292641;
        }

        .sidebar {
            width: 245px;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: #403477;
            padding: 32px 22px;
            color: white;
            display: flex;
            flex-direction: column;
        }

        .brand {
            font-size: 25px;
            font-weight: 800;
            letter-spacing: 1px;
            padding: 0 12px;
            margin-bottom: 55px;
        }

        .brand span {
            color: #c9bfff;
        }

        .menu-label {
            color: #b9b0df;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 2px;
            padding: 0 12px;
            margin-bottom: 16px;
        }

        .menu a {
            display: block;
            text-decoration: none;
            color: #ded9f4;
            font-size: 13px;
            padding: 13px 14px;
            border-radius: 9px;
            margin-bottom: 7px;
            transition: 0.2s;
        }

        .menu a:hover,
        .menu a.active {
            background: rgba(255,255,255,0.14);
            color: white;
        }

        .sidebar-bottom {
            margin-top: auto;
            border-top: 1px solid rgba(255,255,255,0.15);
            padding-top: 20px;
        }

        .sidebar-bottom a {
            color: #ded9f4;
            text-decoration: none;
            font-size: 13px;
            padding: 12px;
            display: block;
        }

        .main {
            margin-left: 245px;
            padding: 35px 45px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
        }

        .topbar p {
            font-size: 12px;
            color: #9691a8;
            margin-bottom: 5px;
        }

        .topbar h2 {
            font-size: 22px;
        }

        .profile {
            background: white;
            border: 1px solid #eeeaf7;
            border-radius: 12px;
            padding: 10px 16px;
            font-size: 12px;
            font-weight: 700;
            color: #6252a5;
        }

        .welcome-card {
            background: linear-gradient(115deg, #51428d, #8575ca);
            color: white;
            padding: 38px 40px;
            border-radius: 20px;
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
        }

        .welcome-card::after {
            content: "";
            position: absolute;
            width: 200px;
            height: 200px;
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 50%;
            right: 9%;
            top: -65px;
            box-shadow: 0 0 0 30px rgba(255,255,255,0.04),
                        0 0 0 60px rgba(255,255,255,0.03);
        }

        .welcome-card .tag {
            font-size: 11px;
            letter-spacing: 2px;
            color: #e2dcff;
            font-weight: 700;
            margin-bottom: 13px;
        }

        .welcome-card h1 {
            font-size: 30px;
            margin-bottom: 10px;
        }

        .welcome-card p {
            font-size: 13px;
            color: #e6e1ff;
            line-height: 1.7;
            max-width: 550px;
        }

        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
            margin-bottom: 35px;
        }

        .stat-card {
            background: white;
            border: 1px solid #eeeaf7;
            border-radius: 15px;
            padding: 23px;
        }

        .stat-card .label {
            color: #9290a4;
            font-size: 12px;
            margin-bottom: 12px;
        }

        .stat-card h2 {
            font-size: 28px;
            color: #493b87;
        }

        .section-title {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 18px;
        }

        .section-title h2 {
            font-size: 20px;
        }

        .section-title a {
            color: #6252a5;
            text-decoration: none;
            font-size: 12px;
            font-weight: 700;
        }

        .table-container {
            background: white;
            border: 1px solid #eeeaf7;
            border-radius: 15px;
            overflow-x: auto;
            margin-bottom: 35px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        th {
            background: #f7f5fc;
            color: #858197;
            font-size: 11px;
            font-weight: 700;
            padding: 16px 20px;
        }

        td {
            padding: 17px 20px;
            border-top: 1px solid #f0edf6;
            font-size: 12px;
            color: #55516b;
        }

        .status {
            background: #e9f7ef;
            color: #32946d;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 700;
        }

        .empty {
            text-align: center;
            padding: 35px 15px;
            color: #858197;
            font-size: 13px;
        }

        .course-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 17px;
        }

        .course-card {
            background: white;
            border: 1px solid #eeeaf7;
            border-radius: 14px;
            padding: 21px;
            transition: 0.2s;
        }

        .course-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(55,43,105,0.08);
        }

        .course-category {
            display: inline-block;
            background: #f0edff;
            color: #6252a5;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 700;
            margin-bottom: 14px;
        }

        .course-card h3 {
            font-size: 15px;
            margin-bottom: 9px;
        }

        .course-card p {
            font-size: 11px;
            color: #858197;
            margin-bottom: 15px;
        }

        .course-card a {
            color: #6252a5;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
        }

        .footer {
            text-align: center;
            color: #aaa5b9;
            font-size: 11px;
            padding: 35px 0 10px;
        }

        @media(max-width: 1000px) {
            .sidebar {
                width: 190px;
            }

            .main {
                margin-left: 190px;
                padding: 25px;
            }

            .course-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 700px) {
            .sidebar {
                position: static;
                width: 100%;
                height: auto;
                padding: 20px;
            }

            .brand {
                margin-bottom: 20px;
            }

            .menu-label,
            .sidebar-bottom {
                display: none;
            }

            .menu {
                display: flex;
                flex-wrap: wrap;
                gap: 5px;
            }

            .menu a {
                margin: 0;
                padding: 9px;
            }

            .main {
                margin-left: 0;
                padding: 22px 16px;
            }

            .stats {
                grid-template-columns: 1fr;
            }

            .course-grid {
                grid-template-columns: 1fr;
            }

            .welcome-card {
                padding: 28px 24px;
            }

            .welcome-card h1 {
                font-size: 24px;
            }
        }
    </style>
</head>

<body>

<aside class="sidebar">

    <div class="brand">CAMPUS<span>LY</span></div>

    <div class="menu-label">STUDENT MENU</div>

    <nav class="menu">
        <a href="<%= context %>/student/dashboard" class="active">
            Dashboard
        </a>

        <a href="<%= context %>/courses">
            Explore Courses
        </a>
    </nav>

    <div class="sidebar-bottom">
        <a href="<%= context %>/logout">Sign Out →</a>
    </div>

</aside>

<main class="main">

    <header class="topbar">
        <div>
            <p>STUDENT PORTAL / OVERVIEW</p>
            <h2>My Dashboard</h2>
        </div>

        <div class="profile">
            <c:out value="${sessionScope.studentName}"/>
        </div>
    </header>

    <section class="welcome-card">
        <div class="tag">YOUR LEARNING SPACE</div>

        <h1>
            Welcome back,
            <c:out value="${sessionScope.studentName}"/>!
        </h1>

        <p>
            Every course is an opportunity to grow.
            Explore your learning journey and take your next step with CAMPUSLY.
        </p>
    </section>

    <section class="stats">

        <div class="stat-card">
            <div class="label">MY ENROLLMENTS</div>
            <h2><c:out value="${registrations.size()}"/></h2>
        </div>

        <div class="stat-card">
            <div class="label">AVAILABLE COURSES</div>
            <h2><c:out value="${availableCourses.size()}"/></h2>
        </div>

        <div class="stat-card">
            <div class="label">STUDENT STATUS</div>
            <h2 style="font-size:20px;">Active</h2>
        </div>

    </section>

    <section>

        <div class="section-title">
            <h2>My Registrations</h2>
            <a href="<%= context %>/courses">Explore More Courses →</a>
        </div>

        <div class="table-container">

            <table>
                <thead>
                    <tr>
                        <th>REGISTRATION ID</th>
                        <th>COURSE ID</th>
                        <th>REGISTRATION DATE</th>
                        <th>STATUS</th>
                    </tr>
                </thead>

                <tbody>

                    <c:choose>
                        <c:when test="${not empty registrations}">

                            <c:forEach var="registration" items="${registrations}">
                                <tr>
                                    <td>
                                        #<c:out value="${registration.id}"/>
                                    </td>

                                    <td>
                                        Course #<c:out value="${registration.courseId}"/>
                                    </td>

                                    <td>
                                        <c:out value="${registration.registrationDate}"/>
                                    </td>

                                    <td>
                                        <span class="status">Registered</span>
                                    </td>
                                </tr>
                            </c:forEach>

                        </c:when>

                        <c:otherwise>
                            <tr>
                                <td colspan="4" class="empty">
                                    You haven't enrolled in any courses yet.
                                    Explore the catalogue to get started!
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>

                </tbody>
            </table>

        </div>

    </section>

    <section>

        <div class="section-title">
            <h2>Discover Available Courses</h2>
            <a href="<%= context %>/courses">View All →</a>
        </div>

        <div class="course-grid">

            <c:choose>
                <c:when test="${not empty availableCourses}">

                    <c:forEach var="course" items="${availableCourses}"
                               begin="0" end="2">

                        <div class="course-card">

                            <span class="course-category">
                                <c:out value="${course.category}"/>
                            </span>

                            <h3><c:out value="${course.name}"/></h3>

                            <p>
                                Instructor:
                                <c:out value="${course.instructor}"/>
                            </p>

                            <p>
                                Duration:
                                <c:out value="${course.duration}"/>
                            </p>

                            <a href="<%= context %>/courses">
                                View Course Details →
                            </a>

                        </div>

                    </c:forEach>

                </c:when>

                <c:otherwise>
                    <div class="empty">
                        No available courses at the moment.
                    </div>
                </c:otherwise>
            </c:choose>

        </div>

    </section>

    <footer class="footer">
        © 2026 CAMPUSLY · Your Campus. Your Courses. Your Future.
    </footer>

</main>

</body>
</html>
