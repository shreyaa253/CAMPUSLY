<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%
    if (!"ADMIN".equals(session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/admin-login.jsp");
        return;
    }

    String context = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | CAMPUSLY</title>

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
            position: fixed;
            top: 0;
            left: 0;
            width: 235px;
            height: 100vh;
            background: #302751;
            color: white;
            padding: 30px 20px;
            display: flex;
            flex-direction: column;
        }

        .brand {
            font-size: 24px;
            font-weight: 800;
            letter-spacing: 1px;
            padding: 0 12px;
            margin-bottom: 50px;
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
            margin-bottom: 15px;
        }

        .menu a {
            display: block;
            color: #ded9f4;
            text-decoration: none;
            padding: 13px 14px;
            border-radius: 9px;
            margin-bottom: 7px;
            font-size: 13px;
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
            padding-top: 15px;
        }

        .sidebar-bottom a {
            color: #ded9f4;
            text-decoration: none;
            padding: 12px;
            display: block;
            font-size: 13px;
        }

        .main {
            margin-left: 235px;
            padding: 35px 42px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
        }

        .topbar p {
            font-size: 11px;
            color: #9691a8;
            margin-bottom: 6px;
        }

        .topbar h1 {
            font-size: 24px;
        }

        .admin-badge {
            background: #eeeaff;
            color: #6252a5;
            padding: 11px 16px;
            border-radius: 10px;
            font-size: 12px;
            font-weight: 700;
        }

        .hero {
            background: linear-gradient(115deg, #403477, #7869bb);
            color: white;
            border-radius: 19px;
            padding: 35px;
            margin-bottom: 28px;
        }

        .hero .tag {
            color: #ddd7ff;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 2px;
            margin-bottom: 12px;
        }

        .hero h2 {
            font-size: 28px;
            margin-bottom: 10px;
        }

        .hero p {
            font-size: 13px;
            color: #e3defa;
            line-height: 1.7;
        }

        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 17px;
            margin-bottom: 35px;
        }

        .stat-card {
            background: white;
            border: 1px solid #eeeaf7;
            border-radius: 14px;
            padding: 23px;
        }

        .stat-card p {
            color: #9290a4;
            font-size: 12px;
            margin-bottom: 13px;
        }

        .stat-card h2 {
            color: #493b87;
            font-size: 29px;
        }

        .section-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 18px;
        }

        .section-heading h2 {
            font-size: 19px;
        }

        .section-heading a {
            text-decoration: none;
            color: #6252a5;
            font-size: 12px;
            font-weight: 700;
        }

        .table-container {
            background: white;
            border: 1px solid #eeeaf7;
            border-radius: 14px;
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
            padding: 16px;
        }

        td {
            padding: 16px;
            font-size: 12px;
            color: #55516b;
            border-top: 1px solid #f0edf6;
        }

        .seat-badge {
            color: #32946d;
            background: #e9f7ef;
            padding: 6px 9px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 700;
        }

        .empty {
            text-align: center;
            padding: 28px;
            color: #858197;
        }

        .footer {
            text-align: center;
            color: #aaa5b9;
            font-size: 11px;
            padding: 25px 0;
        }

        @media(max-width: 900px) {
            .sidebar {
                width: 190px;
            }

            .main {
                margin-left: 190px;
                padding: 25px;
            }

            .stats {
                grid-template-columns: 1fr;
            }
        }

        @media(max-width: 650px) {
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
            }

            .menu a {
                padding: 9px;
                margin: 0;
            }

            .main {
                margin-left: 0;
                padding: 22px 15px;
            }

            .hero {
                padding: 26px;
            }

            .hero h2 {
                font-size: 23px;
            }
        }
    </style>
</head>

<body>

<aside class="sidebar">

    <div class="brand">CAMPUS<span>LY</span></div>

    <div class="menu-label">ADMINISTRATION</div>

    <nav class="menu">
        <a href="<%= context %>/admin/dashboard" class="active">
            Dashboard
        </a>

        <a href="<%= context %>/admin/courses">
            Manage Courses
        </a>

        <a href="<%= context %>/admin/courses#registrations">
            Registrations
        </a>
    </nav>

    <div class="sidebar-bottom">
        <a href="<%= context %>/admin/logout">Sign Out →</a>
    </div>

</aside>

<main class="main">

    <header class="topbar">
        <div>
            <p>ADMINISTRATION / OVERVIEW</p>
            <h1>Admin Dashboard</h1>
        </div>

        <div class="admin-badge">ADMINISTRATOR</div>
    </header>

    <section class="hero">
        <div class="tag">CAMPUSLY MANAGEMENT CENTER</div>
        <h2>Welcome to your control center.</h2>
        <p>
            Manage learning opportunities, monitor course availability
            and keep track of student registrations from one place.
        </p>
    </section>

    <section class="stats">

        <div class="stat-card">
            <p>TOTAL COURSES</p>
            <h2><c:out value="${totalCourses}"/></h2>
        </div>

        <div class="stat-card">
            <p>TOTAL REGISTRATIONS</p>
            <h2><c:out value="${totalRegistrations}"/></h2>
        </div>

        <div class="stat-card">
            <p>COURSES WITH AVAILABLE SEATS</p>
            <h2><c:out value="${availableCourses}"/></h2>
        </div>

    </section>

    <section>

        <div class="section-heading">
            <h2>Course Overview</h2>
            <a href="<%= context %>/admin/courses">Manage All Courses →</a>
        </div>

        <div class="table-container">

            <table>
                <thead>
                    <tr>
                        <th>COURSE</th>
                        <th>INSTRUCTOR</th>
                        <th>CATEGORY</th>
                        <th>TOTAL SEATS</th>
                        <th>AVAILABLE</th>
                    </tr>
                </thead>

                <tbody>

                    <c:choose>
                        <c:when test="${not empty courses}">

                            <c:forEach var="course" items="${courses}"
                                       begin="0" end="4">

                                <tr>
                                    <td><c:out value="${course.name}"/></td>
                                    <td><c:out value="${course.instructor}"/></td>
                                    <td><c:out value="${course.category}"/></td>
                                    <td><c:out value="${course.totalSeats}"/></td>
                                    <td>
                                        <span class="seat-badge">
                                            <c:out value="${course.availableSeats}"/> seats
                                        </span>
                                    </td>
                                </tr>

                            </c:forEach>

                        </c:when>

                        <c:otherwise>
                            <tr>
                                <td colspan="5" class="empty">
                                    No courses have been added yet.
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>

                </tbody>
            </table>

        </div>

    </section>

    <section>

        <div class="section-heading" id="registrations">
            <h2>Recent Registrations</h2>
        </div>

        <div class="table-container">

            <table>
                <thead>
                    <tr>
                        <th>REGISTRATION ID</th>
                        <th>STUDENT ID</th>
                        <th>COURSE ID</th>
                        <th>REGISTRATION DATE</th>
                    </tr>
                </thead>

                <tbody>

                    <c:choose>
                        <c:when test="${not empty registrations}">

                            <c:forEach var="registration" items="${registrations}">

                                <tr>
                                    <td>#<c:out value="${registration.id}"/></td>
                                    <td><c:out value="${registration.studentId}"/></td>
                                    <td><c:out value="${registration.courseId}"/></td>
                                    <td><c:out value="${registration.registrationDate}"/></td>
                                </tr>

                            </c:forEach>

                        </c:when>

                        <c:otherwise>
                            <tr>
                                <td colspan="4" class="empty">
                                    No registrations have been recorded yet.
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>

                </tbody>
            </table>

        </div>

    </section>

    <footer class="footer">
        © 2026 CAMPUSLY · Administrator Workspace
    </footer>

</main>

</body>
</html>
