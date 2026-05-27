<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.bean.EventBean" %>
<%@ page import="com.controller.Controller" %>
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
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<title>My Registered Events | SVPM's ITE Malegaon</title>

<!-- Bootstrap, Fonts & Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&family=Quicksand:wght@400;600;700&display=swap" rel="stylesheet"/>

<style>
body {
  font-family: 'Quicksand', 'Poppins', Arial, sans-serif;
  background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%);
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

/* Navbar */
.navbar {
  background: linear-gradient(90deg, #023063, #e740c9);
  font-family: 'Luckiest Guy', cursive;
}
.navbar-brand img {
  height: 48px; width: 48px; border-radius: 50%; margin-right: 10px;
  border: 2px solid #ffd700aa; box-shadow: 0 2px 6px rgba(0,0,0,0.25);
}
.navbar-nav .nav-link {
  color: #fff !important; font-weight: 600; padding: 6px 12px; border-radius: 8px;
  transition: all 0.3s ease;
}
.navbar-nav .nav-link:hover { background: rgba(255,255,255,0.15); color: #ffd700 !important; transform: scale(1.05); }

/* Page Title */
.event-section-title {
  font-family: 'Luckiest Guy', cursive;
  font-size: 2rem;
  color: #e61db0;
  text-shadow: 1px 4px 3px #ffd70054;
  margin: 2rem 0 1rem;
  text-align: center;
}

/* Animations */
@keyframes fadeUp {
  from { opacity: 0; transform: translateY(30px); }
  to { opacity: 1; transform: translateY(0); }
}

/* Event Cards */
.event-card {
  border-radius: 15px;
  overflow: hidden;
  background: #fff;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  box-shadow: 0 6px 20px rgba(0,0,0,0.07);
  opacity: 0;
}
.event-card.visible {
  animation: fadeUp 0.6s ease forwards;
}
.event-card:hover {
  transform: translateY(-6px) scale(1.02);
  box-shadow: 0 12px 30px rgba(0,0,0,0.15);
}
.event-img {
  height: 180px; object-fit: cover; width: 100%;
}
.event-title {
  font-size: 1.2rem; font-weight: bold; color: #5633d9; margin: 0;
  transition: color 0.3s ease;
}
.event-card:hover .event-title { color: #e61db0; }
.event-date { color: #145122; font-weight: 600; }
.event-description {
  font-size: 0.95rem; color: #333;
  background: rgba(255,255,255,0.7);
  padding: 8px; border-left: 5px solid #e61db0; border-radius: 6px;
}
.event-rewards { color: #fc9003; font-weight: 600; }

/* Registered Button */
.btn-registered {
  font-family: 'Luckiest Guy', cursive;
  font-size: 1rem;
  background: linear-gradient(90deg,#1ece80 50%,#ffe57f 100%);
  border: none; color: #003e61; border-radius: 25px; padding: 6px 14px;
  transition: 0.3s all;
}
.btn-registered:hover {
  background: linear-gradient(89deg,#22b68a 50%, #fed200 100%);
  color: #fff;
  transform: scale(1.05);
}

/* Empty State */
.empty-msg {
  font-size: 1.2rem;
  background: #fff7f7;
  border-left: 5px solid #e61db0;
  padding: 1rem;
  border-radius: 8px;
  text-align: center;
  font-weight: 600;
  color: #a70043;
  max-width: 440px;
  margin: 2rem auto;
}

/* Footer */
footer {
  background: linear-gradient(90deg, #e61db0, #5633d9);
  color: #fff; margin-top: auto;
  padding: 2rem 1rem 1rem; text-align: center;
}
footer .social-icons a {
  color: #fff; margin: 0 8px; font-size: 1.3rem; transition: transform 0.3s ease, color 0.3s ease;
}
footer .social-icons a:hover { color: #ffd700; transform: scale(1.15) rotate(-5deg); }
.footer-end {
  margin-top: 1rem;
  font-size: 0.85rem;
  border-top: 1px solid rgba(255,255,255,0.3);
  padding-top: 10px;
}

/* Responsive */
@media (max-width: 768px) { .event-img { height: 140px; } }
</style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-md navbar-dark sticky-top">
  <div class="container">
    <a class="navbar-brand" href="home.jsp"><img src="images/SVPM LOGO.jpg" alt="Logo"/><span>SVPM's ITE Malegaon</span></a>
    <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#menu"><span class="navbar-toggler-icon"></span></button>
    <div class="collapse navbar-collapse" id="menu">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Events</a></li>
        <li class="nav-item"><a class="nav-link active" href="#myEvents">My Events</a></li>
        <li class="nav-item"><a class="nav-link" href="profile.jsp">Profile</a></li>
        <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- MAIN -->
<main class="container" id="myEvents">
  <div class="text-center my-4">
    <h2 style="font-family: 'Luckiest Guy', cursive; color:#5633d9;">Welcome, <%= name %> 👋</h2>
  </div>
  <div class="event-section-title">🎉 Your Registered Events 🎉</div>
  <div class="row g-4 justify-content-center">
    <%
      List<EventBean> myEvents = Controller.fetchStudnetEvents(id);
      if(myEvents == null || myEvents.isEmpty()) {
    %>
      <div class="empty-msg">You have not registered for any event yet.
      <a href="dashboard.jsp"><button class="btn btn-registered mt-auto">Click Here to register</button></a></div>
      
      
      
      
    <%
      } else {
        for (EventBean e : myEvents) {
    %>
      <div class="col-lg-4 col-md-6 col-sm-12">
        <div class="card event-card h-100">
          <img class="event-img" src="uploads/<%= e.getImage() %>"
            alt="<%= e.getEname() %>"
            onerror="this.onerror=null;this.src='https://source.unsplash.com/400x250/?event,college';"/>
          <div class="card-body d-flex flex-column">
            <div class="event-title"><%= e.getEname() %></div>
            <div class="event-date">⏰ <%= e.getDate() %></div>
            <p class="event-description flex-grow-1"><%= e.getQuote() %></p>
            <% if (e.getPrize() != null && !e.getPrize().isEmpty()) { %>
              <p class="event-rewards">🏆 <%= e.getPrize() %></p>
            <% } %>
            <button class="btn btn-registered mt-auto" disabled>Registered</button>
          </div>
        </div>
      </div>
    <%
        }
      }
    %>
  </div>
</main>

<!-- FOOTER -->
<footer>
  <h5>Contact Us</h5>
  <p>SVPM's Institute of Technology & Engineering, Malegaon<br>Main Bus Stand, Malegaon<br>Maharashtra, India - 423203<br>Phone: +91 12345 67890<br>Email: info@svpmite.ac.in</p>
  <div class="social-icons">
    <a href="#"><i class="fab fa-facebook-f"></i></a>
    <a href="#"><i class="fab fa-twitter"></i></a>
    <a href="#"><i class="fab fa-instagram"></i></a>
    <a href="#"><i class="fab fa-linkedin-in"></i></a>
    <a href="#"><i class="fab fa-youtube"></i></a>
  </div>
  <div class="footer-end">&copy; 2025-2026 SVPM's ITE Malegaon | Designed with ❤️ by College IT Team</div>
</footer>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
// Intersection Observer for card animation
document.addEventListener("DOMContentLoaded", function(){
  const cards = document.querySelectorAll(".event-card");
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if(entry.isIntersecting) { entry.target.classList.add("visible"); }
    });
  }, { threshold: 0.15 });
  cards.forEach(card => observer.observe(card));
});
</script>
</body>
</html>
