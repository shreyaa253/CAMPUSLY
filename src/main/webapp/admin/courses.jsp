<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%
    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Courses | CAMPUSLY</title>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'DM Sans', sans-serif;
            background: #f6f5fc;
            color: #292943;
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

        /* SIDEBAR */

        .sidebar {
            width: 245px;
            background: #252344;
            color: white;
            padding: 30px 20px;
            position: fixed;
            height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .brand {
            font-size: 25px;
            font-weight: 800;
            letter-spacing: 1px;
            margin-bottom: 8px;
        }

        .brand span {
            color: #b9a8ff;
        }

        .tagline {
            font-size: 11px;
            color: #aaa8c6;
            margin-bottom: 45px;
        }

        .nav-label {
            font-size: 10px;
            color: #918eaf;
            letter-spacing: 1.5px;
            margin: 15px 12px;
        }

        .nav-link {
            display: block;
            text-decoration: none;
            color: #d5d2e9;
            padding: 13px 15px;
            border-radius: 10px;
            margin-bottom: 8px;
            font-size: 13px;
            transition: 0.3s;
        }

        .nav-link:hover,
        .nav-link.active {
            background: #514b80;
            color: white;
        }

        .sidebar-bottom {
            margin-top: auto;
        }

        .logout {
            display: block;
            color: #ffb8c1;
            text-decoration: none;
            padding: 13px;
            font-size: 13px;
        }

        /* MAIN CONTENT */

        .main {
            margin-left: 245px;
            width: calc(100% - 245px);
            padding: 35px 45px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
            gap: 15px;
        }

        .topbar h1 {
            font-size: 27px;
            font-weight: 800;
        }

        .topbar p {
            color: #85839d;
            font-size: 13px;
            margin-top: 6px;
        }

        .admin-badge {
            background: #e9e4ff;
            color: #6552a5;
            padding: 10px 17px;
            border-radius: 30px;
            font-size: 12px;
            font-weight: 700;
        }

        /* STAT CARD */

        .stat-card {
            background: white;
            padding: 23px 26px;
            border-radius: 16px;
            border: 1px solid #eceaf5;
            box-shadow: 0 5px 20px rgba(45, 39, 90, 0.04);
            margin-bottom: 28px;
            max-width: 320px;
        }

        .stat-card p {
            color: #85839d;
            font-size: 12px;
            margin-bottom: 10px;
        }

        .stat-card h2 {
            font-size: 30px;
            color: #6654ad;
        }

        /* NOTIFICATIONS */

        .message {
            padding: 13px 17px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 13px;
            font-weight: 600;
        }

        .success {
            background: #e7f8ef;
            color: #23764b;
        }

        .error {
            background: #ffe9ec;
            color: #b43d50;
        }

        /* FORM */

        .section-card {
            background: white;
            padding: 28px;
            border-radius: 17px;
            border: 1px solid #eceaf5;
            box-shadow: 0 5px 20px rgba(45, 39, 90, 0.04);
            margin-bottom: 30px;
        }

        .section-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
        }

        .section-heading h2 {
            font-size: 18px;
            font-weight: 800;
        }

        .section-heading p {
            font-size: 12px;
            color: #9290a7;
            margin-top: 5px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 18px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-group.full {
            grid-column: 1 / -1;
        }

        label {
            font-size: 12px;
            font-weight: 700;
            color: #55536e;
        }

        input,
        select,
        textarea {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #e3e0ef;
            border-radius: 9px;
            font-family: inherit;
            font-size: 13px;
            color: #34324d;
            background: #fcfbff;
            outline: none;
            transition: 0.2s;
        }

        input:focus,
        select:focus,
        textarea:focus {
            border-color: #9582df;
            box-shadow: 0 0 0 3px rgba(149, 130, 223, 0.12);
        }

        textarea {
            resize: vertical;
            min-height: 85px;
        }

        .form-actions {
            display: flex;
            gap: 12px;
            margin-top: 22px;
        }

        .btn {
            border: none;
            padding: 12px 22px;
            border-radius: 9px;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.2s;
        }

        .btn-primary {
            background: #7562bd;
            color: white;
        }

        .btn-primary:hover {
            background: #5e4b9e;
            transform: translateY(-1px);
        }

        .btn-secondary {
            background: #eeecf7;
            color: #625b83;
        }

        .btn-secondary:hover {
            background: #e2def2;
        }

        /* COURSE TABLE */

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 750px;
        }

        th {
            text-align: left;
            padding: 15px 12px;
            background: #f8f7fc;
            color: #77748f;
            font-size: 10px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
        }

        td {
            padding: 17px 12px;
            border-bottom: 1px solid #f0eef6;
            font-size: 12px;
            color: #55536e;
        }

        tr:last-child td {
            border-bottom: none;
        }

        .course-name {
            color: #302e4b;
            font-weight: 700;
        }

        .category {
            display: inline-block;
            background: #eeeaff;
            color: #715eb7;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 700;
        }

        .seats {
            font-weight: 700;
            color: #4d8b6b;
        }

        .action-btn {
            border: none;
            padding: 8px 12px;
            border-radius: 7px;
            font-size: 11px;
            font-weight: 700;
            cursor: pointer;
            font-family: inherit;
            margin-right: 4px;
        }

        .edit {
            background: #eeeaff;
            color: #6954b2;
        }

        .delete {
            background: #ffebed;
            color: #c14d5c;
        }

        .action-btn:hover {
            opacity: 0.8;
        }

        .empty {
            text-align: center;
            padding: 35px;
            color: #9290a7;
        }

        .footer {
            text-align: center;
            color: #aaa7bd;
            font-size: 11px;
            padding: 25px 0 5px;
        }

        /* RESPONSIVE */

        @media(max-width: 900px) {
            .sidebar {
                width: 190px;
            }

            .main {
                margin-left: 190px;
                width: calc(100% - 190px);
                padding: 25px;
            }
        }

        @media(max-width: 650px) {
            .sidebar {
                width: 65px;
                padding: 20px 8px;
            }

            .brand {
                font-size: 16px;
                text-align: center;
            }

            .tagline,
            .nav-label,
            .nav-link span,
            .logout span {
                display: none;
            }

            .nav-link {
                text-align: center;
                padding: 13px 5px;
                font-size: 16px;
            }

            .main {
                margin-left: 65px;
                width: calc(100% - 65px);
                padding: 20px 12px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-group.full {
                grid-column: auto;
            }

            .topbar h1 {
                font-size: 21px;
            }

            .section-card {
                padding: 18px;
            }
        }
    </style>
</head>

<body>

<div class="layout">

    <!-- SIDEBAR -->

    <aside class="sidebar">

        <div class="brand">CAMPUS<span>LY</span></div>
        <div class="tagline">YOUR CAMPUS. YOUR FUTURE.</div>

        <div class="nav-label">MAIN MENU</div>

        <a class="nav-link" href="<%= ctx %>/admin/dashboard">
            ◫ <span>Dashboard</span>
        </a>

        <a class="nav-link active" href="<%= ctx %>/admin/courses">
            ▣ <span>Manage Courses</span>
        </a>

        <a class="nav-link" href="<%= ctx %>/courses">
            ◉ <span>View Courses</span>
        </a>

        <div class="sidebar-bottom">
            <a class="logout" href="<%= ctx %>/admin/logout">
                ↪ <span>Sign Out</span>
            </a>
        </div>

    </aside>

    <!-- MAIN CONTENT -->

    <main class="main">

        <div class="topbar">
            <div>
                <h1>Course Management</h1>
                <p>Create, update and manage your institution's courses.</p>
            </div>

            <div class="admin-badge">ADMIN PANEL</div>
        </div>

        <!-- STATUS MESSAGES -->

        <c:if test="${param.status == 'added'}">
            <div class="message success">
                Course added successfully!
            </div>
        </c:if>

        <c:if test="${param.status == 'updated'}">
            <div class="message success">
                Course updated successfully!
            </div>
        </c:if>

        <c:if test="${param.status == 'deleted'}">
            <div class="message success">
                Course deleted successfully!
            </div>
        </c:if>

        <c:if test="${param.status == 'error'}">
            <div class="message error">
                Something went wrong. Please try again.
            </div>
        </c:if>

        <c:if test="${param.status == 'registered'}">
            <div class="message error">
                This course has student registrations and cannot be deleted.
            </div>
        </c:if>

        <c:if test="${param.status == 'invalid'}">
            <div class="message error">
                Please check the course details and try again.
            </div>
        </c:if>

        <!-- COURSE STATISTICS -->

        <div class="stat-card">
            <p>TOTAL COURSES AVAILABLE IN SYSTEM</p>
            <h2><c:out value="${totalCourses}"/></h2>
        </div>

        <!-- ADD / UPDATE COURSE FORM -->

        <section class="section-card" id="courseFormSection">

            <div class="section-heading">
                <div>
                    <h2 id="formTitle">Add New Course</h2>
                    <p>Enter the course information below.</p>
                </div>
            </div>

            <form id="courseForm"
                  action="<%= ctx %>/admin/manage-course"
                  method="post">

                <input type="hidden"
                       name="action"
                       id="formAction"
                       value="add">

                <input type="hidden"
                       name="id"
                       id="courseId"
                       value="">

                <div class="form-grid">

                    <div class="form-group">
                        <label for="courseName">Course Name</label>
                        <input type="text"
                               name="name"
                               id="courseName"
                               placeholder="e.g. Full Stack Java Development"
                               maxlength="120"
                               required>
                    </div>

                    <div class="form-group">
                        <label for="instructor">Instructor Name</label>
                        <input type="text"
                               name="instructor"
                               id="instructor"
                               placeholder="Enter instructor name"
                               maxlength="100"
                               required>
                    </div>

                    <div class="form-group">
                        <label for="duration">Course Duration</label>
                        <input type="text"
                               name="duration"
                               id="duration"
                               placeholder="e.g. 12 Weeks"
                               maxlength="50"
                               required>
                    </div>

                    <div class="form-group">
                        <label for="category">Course Category</label>
                        <select name="category"
                                id="category"
                                required>

                            <option value="">Select Category</option>
                            <option value="Programming">Programming</option>
                            <option value="Artificial Intelligence">Artificial Intelligence</option>
                            <option value="Database">Database</option>
                            <option value="Design">Design</option>
                            <option value="Cloud Computing">Cloud Computing</option>
                            <option value="Cybersecurity">Cybersecurity</option>
                            <option value="Web Development">Web Development</option>
                            <option value="Other">Other</option>

                        </select>
                    </div>

                    <div class="form-group">
                        <label for="totalSeats">Total Seats</label>
                        <input type="number"
                               name="totalSeats"
                               id="totalSeats"
                               min="1"
                               max="10000"
                               placeholder="Enter total seats"
                               required>
                    </div>

                    <div class="form-group full">
                        <label for="description">Course Description</label>
                        <textarea name="description"
                                  id="description"
                                  maxlength="500"
                                  placeholder="Write a short description about this course..."></textarea>
                    </div>

                </div>

                <div class="form-actions">

                    <button type="submit"
                            class="btn btn-primary"
                            id="submitBtn">
                        Add Course
                    </button>

                    <button type="button"
                            class="btn btn-secondary"
                            onclick="resetCourseForm()">
                        Clear Form
                    </button>

                </div>

            </form>

        </section>

        <!-- COURSE LIST -->

        <section class="section-card">

            <div class="section-heading">
                <div>
                    <h2>All Courses</h2>
                    <p>Manage the courses listed in CAMPUSLY.</p>
                </div>
            </div>

            <div class="table-wrapper">

                <table>

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Course Details</th>
                            <th>Instructor</th>
                            <th>Category</th>
                            <th>Duration</th>
                            <th>Available Seats</th>
                            <th>Actions</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach var="course" items="${courses}">

                            <tr>

                                <td>
                                    <c:out value="${course.id}"/>
                                </td>

                                <td class="course-name">
                                    <c:out value="${course.name}"/>
                                </td>

                                <td>
                                    <c:out value="${course.instructor}"/>
                                </td>

                                <td>
                                    <span class="category">
                                        <c:out value="${course.category}"/>
                                    </span>
                                </td>

                                <td>
                                    <c:out value="${course.duration}"/>
                                </td>

                                <td class="seats">
                                    <c:out value="${course.availableSeats}"/>
                                    /
                                    <c:out value="${course.totalSeats}"/>
                                </td>

                                <td>

                                    <!-- FIXED EDIT BUTTON -->

                                    <button type="button"
                                            class="action-btn edit"
                                            data-id="<c:out value='${course.id}'/>"
                                            data-name="<c:out value='${course.name}'/>"
                                            data-instructor="<c:out value='${course.instructor}'/>"
                                            data-duration="<c:out value='${course.duration}'/>"
                                            data-category="<c:out value='${course.category}'/>"
                                            data-seats="<c:out value='${course.totalSeats}'/>"
                                            data-description="<c:out value='${course.description}'/>"
                                            onclick="editCourse(this)">
                                        Edit
                                    </button>

                                    <!-- DELETE FORM -->

                                    <form action="<%= ctx %>/admin/manage-course"
                                          method="post"
                                          style="display:inline;"
                                          onsubmit="return confirm('Are you sure you want to delete this course?');">

                                        <input type="hidden"
                                               name="action"
                                               value="delete">

                                        <input type="hidden"
                                               name="id"
                                               value="<c:out value='${course.id}'/>">

                                        <button type="submit"
                                                class="action-btn delete">
                                            Delete
                                        </button>

                                    </form>

                                </td>

                            </tr>

                        </c:forEach>

                        <c:if test="${empty courses}">
                            <tr>
                                <td colspan="7" class="empty">
                                    No courses found. Add your first course above!
                                </td>
                            </tr>
                        </c:if>

                    </tbody>

                </table>

            </div>

        </section>

        <div class="footer">
            © 2026 CAMPUSLY | Your Campus. Your Courses. Your Future.
        </div>

    </main>

</div>

<!-- JAVASCRIPT -->

<script>

    function editCourse(button) {

        document.getElementById("courseId").value =
            button.dataset.id;

        document.getElementById("courseName").value =
            button.dataset.name;

        document.getElementById("instructor").value =
            button.dataset.instructor;

        document.getElementById("duration").value =
            button.dataset.duration;

        document.getElementById("category").value =
            button.dataset.category;

        document.getElementById("totalSeats").value =
            button.dataset.seats;

        document.getElementById("description").value =
            button.dataset.description;

        document.getElementById("formTitle").innerText =
            "Update Course";

        document.getElementById("formAction").value =
            "update";

        document.getElementById("submitBtn").innerText =
            "Update Course";

        document.getElementById("courseFormSection").scrollIntoView({
            behavior: "smooth"
        });

    }

    function resetCourseForm() {

        document.getElementById("courseForm").reset();

        document.getElementById("courseId").value = "";

        document.getElementById("formAction").value = "add";

        document.getElementById("formTitle").innerText =
            "Add New Course";

        document.getElementById("submitBtn").innerText =
            "Add Course";

    }

</script>

</body>
</html>
