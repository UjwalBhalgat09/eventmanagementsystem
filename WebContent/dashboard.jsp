<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.bean.EventBean" %>
<%@ page import="com.controller.Controller" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<title>SVPM's ITE Malegaon - College Events E-Ticketing</title>

<!-- Bootstrap, Font Awesome, Google Fonts -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&family=Quicksand:wght@400;600;700&family=Poppins:wght@400;700&display=swap" rel="stylesheet"/>

<style>
  /* Body & General Styles */
  body {
    font-family: 'Quicksand', 'Poppins', Arial, sans-serif;
    background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%) fixed;
    background-image: 
      radial-gradient(circle at 60% 90%, #ffd70030 10%, transparent 65%), 
      radial-gradient(circle at 10% 20%, #6cd5ff25 14%, transparent 75%), 
      radial-gradient(circle at 85% 5%, #ffabe6 22%, transparent 65%);
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    margin: 0;
  }
  main.container-fluid {
    flex: 1 0 auto;
    padding: 1.5rem 1rem 3rem;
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
    width: 52px; height: 52px; margin-right: 15px;
    border-radius: 10px;
    box-shadow: 0 2px 8px #ffe0fa;
    border: 2.5px solid #ffd70099;
    transition: transform 0.3s ease;
  }
  .navbar-brand img:hover {
    transform: rotate(-7deg) scale(1.05);
    box-shadow: 0 8px 20px #ffd700cc;
  }
  .college-title {
    font-size: 1.6rem;
    color: #ffd700;
    letter-spacing: 1.4px;
    text-shadow: 0 2px 12px #1672b566, 0 3px 2px #fff2;
    filter: drop-shadow(2px 1px 0 #ffb7ef);
    white-space: nowrap;
    user-select: none;
  }
  .navbar-nav .nav-link {
    color: #fff !important;
    font-family: 'Poppins', Arial, sans-serif;
    font-weight: 600;
    margin-left: 10px;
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
    outline: none;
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
    white-space: nowrap;
    cursor: pointer;
  }
  .btn-logout:hover, .btn-logout:focus {
    background: linear-gradient(89deg, #e706c4, #ffd700 100%);
    color: #fff;
    transform: scale(1.1) rotate(-2deg);
    box-shadow: 0 7px 24px #e75aca7d;
    outline: none;
  }

  /* Upcoming Events Heading Animation */
  .event-section-title {
    font-family: 'Luckiest Guy', cursive;
    font-size: 2.1rem;
    color: #e61db0;
    text-shadow: 1px 4px 3px #ffd70054;
    margin: 2.2rem 0 1.5rem 0;
    background: transparent;
    letter-spacing: 2.1px;
    user-select: none;
    text-align: center;
    filter: drop-shadow(4px 2px 0 #fff9);
    opacity: 0;
    transform: translateY(-40px) scale(0.94);
    animation: upcomingPop 1s cubic-bezier(.1,.82,.17,1.03) forwards;
  }
  @keyframes upcomingPop {
    0% {opacity: 0; transform: translateY(-40px) scale(0.94);}
    50% {opacity: .9; transform: translateY(6px) scale(1.08);}
    100% {opacity: 1; transform: translateY(0) scale(1);}
  }

  /* Event Cards */
  .event-card {
    border-radius: 23px;
    box-shadow: 0 8px 38px 0 rgba(95,13,111,0.12);
    overflow: hidden;
    margin-bottom: 2.1rem;
    border: 0;
    display: flex;
    flex-direction: column;
    min-height: 430px;
    color: #070a1ebd;
    transition: all 0.26s cubic-bezier(.32,.78,.41,1.08);
    animation: fadeSlideUp 0.8s ease forwards;
    opacity: 0;
  }
  .row.events-row .event-card {
    animation-delay: calc(var(--i) * 0.15s);
  }
  @keyframes fadeSlideUp {
    0% {opacity: 0; transform: translateY(50px) scale(0.95);}
    60% {opacity: 1; transform: translateY(-5px) scale(1.02);}
    100% {opacity: 1; transform: translateY(0) scale(1);}
  }
  .event-card:hover {
    transform: scale(1.05) translateY(-10px) rotate(-1.5deg);
    box-shadow: 0 30px 60px 0 #ff8dec66, 0 8px 30px #ffd70055;
    filter: brightness(1.07);
  }
  .event-img {
    width: 100%;
    height: 170px;
    object-fit: cover;
    border-bottom: 4px solid #e61db080;
    filter: grayscale(15%) brightness(1.03) contrast(1.04);
    transition: filter 0.32s ease;
  }
  .event-card:hover .event-img {
    filter: none;
  }

  .event-content {
    padding: 1.27rem 1.13rem 1rem 1.13rem;
    flex: 1;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
  }
  .event-title {
    font-family: 'Luckiest Guy', 'Poppins', cursive;
    font-size: 1.35rem;
    color: #5633d9;
    text-shadow: 0 2px 14px #fff9, 0 3px 3px #ffd70022;
    margin-bottom: 0.25em;
    transition: color 0.23s ease;
    letter-spacing: 1.1px;
    filter: drop-shadow(2px 2px 0 #ffd6e4);
  }
  .event-card:hover .event-title {
    color: #e61db0;
    text-shadow: 2px 4px 15px #e3fcfc94;
  }

  .event-date {
    font-family: 'Poppins', Arial, sans-serif;
    color: #145122;
    font-size: 1.03rem;
    letter-spacing: 0.5px;
    font-weight: 700;
    margin-bottom: 8px;
  }
  
  .event-description {
    font-size: 1.05rem;
    color: #31206a;
    background: rgba(255,255,255,0.41);
    border-radius: 8px;
    margin-bottom: 10px;
    padding: 8px 10px 8px 11px;
    border-left: 5px solid #e61db0b7;
    font-family: 'Poppins', Arial, sans-serif;
    line-height: 1.38;
  }
  .event-rewards {
    color: #fc9003;
    font-weight: 600;
    font-family: 'Quicksand', Arial, sans-serif;
    font-size: 1rem;
    margin-bottom: 4px;
    text-shadow: 0 1px 5px #ffee0059;
  }
  .btn-register {
    font-family: 'Luckiest Guy', cursive;
    font-size: 1.02rem;
    background: linear-gradient(90deg,#fd32b2,#ffd700 90%);
    border: none;
    color: #003e61;
    border-radius: 19px;
    margin-top: 12px;
    font-weight: 700;
    text-shadow: 0px 1px 5px #fff6;
    transition: all 0.25s ease;
    box-shadow: 0 2px 8px #e7d6d637;
    letter-spacing: 2px;
    cursor: pointer;
  }
  .btn-register:hover, .btn-register:focus {
    background: linear-gradient(89deg,#ff6ecd 50%, #fed200 100%);
    color: #fff;
    transform: scale(1.05) rotate(2.3deg);
    text-shadow: 0px 2px 12px #ffdedf;
    box-shadow: 0 7px 16px #e75aca6a;
    outline: none;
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
    transition: transform 0.4s ease;
  }
  .footer-logo img:hover {
    transform: rotate(-9deg) scale(1.1);
    box-shadow: 0 10px 30px #ffd700cc;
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

  /* Scroll-To-Top Button */
  #scrollUpBtn {
    position: fixed;
    right: 24px;
    bottom: 28px;
    z-index: 1100;
    background: linear-gradient(98deg, #e61db0 70%, #ffd700 100%);
    color: #fff;
    border-radius: 50%;
    width: 50px;
    height: 50px;
    font-size: 2.1rem;
    display: none;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    box-shadow: 0 6px 18px #f093fb87;
    transition: all 0.25s ease;
    user-select: none;
  }
  #scrollUpBtn:hover,
  #scrollUpBtn:focus {
    outline: none;
    background: linear-gradient(100deg, #ffd700 68%, #e61db0 100%);
    color: #e61db0;
    box-shadow: 0 12px 32px #f093fbde;
    transform: scale(1.2) rotate(-11deg);
  }

  /* Responsive Adjustments */
  @media (max-width: 900px) {
    .event-card {
      min-height: 400px;
    }
  }
  @media (max-width:700px) {
    .event-section-title {font-size: 1.65rem;}
    .navbar-brand img {width: 44px; height: 44px;}
    .college-title {font-size: 1.3rem;}
    .footer-logo img {width: 50px; height: 50px;}
    .footer-logo span {font-size: 1.0rem;}
    .footer-row {flex-direction: column; align-items: center; text-align: center;}
    .footer-contact, .footer-social {min-width: auto;}
    .footer-social .social-icons {justify-content: center;}
    .btn-register {font-size: 0.9rem;}
    .btn-logout {padding: 7px 20px; font-size: 0.92rem; margin-left: 10px;}
  }
</style>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
  // Show scroll-up button only when near page bottom
  $(window).on("scroll", function() {
    if ($(window).scrollTop() + $(window).height() >= $(document).height() - 100) {
      $("#scrollUpBtn").fadeIn();
    } else {
      $("#scrollUpBtn").fadeOut();
    }
  });
  $(function() {
    $("#scrollUpBtn").on("click", function() {
      $("html,body").animate({scrollTop: 0}, 600);
    });
  });

  // Smooth scroll for nav links with offset for navbar height
  $(document).ready(function() {
    $(".nav-link").on("click", function(event) {
      if (this.hash !== "") {
        event.preventDefault();
        var target = this.hash;
        $("html, body").animate({
          scrollTop: $(target).offset().top - 75
        }, 600);
      }
    });
  });
</script>

</head>
<body>
<%-- 
<%
  session = request.getSession(false);
  if (session == null || session.getAttribute("email") == null || session.getAttribute("role") == null) {
    response.sendRedirect("index.jsp");
    return;
  }
  int id = (int) session.getAttribute("id");
  String email = (String) session.getAttribute("email");
  String role = (String) session.getAttribute("role");
  String name = (String) session.getAttribute("name");
%>
<% 
  String message = request.getParameter("message");
  String error = request.getParameter("error");
  if (message != null) { 
%>
    <div class="alert alert-success alert-dismissible fade show mt-3" role="alert">
        <strong>Success!</strong> <%= message %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<% if (error != null) { %>
    <div class="alert alert-danger alert-dismissible fade show mt-3" role="alert">
        <strong>Error!</strong> <%= error %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<%
  // Consolidate result, message and error parameters
  String result = request.getParameter("result");
  String message = request.getParameter("message");
  String error = request.getParameter("error");

  boolean hasSuccess = false;
  String successMsg = null;

  if ("true".equals(result)) {
      hasSuccess = true;
      successMsg = "Event added successfully and mail sent to event coordinator.";
  } else if ("false".equals(result)) {
      error = "Failed to add event or send mail.";
  }

  // If explicit message parameter is present, it overrides successMsg
  if (message != null && !message.isEmpty()) {
      hasSuccess = true;
      successMsg = message;
  }

  // Now show alerts accordingly
  if (hasSuccess) {
%>
    <div class="alert alert-success alert-dismissible fade show mt-3" role="alert">
        <strong>Success!</strong> <%= successMsg %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<% if (error != null && !error.isEmpty()) { %>
    <div class="alert alert-danger alert-dismissible fade show mt-3" role="alert">
        <strong>Error!</strong> <%= error %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

 --%>
 <%
  session = request.getSession(false);
  if (session == null || session.getAttribute("email") == null || session.getAttribute("role") == null) {
    response.sendRedirect("index.jsp");
    return;
  }
  int id = (int) session.getAttribute("id");
  String email = (String) session.getAttribute("email");
  String role = (String) session.getAttribute("role");
  String name = (String) session.getAttribute("name");

  // Consolidate messages
  String result = request.getParameter("result");
  String message = request.getParameter("message");
  String error = request.getParameter("error");

  boolean hasSuccess = false;
  String successMsg = null;

  if ("true".equals(result)) {
      hasSuccess = true;
      successMsg = "Event added successfully and mail sent to event coordinator.";
  } else if ("false".equals(result)) {
      error = "Failed to add event or send mail.";
  }

  // If explicit message provided, override success message
  if (message != null && !message.isEmpty()) {
      hasSuccess = true;
      successMsg = message;
  }
%>

<% if (hasSuccess) { %>
    <div class="alert alert-success alert-dismissible fade show mt-3" role="alert">
        <strong>Success!</strong> <%= successMsg %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<% if (error != null && !error.isEmpty()) { %>
    <div class="alert alert-danger alert-dismissible fade show mt-3" role="alert">
        <strong>Error!</strong> <%= error %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>
 
<!-- Scroll to top button -->
<button id="scrollUpBtn" title="Scroll to top" aria-label="Scroll to top">
  <i class="fas fa-arrow-up" aria-hidden="true"></i>
</button>

<!-- Navbar -->
<nav class="navbar navbar-expand-md navbar-dark" aria-label="Primary Navigation">
  <div class="container">
    <a class="navbar-brand" href="dashboard.jsp" aria-label="SVPM's ITE Malegaon Home">
      <img src="image/SVPM_LOGO.png" alt="SVPM Logo" draggable="false" />
      <span class="college-title">SVPM's ITE Malegaon</span>
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain" aria-controls="navbarMain" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarMain">
      <ul class="navbar-nav ms-auto align-items-center">
        <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Events</a></li>
        <li class="nav-item"><a class="nav-link" href="about.jsp">About</a></li>
        <li class="nav-item"><a class="nav-link" href="contact.jsp">Contact</a></li>
        <li class="nav-item"><a class="nav-link" href="rules.jsp">Rules & FAQ</a></li>
        <% if ("student".equalsIgnoreCase(role)) { %>
        <li class="nav-item"><a class="nav-link" href="ProfileServlet">Profile</a></li>
        <% } %>

        <li class="nav-item">
          <a class="btn btn-logout" href="logout.jsp" role="button" aria-label="Logout">
            Logout
          </a>
        </li>
      </ul>
    </div>
  </div>
</nav>

<!-- Main content -->
<main class="container-fluid">
    <%-- <% if ("eventmanager".equalsIgnoreCase(role)) { %>
    <a href="EventRegistration.jsp" class="btn btn-register mb-3 d-inline-block">Add Event</a>
  <% } %>
  <% if ("student".equalsIgnoreCase(role)) { %>
    <a href="StudentRegisteredEventDisplay.jsp" class="btn btn-register mb-3 d-inline-block">Registered Event</a>
  <% } %> --%>
  <% if ("eventmanager".equalsIgnoreCase(role)) { %>
	    <a href="RoleRedirect" class="btn btn-register mb-3 d-inline-block">Add Event</a>
	<% } %>
	<% if ("student".equalsIgnoreCase(role)) { %>
	    <a href="RoleRedirect" class="btn btn-register mb-3 d-inline-block">Registered Event</a>
	<% } %>

  

  <div class="event-section-title" id="events">Upcoming Events (10 - 18 Feb 2026)</div>
  <div class="row events-row justify-content-center">
    <%
    List<Integer> registeredEventIds = Controller.getRegisteredEventIdsForStudent(id);
    request.setAttribute("registeredEventIds", registeredEventIds);

      List<EventBean> events = Controller.fetchAllEvents();
      for (int i = 0; i < events.size(); i++) {
        EventBean e = events.get(i);
        
    %>
    <div class="col-lg-4 col-md-6 col-sm-12 d-flex align-items-stretch" style="--i:<%= i %>;">
      <div class="card event-card event-colors-<%= (i % 7) %> shadow">
        <img class="event-img" src="uploads/<%= e.getImage() %>" alt="<%= e.getEname() %> Image"
          onerror="this.onerror=null;this.src='https://source.unsplash.com/400x250/?event,college';"
          draggable="false" />
        <div class="event-content">
          <div>
            <div class="event-title"><%= e.getEname() %></div>
            <div class="event-date">⏰ <%= e.getDate() %></div>
            <div class="event-description"><%= e.getQuote() %></div>
          </div>
          <% if (e.getPrize() != null && !e.getPrize().isEmpty()) { %>
            <div class="event-rewards">🏆 <%= e.getPrize() %></div>
          <% } %>
		
		<% if ("student".equalsIgnoreCase(role)) { 
		     boolean registered = registeredEventIds.contains(e.getEid());
		%>
		    <% if (!registered) { %>
		      <a href="PEventRegister?eid=<%= e.getEid() %>">
		        <button class="btn btn-register mt-2" aria-label="Register or login to participate in <%= e.getEname() %>">Register to Participate</button>
		      </a>
		    <% } else { %>
		      <button class="btn btn-register mt-2 btn-secondary" disabled aria-label="Already registered for <%= e.getEname() %>">
		        Already Registered
		      </button>
		     <%}} %>
		<% if ("eventmanager".equalsIgnoreCase(role)) { %>
		
		  <a href="EventParticipants?eid=<%= e.getEid() %>" class="btn btn-register mt-2" aria-label="See participants of <%= e.getEname() %>">
		    See Participant List
		  </a>
		
		  <form action="DeleteEventServlet" method="get" style="display:inline-block; margin-left: 10px;">
		      <input type="hidden" name="action" value="requestOtp" />
		      <input type="hidden" name="eid" value="<%= e.getEid() %>" />
		      <button type="submit" class="btn btn-warning mt-2" title="Request OTP to delete event">
		          Request OTP to Delete
		      </button>
		  </form>
		
		  <form action="DeleteEventServlet" method="get" style="display:inline-block; margin-left: 10px;">
		      <input type="hidden" name="eid" value="<%= e.getEid() %>" />
		      <input type="text" name="otp" placeholder="Enter OTP" required="" style="width: 140px; padding: 6px 8px;" aria-label="Enter OTP for deleting event"/>
		      <button type="submit" class="btn btn-danger mt-2" aria-label="Delete event <%= e.getEname() %>">
		          Delete Event
		      </button>
		  </form>
		
		<% } %>
		     
		          
        </div>
      </div>
    </div>
    <% } %>
  </div>
</main>

<!-- Footer -->
<footer role="contentinfo">
  <div class="footer-row">
    <div class="footer-logo" aria-label="SVPM Logo and Institute name">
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
    <div class="footer-social" aria-label="Social media links">
      <h5>Follow Us</h5>
      <div class="social-icons">
        <a href="https://www.facebook.com/" target="_blank" rel="noopener noreferrer" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
        <a href="https://x.com/" target="_blank" rel="noopener noreferrer" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
        <a href="https://www.instagram.com/ujwalbhalgat_09/" target="_blank" rel="noopener noreferrer" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
        <a href="https://www.linkedin.com/feed/" target="_blank" rel="noopener noreferrer" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
        <a href="https://www.youtube.com/" target="_blank" rel="noopener noreferrer" aria-label="YouTube"><i class="fab fa-youtube"></i></a>
      </div>
    </div>
  </div>
  <div class="footer-end" aria-live="polite" aria-atomic="true">
    &copy; 2025-2026 SVPM's ITE Malegaon | All rights reserved &mdash; Designed with ❤️ by College IT Team
  </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
