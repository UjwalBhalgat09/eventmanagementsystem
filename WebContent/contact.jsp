<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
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
<title>Contact Us | SVPM's ITE Malegaon Events</title>

<!-- Bootstrap, Font Awesome, Google Fonts -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet"/>

<style>
/* Body & BG */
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
.college-title {
  font-size: 1.5rem; color: #ffd700; letter-spacing: 1.2px;
}
.navbar-nav .nav-link {
  color: #fff !important;
  font-weight: 600;
  padding: 6px 14px;
  border-radius: 15px;
}
.navbar-nav .nav-link:hover {
  color: #ffd700 !important;
  background: #ffffff20;
}
.btn-logout {
  background: linear-gradient(99deg, #ff7bba, #ffd700 94%);
  border-radius: 31px;
  font-weight: 700;
  color: #023063;
  padding: 7px 20px;
  border: none;
}
.btn-logout:hover {
  background: linear-gradient(89deg, #e706c4, #ffd700 100%);
  color: #fff;
}

/* Contact Container */
.contact-box {
  max-width: 700px;
  background: rgba(255,255,255,0.95);
  padding: 2.5rem 2rem;
  margin: 3rem auto;
  border-radius: 18px;
  box-shadow: 0 14px 32px rgba(95,13,111,0.16);
}
.contact-box h1 {
  font-family: 'Luckiest Guy', cursive;
  font-size: 2.4rem;
  color: #e61db0;
  text-align: center;
  margin-bottom: 1.8rem;
  text-shadow: 0 4px 14px #ffd7004a;
}
.form-label {
  font-weight: 600;
  color: #4a4a7c;
  text-align: left;
  display: block;
}
.form-control {
  border-radius: 14px;
  border: 1.5px solid #f23da822;
  padding: 0.6rem 1rem;
  font-family: 'Quicksand', sans-serif;
  box-shadow: inset 0 1px 5px #ff8aec33;
}
.form-control:focus {
  border-color: #fd32b2;
  box-shadow: 0 0 9px 1px #fb1aaa99;
}
.btn-submit {
  background: linear-gradient(90deg, #fd32b2, #ffd700 90%);
  border: none;
  color: #003e61;
  font-family: 'Luckiest Guy', cursive;
  font-size: 1.15rem;
  font-weight: 700;
  padding: 10px 0;
  border-radius: 24px !important;
  width: 100%;
  margin-top: 1.5rem;
  text-shadow: 0px 1px 4px #fff6;
  cursor: pointer;
  box-shadow: 0 5px 18px #e959c978;
}
.btn-submit:hover {
  background: linear-gradient(90deg, #ff6ecd, #fed200 100%);
  color: #fff;
}
.info-section {
  margin-top: 1.8rem;
  font-size: 1.05rem;
  color: #3b3b5f;
}
.info-section strong {
  color: #fd32b2;
}

/* Footer */
footer {
  background: linear-gradient(70deg, #023063 67%, #f236be 100%);
  color: #fff;
  padding: 28px 20px 20px;
  border-top: 5px dashed #ffd70090;
}
.footer-row {
  max-width: 1100px;
  margin: 0 auto;
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  align-items: center;
}
.footer-logo {
  display: flex; align-items: center; gap: 10px;
}
.footer-logo img {
  width: 60px; height: 60px;
  border-radius: 12px;
  border: 2.3px solid #ffd700c7;
}
.footer-logo span {
  font-family: 'Luckiest Guy', cursive;
  color: #ffd700;
  font-size: 1.3rem;
}
.social-icons a {
  color: #ffd700;
  font-size: 2rem;
  padding: 7px 14px;
  border-radius: 50%;
  border: 1.5px dashed #ffd70067;
}
.social-icons a:hover {
  background: #e61db0;
  color: #fff;
}
.footer-end {
  text-align: center;
  margin-top: 15px;
  opacity: 0.82;
}
</style>
</head>
<body>

<!-- Navbar -->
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
<!-- Contact Form -->
<div class="contact-box">
  <h1>Contact Us</h1>
  <form action="/submitContact" method="post" novalidate>
    <div class="mb-3">
      <label for="name" class="form-label">Your Name</label>
      <input type="text" class="form-control" id="name" name="name" required/>
    </div>
    <div class="mb-3">
      <label for="email" class="form-label">Your Email</label>
      <input type="email" class="form-control" id="email" name="email" required/>
    </div>
    <div class="mb-3">
      <label for="subject" class="form-label">Subject</label>
      <input type="text" class="form-control" id="subject" name="subject" required/>
    </div>
    <div class="mb-3">
      <label for="message" class="form-label">Message</label>
      <textarea class="form-control" id="message" name="message" rows="5" required></textarea>
    </div>
    <button type="submit" class="btn-submit">Send Message</button>
  </form>

  <div class="info-section">
    <p><strong>SVPM's Institute of Technology & Engineering</strong><br/>Near Main Bus Stand, Malegaon<br/>Maharashtra, India - 423203</p>
    <p><strong>Phone:</strong> +91 12345 67890<br/>
       <strong>Email:</strong> info@svpmite.ac.in</p>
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
