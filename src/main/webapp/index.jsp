<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>CAMPUSLY | Your Future Starts Here</title>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
}

body {
    font-family: 'DM Sans', sans-serif;
    background: #fbfaff;
    color: #252342;
    overflow-x: hidden;
}

:root {
    --navy: #252342;
    --purple: #7966c4;
    --lavender: #eeeaff;
    --muted: #85829c;
    --white: #ffffff;
}

/* NAVIGATION */

.navbar {
    width: 100%;
    height: 82px;
    padding: 0 8%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    background: rgba(255,255,255,0.94);
    border-bottom: 1px solid #efedf6;
    position: sticky;
    top: 0;
    z-index: 100;
    backdrop-filter: blur(15px);
}

.logo {
    font-family: 'Plus Jakarta Sans', sans-serif;
    font-size: 27px;
    font-weight: 800;
    letter-spacing: -1px;
    color: var(--navy);
    text-decoration: none;
}

.logo span {
    color: var(--purple);
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 34px;
}

.nav-links a {
    text-decoration: none;
    color: #65627b;
    font-size: 13px;
    font-weight: 600;
    transition: 0.3s;
}

.nav-links a:hover {
    color: var(--purple);
}

.nav-actions {
    display: flex;
    align-items: center;
    gap: 12px;
}

.btn {
    text-decoration: none;
    padding: 12px 20px;
    border-radius: 9px;
    font-size: 12px;
    font-weight: 700;
    transition: 0.3s;
    display: inline-block;
    border: none;
    cursor: pointer;
}

.btn-outline {
    border: 1px solid #ded9f1;
    color: var(--navy);
    background: white;
}

.btn-primary {
    background: var(--purple);
    color: white;
    box-shadow: 0 6px 16px rgba(121,102,196,0.2);
}

.btn-primary:hover {
    background: #6250a8;
    transform: translateY(-2px);
}

.btn-outline:hover {
    background: var(--lavender);
}

/* HERO SECTION */

.hero {
    min-height: 590px;
    padding: 85px 8%;
    display: grid;
    grid-template-columns: 1.05fr 0.95fr;
    align-items: center;
    gap: 50px;
    background:
        radial-gradient(circle at 80% 25%, #e9e2ff 0, transparent 34%),
        linear-gradient(120deg, #fbfaff, #f5f1ff);
    position: relative;
}

.hero-content {
    max-width: 590px;
}

.eyebrow {
    display: inline-flex;
    align-items: center;
    gap: 9px;
    background: #eeeaff;
    color: #725fb7;
    padding: 9px 15px;
    border-radius: 30px;
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 0.6px;
    margin-bottom: 25px;
}

.eyebrow i {
    width: 7px;
    height: 7px;
    background: #8d78dc;
    border-radius: 50%;
}

.hero h1 {
    font-family: 'Plus Jakarta Sans', sans-serif;
    font-size: clamp(42px, 5vw, 65px);
    line-height: 1.12;
    letter-spacing: -3px;
    color: var(--navy);
    margin-bottom: 24px;
}

.hero h1 span {
    color: var(--purple);
}

.hero-description {
    color: #77748e;
    font-size: 15px;
    line-height: 1.9;
    max-width: 490px;
    margin-bottom: 32px;
}

.hero-buttons {
    display: flex;
    align-items: center;
    gap: 15px;
    flex-wrap: wrap;
}

.hero-buttons .btn {
    padding: 15px 23px;
    font-size: 13px;
}

.hero-note {
    margin-top: 25px;
    color: #9895aa;
    font-size: 11px;
}

/* HERO VISUAL */

.hero-visual {
    min-height: 390px;
    position: relative;
    display: flex;
    align-items: center;
    justify-content: center;
}

.visual-main {
    width: 90%;
    max-width: 440px;
    background: white;
    border: 1px solid #efecf8;
    border-radius: 25px;
    padding: 25px;
    box-shadow: 0 25px 70px rgba(55,42,100,0.12);
    transform: rotate(-2deg);
}

.visual-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 24px;
}

.visual-top h3 {
    font-size: 16px;
    font-weight: 800;
}

.live {
    background: #e7f8ef;
    color: #38865e;
    padding: 7px 11px;
    border-radius: 20px;
    font-size: 10px;
    font-weight: 800;
}

.visual-course {
    display: flex;
    align-items: center;
    gap: 15px;
    padding: 15px 0;
    border-bottom: 1px solid #f0eef6;
}

.course-icon {
    width: 49px;
    height: 49px;
    border-radius: 13px;
    display: grid;
    place-items: center;
    font-size: 21px;
    flex-shrink: 0;
}

.icon-one { background: #eeeaff; }
.icon-two { background: #e6f5f1; }
.icon-three { background: #fff1e7; }

.course-info h4 {
    font-size: 12px;
    margin-bottom: 5px;
}

.course-info p {
    color: #9692a9;
    font-size: 10px;
}

.course-arrow {
    margin-left: auto;
    color: #9a8bd2;
    font-size: 18px;
}

.visual-bottom {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: 21px;
}

.visual-bottom span {
    font-size: 11px;
    color: #85829c;
}

.visual-bottom strong {
    color: var(--purple);
    font-size: 12px;
}

.floating-card {
    position: absolute;
    background: white;
    border-radius: 14px;
    padding: 15px 18px;
    box-shadow: 0 12px 35px rgba(50,40,90,0.13);
}

.float-one {
    top: 10px;
    right: -3px;
}

.float-two {
    bottom: 5px;
    left: 0;
}

.floating-card small {
    display: block;
    font-size: 10px;
    color: #9290a7;
    margin-bottom: 5px;
}

.floating-card strong {
    font-size: 18px;
    color: var(--navy);
}

/* STATS */

.stats {
    padding: 36px 8%;
    background: white;
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    border-bottom: 1px solid #f0eef6;
}

.stat {
    text-align: center;
    border-right: 1px solid #efedf5;
}

.stat:last-child {
    border-right: none;
}

.stat h2 {
    font-size: 27px;
    font-family: 'Plus Jakarta Sans', sans-serif;
    color: var(--purple);
    margin-bottom: 6px;
}

.stat p {
    font-size: 11px;
    color: #89869d;
}

/* COMMON SECTION */

.section {
    padding: 90px 8%;
}

.section-heading {
    text-align: center;
    max-width: 620px;
    margin: 0 auto 48px;
}

.section-label {
    color: var(--purple);
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 1.5px;
    margin-bottom: 13px;
}

.section-heading h2 {
    font-family: 'Plus Jakarta Sans', sans-serif;
    font-size: 35px;
    letter-spacing: -1.3px;
    color: var(--navy);
    margin-bottom: 14px;
}

.section-heading p {
    color: #89869d;
    font-size: 13px;
    line-height: 1.8;
}

/* FEATURES */

.features {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 22px;
}

.feature-card {
    padding: 29px;
    background: white;
    border: 1px solid #efedf6;
    border-radius: 17px;
    transition: 0.3s;
}

.feature-card:hover {
    transform: translateY(-7px);
    box-shadow: 0 15px 35px rgba(45,35,90,0.07);
}

.feature-icon {
    width: 49px;
    height: 49px;
    border-radius: 13px;
    display: grid;
    place-items: center;
    font-size: 21px;
    margin-bottom: 22px;
}

.feature-card h3 {
    font-size: 15px;
    margin-bottom: 11px;
}

.feature-card p {
    color: #89869d;
    font-size: 12px;
    line-height: 1.9;
}

/* HOW IT WORKS */

.how-section {
    background: #f2effc;
}

.steps {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 25px;
}

.step-card {
    background: white;
    padding: 30px;
    border-radius: 17px;
}

.step-number {
    font-size: 34px;
    font-weight: 800;
    color: #c7bdf0;
    margin-bottom: 18px;
}

.step-card h3 {
    font-size: 15px;
    margin-bottom: 10px;
}

.step-card p {
    color: #89869d;
    font-size: 12px;
    line-height: 1.8;
}

/* CTA */

.cta {
    margin: 80px 8%;
    padding: 65px 35px;
    text-align: center;
    border-radius: 25px;
    color: white;
    background: linear-gradient(120deg, #292644, #6554a3);
    position: relative;
    overflow: hidden;
}

.cta h2 {
    font-family: 'Plus Jakarta Sans', sans-serif;
    font-size: 34px;
    margin-bottom: 15px;
}

.cta p {
    color: #d3cdec;
    font-size: 13px;
    margin-bottom: 27px;
}

.cta .btn {
    background: white;
    color: #51418c;
    padding: 14px 24px;
}

/* FOOTER */

footer {
    background: #252342;
    color: white;
    padding: 48px 8% 25px;
}

.footer-content {
    display: flex;
    justify-content: space-between;
    gap: 30px;
    flex-wrap: wrap;
    padding-bottom: 35px;
}

.footer-brand {
    max-width: 300px;
}

.footer-brand .logo {
    color: white;
    display: inline-block;
    margin-bottom: 15px;
}

.footer-brand p {
    color: #b2afc9;
    font-size: 12px;
    line-height: 1.8;
}

.footer-links h4 {
    font-size: 12px;
    margin-bottom: 17px;
}

.footer-links a {
    display: block;
    text-decoration: none;
    color: #b2afc9;
    font-size: 11px;
    margin-bottom: 12px;
    transition: 0.3s;
}

.footer-links a:hover {
    color: white;
}

.copyright {
    border-top: 1px solid #45415e;
    padding-top: 22px;
    text-align: center;
    color: #aaa6c2;
    font-size: 10px;
}

/* ANIMATIONS */

@keyframes appear {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.hero-content,
.hero-visual {
    animation: appear 0.8s ease both;
}

/* RESPONSIVE */

@media(max-width: 950px) {
    .navbar {
        padding: 0 5%;
    }

    .hero {
        padding: 65px 6%;
        gap: 20px;
    }

    .nav-links {
        gap: 15px;
    }

    .features,
    .steps {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media(max-width: 700px) {
    .navbar {
        height: auto;
        min-height: 75px;
        padding: 17px 5%;
        flex-wrap: wrap;
        gap: 15px;
    }

    .nav-links {
        order: 3;
        width: 100%;
        justify-content: center;
        flex-wrap: wrap;
    }

    .nav-actions .btn {
        padding: 9px 11px;
        font-size: 10px;
    }

    .hero {
        grid-template-columns: 1fr;
        padding: 65px 7%;
    }

    .hero h1 {
        font-size: 43px;
    }

    .hero-visual {
        min-height: 350px;
    }

    .stats {
        padding: 28px 5%;
    }

    .stat h2 {
        font-size: 22px;
    }

    .stat p {
        font-size: 9px;
    }

    .section {
        padding: 65px 7%;
    }

    .features,
    .steps {
        grid-template-columns: 1fr;
    }

    .section-heading h2 {
        font-size: 28px;
    }

    .cta {
        margin: 50px 5%;
        padding: 50px 20px;
    }

    .cta h2 {
        font-size: 26px;
    }
}
</style>
</head>

<body>

<!-- NAVIGATION -->

<nav class="navbar">

    <a href="<%= ctx %>/" class="logo">
        CAMPUS<span>LY</span>
    </a>

    <div class="nav-links">
        <a href="<%= ctx %>/">Home</a>
        <a href="#features">Why Campusly</a>
        <a href="#how-it-works">How It Works</a>
        <a href="<%= ctx %>/courses">Explore Courses</a>
    </div>

    <div class="nav-actions">
        <a href="<%= ctx %>/admin-login.jsp" class="btn btn-outline">
            Admin
        </a>

        <a href="<%= ctx %>/login.jsp" class="btn btn-primary">
            Student Login →
        </a>
    </div>

</nav>


<!-- HERO -->

<section class="hero">

    <div class="hero-content">

        <div class="eyebrow">
            <i></i>
            YOUR LEARNING JOURNEY STARTS HERE
        </div>

        <h1>
            Learn Today.<br>
            Build Your <span>Tomorrow.</span>
        </h1>

        <p class="hero-description">
            Discover courses that match your ambitions.
            Explore new skills, register for your favourite
            programs and manage your learning journey —
            all in one place.
        </p>

        <div class="hero-buttons">

            <a href="<%= ctx %>/courses" class="btn btn-primary">
                Explore Courses →
            </a>

            <a href="<%= ctx %>/register.jsp" class="btn btn-outline">
                Create Student Account
            </a>

        </div>

        <p class="hero-note">
            A smarter way to discover, register and grow.
        </p>

    </div>


    <!-- HERO COURSE PREVIEW -->

    <div class="hero-visual">

        <div class="visual-main">

            <div class="visual-top">
                <h3>Explore Learning</h3>
                <span class="live">● LIVE CATALOG</span>
            </div>

            <div class="visual-course">
                <div class="course-icon icon-one">⌘</div>

                <div class="course-info">
                    <h4>Full Stack Java Development</h4>
                    <p>Programming · 12 Weeks</p>
                </div>

                <div class="course-arrow">↗</div>
            </div>

            <div class="visual-course">
                <div class="course-icon icon-two">✦</div>

                <div class="course-info">
                    <h4>Artificial Intelligence</h4>
                    <p>Technology · 16 Weeks</p>
                </div>

                <div class="course-arrow">↗</div>
            </div>

            <div class="visual-course">
                <div class="course-icon icon-three">◇</div>

                <div class="course-info">
                    <h4>UI/UX Design Fundamentals</h4>
                    <p>Design · 8 Weeks</p>
                </div>

                <div class="course-arrow">↗</div>
            </div>

            <div class="visual-bottom">
                <span>Find your next opportunity</span>
                <strong>Explore all →</strong>
            </div>

        </div>

        <div class="floating-card float-one">
            <small>Learning possibilities</small>
            <strong>∞</strong>
        </div>

        <div class="floating-card float-two">
            <small>Your next chapter</small>
            <strong>Starts here.</strong>
        </div>

    </div>

</section>


<!-- STATS -->

<section class="stats">

    <div class="stat">
        <h2>01</h2>
        <p>One Learning Platform</p>
    </div>

    <div class="stat">
        <h2>03</h2>
        <p>Simple Registration Steps</p>
    </div>

    <div class="stat">
        <h2>∞</h2>
        <p>Opportunities to Explore</p>
    </div>

</section>


<!-- FEATURES -->

<section class="section" id="features">

    <div class="section-heading">

        <div class="section-label">THE CAMPUSLY ADVANTAGE</div>

        <h2>Everything You Need.<br>All in One Place.</h2>

        <p>
            Spend less time managing registrations and more
            time discovering what you can achieve.
        </p>

    </div>


    <div class="features">

        <div class="feature-card">

            <div class="feature-icon" style="background:#eeeaff;">
                ◈
            </div>

            <h3>Explore Courses</h3>

            <p>
                Browse different learning opportunities,
                discover course details and find programs
                that match your interests.
            </p>

        </div>


        <div class="feature-card">

            <div class="feature-icon" style="background:#e5f5ef;">
                ✓
            </div>

            <h3>Easy Registration</h3>

            <p>
                Register for courses through a simple
                process with duplicate registration
                prevention and seat availability checks.
            </p>

        </div>


        <div class="feature-card">

            <div class="feature-icon" style="background:#fff0e5;">
                ◫
            </div>

            <h3>Student Dashboard</h3>

            <p>
                View your registered courses and keep
                track of your learning journey from
                one convenient dashboard.
            </p>

        </div>


        <div class="feature-card">

            <div class="feature-icon" style="background:#e9f0ff;">
                ◉
            </div>

            <h3>Live Seat Availability</h3>

            <p>
                Check available course seats before
                registering and avoid unnecessary
                registration attempts.
            </p>

        </div>


        <div class="feature-card">

            <div class="feature-icon" style="background:#fff0f5;">
                ✦
            </div>

            <h3>Smart Course Discovery</h3>

            <p>
                Find courses using search, categories
                and sorting features to make browsing
                easier.
            </p>

        </div>


        <div class="feature-card">

            <div class="feature-icon" style="background:#f0ebff;">
                ⚙
            </div>

            <h3>Admin Management</h3>

            <p>
                Manage courses, monitor registrations
                and organize the learning catalog
                through an administrative dashboard.
            </p>

        </div>

    </div>

</section>


<!-- HOW IT WORKS -->

<section class="section how-section" id="how-it-works">

    <div class="section-heading">

        <div class="section-label">GETTING STARTED</div>

        <h2>Your Journey in Three Steps</h2>

        <p>
            Getting started with CAMPUSLY is simple.
            Follow these three steps to begin.
        </p>

    </div>


    <div class="steps">

        <div class="step-card">

            <div class="step-number">01</div>

            <h3>Create Your Account</h3>

            <p>
                Register as a student using your basic
                details and create your personal account.
            </p>

        </div>


        <div class="step-card">

            <div class="step-number">02</div>

            <h3>Discover Your Course</h3>

            <p>
                Explore the course catalog, compare
                available programs and choose your
                preferred course.
            </p>

        </div>


        <div class="step-card">

            <div class="step-number">03</div>

            <h3>Register and Get Started</h3>

            <p>
                Complete your course registration and
                access your student dashboard to view
                your enrolled courses.
            </p>

        </div>

    </div>

</section>


<!-- CALL TO ACTION -->

<section class="cta">

    <h2>Your Next Opportunity Is Waiting.</h2>

    <p>
        Take the first step towards learning something new.
        Discover your next course with CAMPUSLY.
    </p>

    <a href="<%= ctx %>/courses" class="btn">
        Start Exploring Courses →
    </a>

</section>


<!-- FOOTER -->

<footer>

    <div class="footer-content">

        <div class="footer-brand">

            <a href="<%= ctx %>/" class="logo">
                CAMPUS<span>LY</span>
            </a>

            <p>
                Your Campus. Your Courses. Your Future.
                A smarter way to discover courses,
                manage registrations and explore
                learning opportunities.
            </p>

        </div>


        <div class="footer-links">

            <h4>Explore</h4>

            <a href="<%= ctx %>/">Home</a>
            <a href="<%= ctx %>/courses">All Courses</a>
            <a href="#features">Features</a>

        </div>


        <div class="footer-links">

            <h4>Student</h4>

            <a href="<%= ctx %>/register.jsp">Create Account</a>
            <a href="<%= ctx %>/login.jsp">Student Login</a>

        </div>


        <div class="footer-links">

            <h4>Administration</h4>

            <a href="<%= ctx %>/admin-login.jsp">Admin Login</a>
            <a href="<%= ctx %>/admin/dashboard">Dashboard</a>

        </div>

    </div>


    <div class="copyright">
        © 2026 CAMPUSLY. All Rights Reserved.
        Your Campus. Your Courses. Your Future.
    </div>

</footer>

</body>
</html>
