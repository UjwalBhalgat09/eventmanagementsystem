<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.bean.StudentBean" %>
<%@ page import="com.bean.EventBean" %>
<%
    StudentBean student = (StudentBean) request.getAttribute("student");
    List<EventBean> registeredEvents = (List<EventBean>) request.getAttribute("registeredEvents");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <title>Profile | SVPM's ITE Malegaon</title>
    <!-- Bootstrap, Font Awesome, Google Fonts -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&family=Quicksand:wght@400;600;700&family=Poppins:wght@400;700&display=swap" rel="stylesheet"/>
    <style>
        body {
            font-family: 'Quicksand','Poppins',Arial,sans-serif;
            background: linear-gradient(110deg, #eaf3fd 72%, #ffd6f7 100%) fixed;
            min-height: 100vh;
            margin: 0;
        }
        /* Navbar */
        .navbar {
            background: linear-gradient(90deg, #023063 80%, #e740c9 100%);
            box-shadow: 0 2px 14px rgba(30,1,50,0.10);
            font-family: 'Luckiest Guy', 'Poppins', cursive;
            position: sticky;
            top: 0;
            z-index: 1030;
        }
        .navbar-brand {
            display: flex; align-items: center;
        }
        .navbar-brand img {
            width: 48px;
            height: 48px;
            margin-right: 14px;
            border-radius: 10px;
            box-shadow: 0 2px 8px #ffe0fa;
            border: 2.5px solid #ffd70099;
        }
        .college-title {
            font-size: 1.25rem;
            color: #ffd700;
            letter-spacing: 1.2px;
            text-shadow: 0 2px 12px #1672b566, 0 3px 2px #fff2;
            filter: drop-shadow(2px 1px 0 #ffb7ef);
            user-select: none;
        }
        .navbar-nav .nav-link {
            color: #fff !important;
            font-family: 'Poppins', Arial, sans-serif;
            font-weight: 600;
            margin-left: 10px;
            font-size: 1.07rem;
            padding: 6px 14px;
            border-radius: 15px;
            transition: all 0.3s ease;
        }
        .navbar-nav .nav-link:hover,
        .navbar-nav .nav-link:focus {
            color: #ffd700 !important;
            background: #e61db021;
            box-shadow: 0 2px 10px #ffd70055;
            transform: scale(1.1);
        }
        .btn-logout {
            background: linear-gradient(99deg, #ff7bba, #ffd700 94%);
            border-radius: 31px;
            font-weight: 700;
            border: none;
            color: #023063;
            padding: 8px 26px;
            font-family: 'Poppins', Arial, sans-serif;
            font-size: 1rem;
            margin-left: 18px;
            box-shadow: 0 4px 14px #ff90ec40;
            transition: all 0.3s ease;
            user-select: none;
            cursor: pointer;
        }
        .btn-logout:hover, .btn-logout:focus {
            background: linear-gradient(89deg, #e706c4, #ffd700 100%);
            color: #fff;
            transform: scale(1.1) rotate(-2deg);
            box-shadow: 0 7px 24px #e75aca7d;
            outline: none;
        }
        /* Profile Card */
        .profile-card {
            background: #ffeffd;
            border-radius: 25px;
            box-shadow: 0 8px 38px 0 rgba(95,13,111,0.10);
            padding: 2rem 2.3rem 1.5rem 2.3rem;
            max-width: 480px;
            margin: 2.2rem auto 0 auto;
        }
        .profile-card .fa-user-circle {
            color: #e61db0;
            font-size: 1.8rem;
            margin-right: .65rem;
            vertical-align: middle;
        }
        .profile-card h4 {
            font-family: 'Luckiest Guy', cursive;
            color: #e61db0;
            font-size: 1.24rem;
            margin-bottom: 0.8rem;
            letter-spacing: 1px;
        }
        .profile-card p {
            font-family: 'Poppins', Arial, sans-serif;
            margin-bottom: 0.25rem;
            color: #33206a;
            font-weight: 500;
        }
        .profile-label-bold {
            font-weight: bold;
            color: #292760;
        }
        /* Section Title */
        .section-title {
            font-family: 'Luckiest Guy', cursive;
            font-size: 2rem;
            color: #ef25b8;
            text-shadow: 1px 2px 1px #ffd70080, 0 3px 3px #fff0;
            letter-spacing: 2px;
            background: transparent;
            text-align: center;
            margin: 2.3rem auto 1.2rem auto;
            filter: drop-shadow(4px 2px 0 #fff9);
        }
        /* Events Table */
        .table-events {
            font-size: 1.09rem;
            margin: 0 auto 1.6rem auto;
            box-shadow: 0 8px 38px 0 rgba(95,13,111,0.05);
            width: 98%;
            border-radius: 13px;
            overflow: hidden;
        }
        .table-events th {
            background: linear-gradient(90deg,#fd32b2 2%,#ffd700 100%);
            color: #fff;
            font-family: 'Quicksand', Arial, sans-serif;
            font-size: 1.08rem;
            font-weight: bold;
            text-align: left;
            border: none;
            letter-spacing: 0.6px;
            padding-top: 15px !important;
            padding-bottom: 14px !important;
        }
        .table-events td {
            font-family: 'Poppins', Arial, sans-serif;
            color: #432a5b;
            font-weight: 600;
            background: #fff9fa;
            border-top: 1.3px solid #ffd6f7;
            vertical-align: middle;
        }
        /* Footer */
        footer {
            font-family: 'Quicksand', 'Poppins', Arial, sans-serif;
            background: linear-gradient(70deg, #023063 67%, #f236be 100%);
            color: #fff;
            border-top: 5px dashed #ffd70090;
            box-shadow: 0 -2px 14px #e55ab733;
            padding: 28px 20px 20px 20px;
            font-size: 1rem;
            user-select: none;
            flex-shrink: 0;
            margin-top: 60px;
        }
        .footer-row {
            max-width: 1100px;
            margin: 0 auto;
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 25px;
        }
        .footer-logo {
            display: flex;
            align-items: center;
            gap: 14px;
            flex: 0 0 auto;
        }
        .footer-logo img {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            border: 2.3px solid #ffd700c7;
            box-shadow: 0 2px 7px #ff85e7cc;
        }
        .footer-logo span {
            font-family: 'Luckiest Guy', cursive;
            color: #ffd700;
            font-size: 1.3rem;
            letter-spacing: 1.2px;
            user-select: none;
        }
        .footer-contact {
            flex: 1;
            min-width: 260px;
            line-height: 1.48;
            font-size: 1.05rem;
            letter-spacing: 0.48px;
            color: #f9f9f9;
        }
        .footer-social {
            flex: 0 0 auto;
            min-width: 180px;
        }
        .footer-social h5 {
            font-family: 'Luckiest Guy', cursive;
            font-size: 1.2rem;
            margin-bottom: 10px;
            color: #fff8c4;
            text-shadow: 0 2px 8px #f15ce25a;
            letter-spacing: 1.6px;
            user-select: none;
        }
        .footer-social .social-icons {
            display: flex;
            gap: 20px;
            justify-content: flex-start;
        }
        .footer-social .social-icons a {
            color: #ffd700;
            font-size: 2.2rem;
            background: #f236be22;
            border-radius: 50%;
            padding: 10px 14px;
            transition: all 0.4s ease;
            border: 1.5px dashed #ffd70067;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .footer-social .social-icons a:hover,
        .footer-social .social-icons a:focus {
            color: #fff;
            background: #e61db0;
            border: 1.7px solid #ffd700ea;
            box-shadow: 0 3px 12px #ff85e7cc;
            transform: scale(1.2) rotate(-8deg);
            outline: none;
        }
        .footer-end {
            text-align: center;
            margin-top: 20px;
            font-size: 0.95rem;
            opacity: 0.82;
            user-select: none;
        }
        @media (max-width:700px) {
            .profile-card {padding: 1.05rem;}
            .section-title {font-size: 1.29rem;}
            .navbar-brand img {width: 34px; height: 34px;}
            .college-title {font-size: 1.05rem;}
            .footer-logo img {width: 46px; height: 46px;}
            .footer-logo span {font-size: 1.0rem;}
            .footer-row {flex-direction: column; align-items: center; text-align: center;}
            .footer-contact, .footer-social {min-width: auto;}
            .footer-social .social-icons {justify-content: center;}
            .btn-logout {padding: 7px 20px; font-size: 0.91rem; margin-left: 10px;}
            .section-title {margin-top: 1.35rem;}
        }
    </style>
</head>
<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-md navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="dashboard.jsp">
            <img src="image/SVPM_LOGO.png" alt="SVPM Logo" draggable="false"/>
            <span class="college-title">SVPM's ITE Malegaon</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarMain">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Events</a></li>
                <li class="nav-item"><a class="nav-link" href="about.jsp">About</a></li>
                <li class="nav-item"><a class="nav-link" href="contact.jsp">Contact</a></li>
                <li class="nav-item"><a class="nav-link" href="rules.jsp">Rules & FAQ</a></li>
                <li class="nav-item"><a class="nav-link active" href="ProfileServlet">Profile</a></li>
                <li class="nav-item"><a class="btn btn-logout" href="logout.jsp">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Main content -->
<div class="container-fluid px-0">
    <div class="profile-card mt-5 mb-5 text-center">
        <h4><i class="fas fa-user-circle"></i>
            <span style="font-family: 'Luckiest Guy', cursive; color: #e61db0; letter-spacing: 1.5px;">
                <%= student.getName() %>
            </span>
        </h4>
        <p><span class="profile-label-bold">ID :</span> <%= student.getId() %></p>
        <p><span class="profile-label-bold">Email:</span> <%= student.getEmail() %></p>
    </div>
    <div class="section-title mb-3">REGISTERED EVENTS</div>
    <div class="table-responsive mb-5">
        <table class="table table-events">
            <thead>
                <tr>
                    <th>Event Name</th>
                    <th>Date</th>
                    <th>Prize</th>
                </tr>
            </thead>
            <tbody>
                <% if (registeredEvents != null && !registeredEvents.isEmpty()) {
                    for (EventBean e : registeredEvents) { %>
                        <tr>
                            <td><%= e.getEname() %></td>
                            <td><%= e.getDate() %></td>
                            <td><%= e.getPrize() %></td>
                        </tr>
                    <% }
                } else { %>
                    <tr><td colspan="3" class="text-center" style="color:#ea25b8;">No events registered yet.</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<!-- Footer -->
<footer>
  <div class="footer-row">
    <div class="footer-logo">
      <img src="image/SVPM_LOGO.png" alt="SVPM Logo" draggable="false"/>
      <span>SVPM's ITE Malegaon</span>
    </div>
    <div class="footer-contact">
      <h5>Contact Us</h5>
      <address>
        SVPM's Institute of Technology & Engineering, Malegaon<br/>
        Main Bus Stand, Malegaon<br/>
        Maharashtra, India - 423203<br/>
        Phone: +91 12345 67890<br/>
        Email: <a href="mailto:info@svpmite.ac.in" style="color:#ffd700;">info@svpmite.ac.in</a>
      </address>
    </div>
    <div class="footer-social">
      <h5>Follow Us</h5>
      <div class="social-icons">
        <a href="https://www.facebook.com/" target="_blank"><i class="fab fa-facebook-f"></i></a>
        <a href="https://x.com/" target="_blank"><i class="fab fa-twitter"></i></a>
        <a href="https://www.instagram.com/" target="_blank"><i class="fab fa-instagram"></i></a>
        <a href="https://www.linkedin.com/" target="_blank"><i class="fab fa-linkedin-in"></i></a>
        <a href="https://www.youtube.com/" target="_blank"><i class="fab fa-youtube"></i></a>
      </div>
    </div>
  </div>
  <div class="footer-end">
    &copy; 2025-2026 SVPM's ITE Malegaon | All rights reserved &mdash; Designed with ❤️ by College IT Team
  </div>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>



<%-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.bean.StudentBean" %>
<%@ page import="com.bean.EventBean" %>

<%
    StudentBean student = (StudentBean) request.getAttribute("student");
    List<EventBean> registeredEvents = (List<EventBean>) request.getAttribute("registeredEvents");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Profile - Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <h2 class="mb-4">Student Profile</h2>

    <% if (student != null) { %>
        <div class="card mb-4">
            <div class="card-body">
                <h5 class="card-title"><%= student.getName() %></h5>
                <p><strong>ID :</strong> <%= student.getId() %>
                <p><strong>Email:</strong> <%= student.getEmail() %></p>
            </div>
        </div>
    <% } else { %>
        <div class="alert alert-danger">No student details found.</div>
    <% } %>

    <h3>Registered Events</h3>
    <% if (registeredEvents != null && !registeredEvents.isEmpty()) { %>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>Event Name</th>
                    <th>Date</th>
                    <th>Prize</th>
                </tr>
            </thead>
            <tbody>
                <% for (EventBean e : registeredEvents) { %>
                    <tr>
                        <td><%= e.getEname() %></td>
                        <td><%= e.getDate() %></td>
                        <td><%= e.getPrize() %></td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    <% } else { %>
        <p>No events registered yet.</p>
    <% } %>
</div>

</body>
</html>

 --%>