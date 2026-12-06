<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!doctype html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>
        <%= application.getInitParameter("appName") %> - Blood Donor Management System
    </title>

    <!-- Google Font -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnec
    t" href="https://fonts.gstatic.com" crossorigin />

    <link
        href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
        rel="stylesheet"
    />

    <!-- Font Awesome -->
    <link
        rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css"
    />

    <!-- CSS -->
    <link
        rel="stylesheet"
        href="<%= request.getContextPath() %>/css/styles.css"
    />
</head>

<body>

    <!-- ================= NAVBAR ================= -->

    <header class="navbar">
        <div class="container">

            <!-- LOGO -->
            <a href="<%= request.getContextPath() %>/index.jsp" class="logo">
                <i class="fas fa-hand-holding-water"></i>
                <%= application.getInitParameter("appName") %>
            </a>

            <!-- NAVIGATION -->
            <nav class="nav-menu">

                <a href="<%= request.getContextPath() %>/index.jsp"
                   class="active">
                    Home
                </a>

                <!-- Backend mapping: Donor Registration -->
                <a href="<%= request.getContextPath() %>/jsp/donor_register.jsp">
                    Find Donor
                </a>

                <!-- Backend mapping: Hospital Blood Request -->
                <a href="<%= request.getContextPath() %>/jsp/hospital_request.jsp">
                    Request Blood
                </a>

                <!-- Backend mapping: Admin Login -->
                <a href="<%= request.getContextPath() %>/jsp/admin/Admin_login.jsp">
                    Dashboard
                </a>

            </nav>

            <!-- NAV BUTTONS -->
            <div class="nav-btns">

                <!-- Admin Login -->
                <a
                    href="<%= request.getContextPath() %>/jsp/admin/Admin_login.jsp"
                    class="btn-text"
                >
                    Login
                </a>

                <!-- Donor Registration -->
                <a
                    href="<%= request.getContextPath() %>/jsp/donor_register.jsp"
                    class="btn-primary"
                >
                    Become a Donor
                </a>

            </div>

            <!-- Mobile Menu Button -->
            <button class="mobile-menu-btn">
                <i class="fas fa-bars"></i>
            </button>

        </div>
    </header>


    <!-- ================= MOBILE MENU ================= -->

    <div class="mobile-menu">

        <a href="<%= request.getContextPath() %>/index.jsp">
            Home
        </a>

        <a href="<%= request.getContextPath() %>/jsp/donor_register.jsp">
            Find Donor
        </a>

        <a href="<%= request.getContextPath() %>/jsp/hospital_request.jsp">
            Request Blood
        </a>

        <a href="<%= request.getContextPath() %>/jsp/admin/Admin_login.jsp">
            Dashboard
        </a>

        <a href="<%= request.getContextPath() %>/jsp/admin/Admin_login.jsp">
            Login
        </a>

        <a
            href="<%= request.getContextPath() %>/jsp/donor_register.jsp"
            class="btn-primary"
        >
            Become a Donor
        </a>

    </div>


    <!-- ================= HERO ================= -->

    <section class="hero">

        <div class="container">

            <div class="hero-content fade-in-perf">

                <h1 class="hero-title">
                    Donate Blood.
                    <span class="text-primary">
                        Save Lives.
                    </span>
                </h1>

                <p class="hero-subtitle">
                    Connecting compassionate donors with those in need.
                    Join our community to make a difference and be a lifeline
                    in someone's life.
                </p>

                <div class="hero-btns">

                    <!-- Become Donor -->
                    <a
                        href="<%= request.getContextPath() %>/jsp/donor_register.jsp"
                        class="btn-primary btn-lg"
                    >
                        Become a Donor
                        <i class="fas fa-arrow-right"></i>
                    </a>

                    <!-- Request Blood -->
                    <a
                        href="<%= request.getContextPath() %>/jsp/hospital_request.jsp"
                        class="btn-secondary btn-lg"
                    >
                        Find Blood
                    </a>

                </div>

            </div>


            <!-- ================= HERO VISUAL ================= -->

            <div class="hero-visual">

                <div class="blood-drop-animation">

                    <div class="drop"></div>

                    <div class="wave"></div>

                </div>

                <img
                    src="<%= request.getContextPath() %>/images/LifeLine Blood Donation Scene.png"
                    alt="LifeLine Blood Donation Vector Illustration"
                    class="hero-img"
                />

            </div>

        </div>

    </section>


    <!-- ================= STATISTICS ================= -->

    <section class="stats-section">

        <div class="container">

            <div class="stats-grid">

                <div class="stat-card" data-sr>

                    <div class="stat-icon">
                        <i class="fas fa-users"></i>
                    </div>

                    <h3 class="stat-number" data-count="10000">
                        0
                    </h3>

                    <p class="stat-label">
                        Registered Donors
                    </p>

                </div>


                <div class="stat-card" data-sr>

                    <div class="stat-icon">
                        <i class="fas fa-heartbeat"></i>
                    </div>

                    <h3 class="stat-number" data-count="5000">
                        0
                    </h3>

                    <p class="stat-label">
                        Blood Requests
                    </p>

                </div>


                <div class="stat-card" data-sr>

                    <div class="stat-icon">
                        <i class="fas fa-hand-holding-medical"></i>
                    </div>

                    <h3 class="stat-number" data-count="8500">
                        0
                    </h3>

                    <p class="stat-label">
                        Lives Saved
                    </p>

                </div>


                <div class="stat-card" data-sr>

                    <div class="stat-icon">
                        <i class="fas fa-headset"></i>
                    </div>

                    <h3 class="stat-number" data-count="24">
                        0
                    </h3>

                    <p class="stat-label">
                        Hour Support
                    </p>

                </div>

            </div>

        </div>

    </section>


    <!-- ================= CTA ================= -->

    <section class="section cta bg-primary text-light">

        <div class="container">

            <i class="fas fa-ambulance cta-icon" data-sr></i>

            <h2 class="section-title" data-sr>
                In Need of Blood Urgently?
            </h2>

            <p class="section-description" data-sr>
                Post an emergency request. We connect you with available
                donors immediately.
            </p>

            <div class="cta-btns" data-sr>

                <!-- Hospital Request -->
                <a
                    href="<%= request.getContextPath() %>/jsp/hospital_request.jsp"
                    class="btn-light btn-lg"
                >
                    Request Blood Now
                    <i class="fas fa-plus"></i>
                </a>

            </div>

        </div>

    </section>


    <!-- ================= FOOTER ================= -->

    <footer class="footer">

        <div class="container">

            <div class="footer-grid">

                <!-- BRAND -->

                <div class="footer-col brand-col">

                    <a
                        href="<%= request.getContextPath() %>/index.jsp"
                        class="logo"
                    >
                        <i class="fas fa-hand-holding-water"></i>
                        <%= application.getInitParameter("appName") %>
                    </a>

                    <p>
                        Dedicated to bridging the gap between donors and
                        recipients. A unit of blood, a life, a hope.
                    </p>

                    <div class="social-links">

                        <a href="#">
                            <i class="fab fa-facebook-f"></i>
                        </a>

                        <a href="#">
                            <i class="fab fa-twitter"></i>
                        </a>

                        <a href="#">
                            <i class="fab fa-linkedin-in"></i>
                        </a>

                        <a href="#">
                            <i class="fab fa-instagram"></i>
                        </a>

                    </div>

                </div>


                <!-- QUICK LINKS -->

                <div class="footer-col links-col">

                    <h4>Quick Links</h4>

                    <ul>

                        <li>
                            <a href="<%= request.getContextPath() %>/index.jsp">
                                Home
                            </a>
                        </li>

                        <li>
                            <a href="<%= request.getContextPath() %>/jsp/donor_register.jsp">
                                Find Donor
                            </a>
                        </li>

                        <li>
                            <a href="<%= request.getContextPath() %>/jsp/hospital_request.jsp">
                                Request Blood
                            </a>
                        </li>

                        <li>
                            <a href="<%= request.getContextPath() %>/jsp/admin/Admin_login.jsp">
                                Admin
                            </a>
                        </li>

                    </ul>

                </div>


                <!-- GET INVOLVED -->

                <div class="footer-col links-col">

                    <h4>Get Involved</h4>

                    <ul>

                        <li>
                            <a href="<%= request.getContextPath() %>/jsp/donor_register.jsp">
                                Become Donor
                            </a>
                        </li>

                        <li>
                            <a href="<%= request.getContextPath() %>/jsp/admin/Admin_login.jsp">
                                Manage Profile
                            </a>
                        </li>

                        <li>
                           <a href="<%=request.getContextPath()%>/jsp/FAQ.jsp">F.A.Q.</a>
                        </li>

                        <li>
                            <a href="<%= request.getContextPath() %>/jsp/admin/Admin_login.jsp">
                                Login
                            </a>
                        </li>

                    </ul>

                </div>


                <!-- CONTACT -->

                <div class="footer-col contact-col">

                    <h4>Contact Us</h4>

                    <ul>

                        <li>
                            <i class="fas fa-map-marker-alt"></i>
                            123 Lifeline St, Bhopal, MP, India 462001
                        </li>

                        <li>
                            <i class="fas fa-phone"></i>
                            +91 999 999 9999
                        </li>

                        <li>
                            <i class="fas fa-envelope"></i>
                            contact@lifeline.org
                        </li>

                    </ul>

                </div>

            </div>


            <!-- FOOTER BOTTOM -->

            <div class="footer-bottom">

                <p>
                    &copy; 2026
                    <%= application.getInitParameter("appName") %>
                    Blood Management System. All rights reserved.
                </p>

                <p>
                    Designed with
                    <i class="fas fa-heart text-primary"></i>
                    by Akshay Gupta
                </p>

            </div>

        </div>

    </footer>


    <!-- ================= JAVASCRIPT ================= -->

    <script src="<%= request.getContextPath() %>/js/script.js"></script>

</body>

</html>