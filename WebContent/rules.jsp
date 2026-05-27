<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Optional session check if you want to restrict
    session = request.getSession(false);
    String role = null;
    if (session != null) {
        role = (String) session.getAttribute("role");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<title>Rules & FAQ | SVPM's ITE Malegaon Events</title>

<!-- Bootstrap, Font Awesome, Google Fonts -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet"/>

<style>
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
}

/* Navbar */
.navbar {
  background: linear-gradient(90deg, #023063 80%, #e740c9 100%);
  font-family: 'Luckiest Guy', cursive;
}
.navbar-brand img {
  width: 52px; height: 52px; margin-right: 12px;
  border-radius: 10px;
  border: 2.5px solid #ffd70099;
  box-shadow: 0 2px 8px #ffe0fa;
}
.college-title { font-size: 1.5rem; color: #ffd700; letter-spacing: 1.2px; }
.navbar-nav .nav-link {
  color: #fff !important; font-weight: 600; padding: 6px 14px; border-radius: 15px;
}
.navbar-nav .nav-link:hover { color: #ffd700 !important; background: #ffffff20; }
.btn-logout {
  background: linear-gradient(99deg, #ff7bba, #ffd700 94%);
  border-radius: 31px; font-weight: 700; padding: 7px 20px; color: #023063; border: none;
}
.btn-logout:hover { background: linear-gradient(89deg, #e706c4, #ffd700 100%); color: #fff; }

/* Rules container */
.rules-container {
  max-width: 900px;
  background: rgba(255,255,255,0.95);
  padding: 2.8rem 2rem;
  margin: 3rem auto;
  border-radius: 18px;
  box-shadow: 0 14px 32px rgba(95,13,111,0.16);
}
.rules-container h1 {
  font-family: 'Luckiest Guy', cursive;
  font-size: 2.8rem;
  color: #e61db0;
  text-align: center;
  margin-bottom: 1.6rem;
  text-shadow: 0 4px 14px #ffd7004a;
}
.rules-container h2 { color: #fd32b2; margin-top: 2rem; margin-bottom: 0.9rem; }
.rules-container h3 { color: #5633d9; margin-top: 1.2rem; }
.rules-container ul { color: #444; font-size: 1.1rem; padding-left: 1.2rem; }
.rules-container ul li { margin-bottom: 0.7rem; line-height: 1.5; }
.rules-container .note { font-style: italic; margin-top: 1rem; color: #666; }

/* Footer */
footer {
  background: linear-gradient(70deg, #023063 67%, #f236be 100%);
  color: #fff;
  padding: 28px 20px 20px;
  border-top: 5px dashed #ffd70090;
}
.footer-row {
  max-width: 1100px; margin: 0 auto;
  display: flex; flex-wrap: wrap;
  justify-content: space-between; align-items: center; gap: 20px;
}
.footer-logo { display: flex; align-items: center; gap: 10px; }
.footer-logo img {
  width: 60px; height: 60px; border-radius: 12px;
  border: 2.3px solid #ffd700c7;
}
.footer-logo span { font-family: 'Luckiest Guy', cursive; color: #ffd700; font-size: 1.3rem; }
.social-icons a {
  color: #ffd700; font-size: 2rem; padding: 7px 14px;
  border-radius: 50%; border: 1.5px dashed #ffd70067;
}
.social-icons a:hover { background: #e61db0; color: #fff; }
.footer-end { text-align: center; margin-top: 15px; opacity: 0.82; }

/* Scroll-to-top */
#scrollUpBtn {
  position: fixed; right: 24px; bottom: 28px; z-index: 1100;
  background: linear-gradient(98deg, #e61db0 70%, #ffd700 100%);
  color: #fff; border-radius: 50%; width: 50px; height: 50px; font-size: 2rem;
  display: none; align-items: center; justify-content: center; border: none;
}
#scrollUpBtn:hover {
  background: linear-gradient(100deg,#ffd700 68%, #e61db0 100%); color: #e61db0;
}
</style>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
$(window).on("scroll", function() {
  if ($(window).scrollTop() > 250) { $("#scrollUpBtn").fadeIn(); } else { $("#scrollUpBtn").fadeOut(); }
});
$(function(){ $("#scrollUpBtn").click(function(){ $("html,body").animate({scrollTop:0}, 600); }); });
</script>
</head>
<body>

<!-- Scroll Up -->
<button id="scrollUpBtn" title="Scroll to top">↑</button>

<!-- Navbar -->
<nav class="navbar navbar-expand-md navbar-dark" aria-label="Primary Navigation">
  <div class="container">
    <a class="navbar-brand" href="home.jsp" aria-label="SVPM's ITE Malegaon Home">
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

<!-- Rules Content -->
<div class="container rules-container" id="rules">
  <h1>Rules & Frequently Asked Questions</h1>

  <h2>General Rules</h2>
  <ul>
    <li>All participants must be current students of SVPM's ITE Malegaon.</li>
    <li>Registration for each event is mandatory and must be done before the event day.</li>
    <li>Each participant can register for multiple events but must meet the eligibility criteria per event.</li>
    <li>Participants should carry their college ID on the day of the event for identity verification.</li>
    <li>Use of mobile phones and electronic devices during competitions is prohibited unless specified.</li>
    <li>Any form of misconduct or malpractice will lead to immediate disqualification.</li>
    <li>Decisions by the event judges and coordinators shall be final and binding.</li>
    <li>Participants must respect the time limits assigned for each event.</li>
    <li>All teams must register their team members at the time of registration; no substitutions allowed later.</li>
  </ul>

  <h2>Competition-Specific Rules</h2>

  <h3>Dance & Singing</h3>
  <ul>
    <li>Dance routines max 2 min (solo), 4 min (group).</li>
    <li>No offensive songs/moves; adhere to decorum.</li>
    <li>All performances must be prepared beforehand.</li>
  </ul>

  <h3>Technical Competitions</h3>
  <ul>
    <li>Teams: 4 (Robotics), 2–4 (Hackathon).</li>
    <li>Original work only; no unauthorized code.</li>
    <li>Must attend all checkpoints & presentations.</li>
  </ul>

  <h3>Sports & Games</h3>
  <ul>
    <li>Follow official rules of the respective games.</li>
    <li>Fair play and sportsmanship at all times.</li>
    <li>No cheating or disruptive behavior.</li>
  </ul>

  <h3>Creative Competitions</h3>
  <ul>
    <li>Entries must be original and within event timeframes.</li>
    <li>No unauthorized copyrighted content.</li>
    <li>Judged on creativity, technique, and theme.</li>
  </ul>

  <div class="note">
    <strong>Note:</strong> These rules may be updated before events; participants will be notified.
  </div>
</div>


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
