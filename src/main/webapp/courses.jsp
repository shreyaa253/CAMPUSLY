<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%
    String context = request.getContextPath();
    boolean loggedIn = session.getAttribute("studentId") != null;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Explore Courses | CAMPUSLY</title>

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

        .navbar {
            height: 76px;
            background: white;
            padding: 0 7%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 15px rgba(35, 25, 80, 0.05);
        }

        .brand {
            font-size: 25px;
            font-weight: 800;
            color: #493b87;
            letter-spacing: 1px;
        }

        .brand span {
            color: #a69adf;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 25px;
        }

        .nav-links a {
            text-decoration: none;
            color: #625e78;
            font-size: 13px;
            font-weight: 700;
        }

        .nav-links a:hover {
            color: #6553aa;
        }

        .nav-btn {
            background: #6252a5;
            color: white !important;
            padding: 11px 18px;
            border-radius: 9px;
        }

        .hero {
            margin: 35px auto;
            width: 86%;
            padding: 48px 55px;
            border-radius: 22px;
            background: linear-gradient(115deg, #403477, #7869bb);
            color: white;
            position: relative;
            overflow: hidden;
        }

        .hero::after {
            content: "";
            position: absolute;
            width: 250px;
            height: 250px;
            border: 1px solid rgba(255,255,255,0.17);
            border-radius: 50%;
            right: 7%;
            top: -70px;
            box-shadow: 0 0 0 35px rgba(255,255,255,0.04),
                        0 0 0 70px rgba(255,255,255,0.03);
        }

        .hero-label {
            color: #ded8ff;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 2px;
            margin-bottom: 15px;
        }

        .hero h1 {
            font-size: 37px;
            margin-bottom: 12px;
            max-width: 600px;
        }

        .hero p {
            color: #e8e4ff;
            font-size: 14px;
            line-height: 1.8;
            max-width: 550px;
        }

        .main-content {
            width: 86%;
            margin: 45px auto 70px;
        }

        .section-heading {
            display: flex;
            justify-content: space-between;
            align-items: end;
            margin-bottom: 25px;
            gap: 15px;
        }

        .section-heading h2 {
            font-size: 25px;
        }

        .section-heading p {
            color: #8b879e;
            font-size: 13px;
            margin-top: 6px;
        }

        .course-count {
            color: #6553aa;
            font-size: 13px;
            font-weight: 700;
        }

        .filters {
            background: white;
            border: 1px solid #eeeaf7;
            border-radius: 15px;
            padding: 20px;
            display: grid;
            grid-template-columns: 2fr 1fr 1fr auto;
            gap: 12px;
            margin-bottom: 30px;
        }

        .filters input,
        .filters select {
            width: 100%;
            padding: 12px 13px;
            border: 1px solid #e8e4f1;
            border-radius: 9px;
            outline: none;
            background: white;
            font-family: inherit;
            font-size: 13px;
            color: #4b4762;
        }

        .filters input:focus,
        .filters select:focus {
            border-color: #8b7bd0;
        }

        .filter-btn {
            padding: 12px 22px;
            background: #6252a5;
            color: white;
            border: none;
            border-radius: 9px;
            font-weight: 700;
            font-family: inherit;
            cursor: pointer;
        }

        .filter-btn:hover {
            background: #493b87;
        }

        .course-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 22px;
        }

        .course-card {
            background: white;
            border: 1px solid #eeeaf7;
            border-radius: 17px;
            padding: 23px;
            transition: 0.25s;
            display: flex;
            flex-direction: column;
        }

        .course-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(55, 43, 105, 0.09);
        }

        .course-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .category {
            background: #f0edff;
            color: #6252a5;
            padding: 7px 11px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }

        .seat-indicator {
            font-size: 11px;
            color: #32946d;
            font-weight: 700;
        }

        .seat-full {
            color: #c45c5c;
        }

        .course-card h3 {
            font-size: 18px;
            line-height: 1.4;
            margin-bottom: 10px;
        }

        .instructor {
            color: #858197;
            font-size: 13px;
            margin-bottom: 20px;
        }

        .course-info {
            display: flex;
            justify-content: space-between;
            padding: 15px 0;
            border-top: 1px solid #f0edf6;
            border-bottom: 1px solid #f0edf6;
            margin-top: auto;
            margin-bottom: 17px;
        }

        .info-item {
            font-size: 11px;
            color: #9691a8;
        }

        .info-item strong {
            display: block;
            color: #37334e;
            font-size: 13px;
            margin-top: 5px;
        }

        .enroll-btn {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 9px;
            background: #6252a5;
            color: white;
            font-family: inherit;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
        }

        .enroll-btn:hover {
            background: #493b87;
        }

        .enroll-btn:disabled {
            background: #d6d2e2;
            color: #777287;
            cursor: not-allowed;
        }

        .empty-state {
            grid-column: 1 / -1;
            background: white;
            padding: 55px 20px;
            text-align: center;
            border-radius: 16px;
            color: #858197;
        }

        .empty-state h3 {
            color: #37334e;
            margin-bottom: 9px;
        }

        .footer {
            text-align: center;
            padding: 25px;
            color: #9994aa;
            font-size: 12px;
        }

        @media(max-width: 950px) {
            .course-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .filters {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media(max-width: 650px) {
            .navbar {
                padding: 0 5%;
            }

            .nav-links {
                gap: 12px;
            }

            .nav-links a {
                font-size: 11px;
            }

            .hero {
                width: 92%;
                padding: 35px 25px;
            }

            .hero h1 {
                font-size: 27px;
            }

            .main-content {
                width: 92%;
            }

            .course-grid {
                grid-template-columns: 1fr;
            }

            .filters {
                grid-template-columns: 1fr;
            }

            .section-heading {
                align-items: start;
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<nav class="navbar">
    <div class="brand">CAMPUS<span>LY</span></div>

    <div class="nav-links">
        <a href="<%= context %>/courses">Explore</a>

        <% if (loggedIn) { %>
            <a href="<%= context %>/student/dashboard">Dashboard</a>
            <a href="<%= context %>/logout">Logout</a>
        <% } else { %>
            <a href="<%= context %>/login.jsp">Sign In</a>
            <a href="<%= context %>/register.jsp" class="nav-btn">Join Now</a>
        <% } %>
    </div>
</nav>

<section class="hero">
    <div class="hero-label">LEARN • EXPLORE • GROW</div>
    <h1>Find the course that moves you forward.</h1>
    <p>
        Explore carefully selected learning opportunities,
        discover new interests and build skills for your future.
    </p>
</section>

<main class="main-content">

    <div class="section-heading">
        <div>
            <h2>Explore Courses</h2>
            <p>Your next opportunity is just one course away.</p>
        </div>

        <div class="course-count">
            <c:out value="${courses.size()}"/> courses available
        </div>
    </div>

    <form class="filters" action="<%= context %>/courses" method="get">

        <input type="text"
               name="search"
               placeholder="Search course or instructor..."
               value="<c:out value='${param.search}'/>">

        <select name="category">
            <option value="">All Categories</option>

            <c:forEach var="category" items="${categories}">
                <option value="<c:out value='${category}'/>"
                    <c:if test="${param.category eq category}">
                        selected
                    </c:if>>
                    <c:out value="${category}"/>
                </option>
            </c:forEach>
        </select>

        <select name="sort">
            <option value="">Sort By</option>
            <option value="name" ${param.sort eq 'name' ? 'selected' : ''}>
                Course Name
            </option>
            <option value="seats" ${param.sort eq 'seats' ? 'selected' : ''}>
                Available Seats
            </option>
        </select>

        <button type="submit" class="filter-btn">Apply</button>

    </form>

    <div class="course-grid">

        <c:choose>
            <c:when test="${not empty courses}">

                <c:forEach var="course" items="${courses}">

                    <div class="course-card">

                        <div class="course-top">
                            <span class="category">
                                <c:out value="${course.category}"/>
                            </span>

                            <c:choose>
                                <c:when test="${course.availableSeats gt 0}">
                                    <span class="seat-indicator">
                                        ● Seats Available
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="seat-indicator seat-full">
                                        ● Full
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <h3><c:out value="${course.name}"/></h3>

                        <p class="instructor">
                            Instructor: <c:out value="${course.instructor}"/>
                        </p>

                        <div class="course-info">
                            <div class="info-item">
                                Duration
                                <strong><c:out value="${course.duration}"/></strong>
                            </div>

                            <div class="info-item">
                                Available Seats
                                <strong>
                                    <c:out value="${course.availableSeats}"/>
                                </strong>
                            </div>
                        </div>

                        <c:choose>
                            <c:when test="${course.availableSeats gt 0}">
                                <% if (loggedIn) { %>
                                    <form action="<%= context %>/enroll" method="post">
                                        <input type="hidden" name="courseId"
                                               value="<c:out value='${course.id}'/>">
                                        <button type="submit" class="enroll-btn">
                                            Enroll in Course →
                                        </button>
                                    </form>
                                <% } else { %>
                                    <a class="enroll-btn"
                                       href="<%= context %>/login.jsp">
                                        Sign in to Enroll →
                                    </a>
                                <% } %>
                            </c:when>

                            <c:otherwise>
                                <button class="enroll-btn" disabled>
                                    Course Full
                                </button>
                            </c:otherwise>
                        </c:choose>

                    </div>

                </c:forEach>

            </c:when>

            <c:otherwise>
                <div class="empty-state">
                    <h3>No courses found</h3>
                    <p>Try another keyword or select a different category.</p>
                </div>
            </c:otherwise>
        </c:choose>

    </div>

</main>

<footer class="footer">
    © 2026 CAMPUSLY · Your Campus. Your Courses. Your Future.
</footer>

</body>
</html>
