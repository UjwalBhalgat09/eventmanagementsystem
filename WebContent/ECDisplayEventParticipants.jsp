<%@page import="com.bean.ParticipantBean"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.bean.StudentBean" %> 
<%@ page import="com.controller.Controller" %> 
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<title>Student List</title>


<!-- Bootstrap, Font Awesome, Google Fonts -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&family=Quicksand:wght@400;600;700&family=Poppins:wght@400;700&display=swap" rel="stylesheet"/>

<style>
/* ===== Your Provided Styles ===== */
body {
  font-family: 'Quicksand', 'Poppins', Arial, sans-serif;
  background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%) fixed;
  background-image: radial-gradient(circle at 60% 90%, #ffd70030 10%, transparent 65%),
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
  display:flex; align-items:center;
}
.navbar-brand img {
  width: 52px; height: 52px; margin-right: 15px; border-radius: 10px;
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
  color:#fff!important;
  font-family:'Poppins',Arial,sans-serif;
  font-weight:600;
  margin-left:10px;
  padding:6px 14px;
  border-radius:15px;
  transition:all 0.3s ease;
}
.navbar-nav .nav-link:hover,
.navbar-nav .nav-link:focus {
  color:#ffd700!important;
  background:#e61db021;
  box-shadow:0 2px 10px #ffd70055;
  transform:scale(1.1);
  outline:none;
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

/* ===== Table Styling ===== */
.student-table {
  background: rgba(255,255,255,0.85);
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 6px 20px rgba(0,0,0,0.1);
}
.student-table th {
  background: linear-gradient(90deg,#023063 80%, #e740c9 100%);
  color: #fff;
  font-weight: 700;
  font-size: 1rem;
  padding: 12px;
  text-align: center;
}
.student-table td {
  padding: 10px;
  text-align: center;
  font-size: 0.96rem;
  color: #333;
}
.student-table tr:hover {
  background: rgba(230,29,176,0.1);
  transition: background 0.3s ease;
}
</style>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
// Scroll to Top Button Logic
$(window).on('scroll', function() {
  if ($(window).scrollTop() + $(window).height() >= $(document).height() - 100) {
    $('#scrollUpBtn').fadeIn();
  } else {
    $('#scrollUpBtn').fadeOut();
  }
});
$(function() {
  $('#scrollUpBtn').on('click', function() {
    $('html,body').animate({scrollTop:0}, 600);
  });
});
</script>
</head>
<body>
<%
  // Session check
  session = request.getSession(false);
  if (session == null || session.getAttribute("email") == null) {
    response.sendRedirect("index.jsp");
    return;
  }
%>

<!-- Scroll Up Button -->
<button id="scrollUpBtn" title="Scroll to top" style="display:none;">
  <i class="fas fa-arrow-up"></i>
</button>

<!-- Navbar -->
<nav class="navbar navbar-expand-md navbar-dark">
  <div class="container">
    <a class="navbar-brand" href="dashboard.jsp">
      <img src="image/SVPM_LOGO.png" alt="SVPM Logo"/>
      <span class="college-title">SVPM's ITE Malegaon</span>
    </a>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto align-items-center">
        <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a></li>
        <li class="nav-item"><a class="btn btn-logout" href="logout.jsp">Logout</a></li>
      </ul>
    </div>
  </div>
</nav>


<a class="nav-item" href="QRAdminScanServlet?eid=<%= request.getParameter("eid") %>">
  <button class="btn btn-register mt-2">Scan Participants</button>
</a>

<%-- <a class="nav-item" href="QRAdminScanServlet?eid=<%= e.getEid() %>">
  <button class="btn btn-register mt-2">Scan Participants</button>
</a> --%>


<!-- Main Content -->
<main class="container-fluid">
  <h2 class="event-section-title mb-4">Registered Students</h2>
  <div class="table-responsive">
    <table class="table table-bordered student-table">
      <thead>
        <tr>
          <th>Student ID</th>
          <th>Name</th>
          <th>Email</th>
          <th>Mobile</th>
          <th>TID</th>
          <th>QR</th>
        </tr>
      </thead>
      <tbody>
			<%
			    List<ParticipantBean> students = (List<ParticipantBean>) request.getAttribute("students");
			    if (students != null && !students.isEmpty()) {
			        for (ParticipantBean s : students) {
			%>
				<tr>
				
				  <td><%= s.getId() %></td>
				  <td><%= s.getName() %></td>
				  <td><%= s.getEmail() %></td>
				  <td><%= s.getMobile() %></td>
				  <td><%= s.getTid() %></td>
				  <%-- <td><%= s.getQr()  %> </td> --%>
				  <td>
				    <img src="student_qr/<%= s.getQr() %>" 
				         alt="QR Code" 
				         width="120" height="120"
				         onerror="this.onerror=null;this.src='https://via.placeholder.com/120?text=QR+Code';" />
				</td>

				</tr>
				<%
				        }
				    } else {
				%>
				<tr>
				  <td colspan="5" class="text-center text-muted">No participants found for this event.</td>
				</tr>
			<% } %>
		</tbody>

    </table>
  </div>
</main>



</body>
</html>
