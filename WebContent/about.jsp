<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Session check (optional for About page — remove if public)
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
<title>About Us | SVPM's ITE Malegaon Events</title>

<!-- Bootstrap, Font Awesome, Google Fonts -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&family=Quicksand:wght@400;600;700&family=Poppins:wght@400;700&display=swap" rel="stylesheet"/>

<style>
/* Reuse same styles from Events page header/footer for consistency */
body {
    font-family: 'Quicksand', 'Poppins', Arial, sans-serif;
    background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%) fixed;
    background-image: radial-gradient(circle at 60% 90%, #ffd70030 10%, transparent 65%),
                      radial-gradient(circle at 10% 20%, #6cd5ff25 14%, transparent 75%),
                      radial-gradient(circle at 85% 5%, #ffabe6 22%, transparent 65%);
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}
/* Header/Navbar */
.navbar {
    background: linear-gradient(90deg, #023063 80%, #e740c9 100%);
    box-shadow: 0 2px 14px rgba(30,1,50,0.10);
    font-family: 'Luckiest Guy', 'Poppins', cursive;
}
.navbar-brand img {
    width: 52px; height: 52px; margin-right: 15px;
    border-radius: 10px; box-shadow: 0 2px 8px #ffe0fa;
    border: 2.5px solid #ffd70099;
}
.college-title {
    font-size: 1.6rem; color: #ffd700;
    letter-spacing: 1.4px;
    text-shadow: 0 2px 12px #1672b566;
}
.navbar-nav .nav-link {
    color: #fff !important;
    font-weight: 600;
    padding: 6px 14px;
    border-radius: 15px;
    transition: all 0.3s ease;
}
.navbar-nav .nav-link:hover {
    color: #ffd700 !important;
    background: #ffffff20;
    transform: scale(1.08);
}
.btn-logout {
    background: linear-gradient(99deg, #ff7bba, #ffd700 94%);
    border-radius: 31px; font-weight: 700; border: none; 
    color: #023063; padding: 8px 26px; margin-left: 18px;
    transition: all 0.3s ease;
}
.btn-logout:hover {
    background: linear-gradient(89deg, #e706c4, #ffd700 100%);
    color: #fff; transform: scale(1.05);
}
/* About Page Content */
.container.about-content {
    max-width: 900px;
    background: rgba(255,255,255,0.95);
    padding: 2.8rem 2rem;
    margin: 3rem auto;
    border-radius: 18px;
    box-shadow: 0 14px 32px rgba(95,13,111,0.16);
}
.container.about-content h1 {
    font-family: 'Luckiest Guy', cursive;
    font-size: 2.6rem; color: #e61db0;
    text-align: center;
    text-shadow: 0 4px 14px #ffd7004a;
    margin-bottom: 1.6rem;
}
.container.about-content h2 {
    margin-top: 1.7rem;
    color: #5633d9;
}
.container.about-content p, .container.about-content li {
    font-size: 1.1rem; line-height: 1.6;
}
/* Footer */
footer {
    background: linear-gradient(70deg, #023063 67%, #f236be 100%);
    color: #fff; border-top: 5px dashed #ffd70090;
    box-shadow: 0 -2px 14px #e55ab733;
    padding: 28px 20px 20px 20px;
}
.footer-row {
    max-width: 1100px;
    margin: 0 auto; display: flex; flex-wrap: wrap;
    justify-content: space-between; align-items: center;
}
.footer-logo img {
    width: 60px; height: 60px; border-radius: 12px;
    border: 2.3px solid #ffd700c7;
}
.footer-logo span { font-family: 'Luckiest Guy', cursive; color: #ffd700; font-size: 1.3rem;}
.social-icons a {
    color: #ffd700; font-size: 2rem;
    border-radius: 50%; padding: 7px 14px;
    border: 1.5px dashed #ffd70067;
    transition: 0.3s;
}
.social-icons a:hover { background: #e61db0; color: #fff; border-color: #ffd700;}
.footer-end { text-align: center; margin-top: 20px; font-size: 0.95rem; opacity: 0.82;}
</style>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
// Scroll To Top
$(window).on("scroll", function() {
  if ($(window).scrollTop() > 200) { $("#scrollUpBtn").fadeIn(); } else { $("#scrollUpBtn").fadeOut(); }
});
$(function() {
  $("#scrollUpBtn").on("click", function() { $("html,body").animate({scrollTop: 0}, 600); });
});
</script>
</head>
<body>

<!-- Scroll to Top -->
<button id="scrollUpBtn" style="display:none; position:fixed;right:24px;bottom:28px;background:linear-gradient(98deg,#e61db0 70%,#ffd700 100%);color:#fff;border-radius:50%;width:50px;height:50px;font-size:2rem;border:none;">
  ↑
</button>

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

<!-- About Content -->
<div class="container about-content">
  <h1>About SVPM's ITE Malegaon Events</h1>
  <p>Welcome to the official event portal of <span style="color:#fd32b2;font-weight:600;">SVPM's Institute of Technology & Engineering, Malegaon</span>. Our college is proud to host an exciting range of cultural, technical, and sports activities every year designed to bring students together, hone their talents, and celebrate the spirit of innovation and creativity.</p>
  <p>Our event management system allows students and staff to register online, streamline entries, and participate in numerous engaging competitions ranging from solo dance and singing to robotics and hackathon.</p>
  <h2>Our Vision</h2>
  <p>To foster a vibrant campus culture where students discover and showcase their artistic, technical, and leadership talents in a safe, inclusive, and exciting environment.</p>
  <h2>Why Participate?</h2>
  <ul>
    <li>Enhance your creative and technical skills</li>
    <li>Network with peers, mentors, and industry professionals</li>
    <li>Win exciting prizes, certificates, and internship opportunities</li>
    <li>Experience the spirit and joy of campus life</li>
  </ul>
  <h2>Contact Us</h2>
  <p>If you have any questions about the events or need support, please visit the <a href="contact.jsp">Contact Us</a> page or reach out to the Student Activity Cell, SVPM’s ITE.</p>
</div>

<!-- Footer -->
<footer>
  <div class="footer-row">
    <div class="footer-logo">
      <img src="image/SVPM_LOGO.png" alt="SVPM Logo"/>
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
        <a href="https://www.facebook.com/" target="_blank" rel="noopener noreferrer" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
        <a href="https://x.com/" target="_blank" rel="noopener noreferrer" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
        <a href="https://www.instagram.com/ujwalbhalgat_09/" target="_blank" rel="noopener noreferrer" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
        <a href="https://www.linkedin.com/feed/" target="_blank" rel="noopener noreferrer" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
        <a href="https://www.youtube.com/" target="_blank" rel="noopener noreferrer" aria-label="YouTube"><i class="fab fa-youtube"></i></a>
      </div>
    </div>
  </div>
  <div class="footer-end">
    &copy; 2025-2026 SVPM's ITE Malegaon | Designed with ❤️ by College IT Team
  </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
