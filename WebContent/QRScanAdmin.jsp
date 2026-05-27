<%@page import="java.util.List"%>
<%@page import="com.bean.ParticipantBean"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<title>QR Code Scanner - Participants</title>

<!-- Bootstrap, Font Awesome -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>

<!-- QR Scanner Library -->
<script src="https://unpkg.com/html5-qrcode"></script>

<style>
body {
  font-family: 'Poppins', Arial, sans-serif;
  background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%) fixed;
  min-height: 100vh;
  margin: 0;
  display: flex;
  flex-direction: column;
}
main.container {
  padding: 2rem;
}
#reader {
  width: 100%;
  max-width: 420px;
  margin: auto;
  border: 3px solid #023063;
  border-radius: 12px;
  box-shadow: 0 6px 20px rgba(0,0,0,0.15);
}
.result-card {
  margin-top: 2rem;
  padding: 1.5rem;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 6px 20px rgba(0,0,0,0.15);
  text-align: center;
}
.result-card h4 {
  font-weight: bold;
  color: #023063;
}
</style>
</head>
<body>
<%
  // Session check
  session = request.getSession(false);
  if (session == null || session.getAttribute("email") == null) {
    response.sendRedirect("index.jsp");
    return;
  }
  List<ParticipantBean> students = (List<ParticipantBean>) request.getAttribute("students");
%>

<nav class="navbar navbar-expand-md navbar-dark" style="background:linear-gradient(90deg, #023063 80%, #e740c9 100%);">
  <div class="container">
    <a class="navbar-brand" href="dashboard.jsp">
      <i class="fas fa-qrcode me-2"></i> QR Code Scanner
    </a>
    
    <a class="btn btn-warning" href="EventParticipants?eid=<%= request.getAttribute("eid") %>">Back to List</a>
  </div>
</nav>

<main class="container">
  <h2 class="text-center mb-4">Scan Student QR Code</h2>
  <div id="reader"></div>

  <!-- Result Card -->
  <div id="result" class="result-card d-none">
    <h4>Participant Details</h4>
    <p><strong>ID:</strong> <span id="sid"></span></p>
    <p><strong>Name:</strong> <span id="sname"></span></p>
    <p><strong>Email:</strong> <span id="semail"></span></p>
    <p><strong>Mobile:</strong> <span id="smobile"></span></p>
    <p><strong>TID:</strong> <span id="stid"></span></p>
    
  </div>
</main>

<script>
// Load participants from JSP into JS
const participants = [
  <% if (students != null) {
       for (ParticipantBean s : students) { %>
    {
        id: "<%= s.getId() %>",
      name: "<%= s.getName() %>",
      email: "<%= s.getEmail() %>",
      mobile: "<%= s.getMobile() %>",
      tid: "<%= s.getTid() %>",
      qr: "<%= s.getQr() %>"
    },
  <% }} %>
];

// Initialize QR Scanner
function onScanSuccess(decodedText) {
  console.log("Scanned: ", decodedText);
  const found = participants.find(p => p.qr === decodedText);
  if(found){
    document.getElementById("result").classList.remove("d-none");
    document.getElementById("sid").textContent = found.id;
    document.getElementById("sname").textContent = found.name;
    document.getElementById("semail").textContent = found.email;
    document.getElementById("smobile").textContent = found.mobile;
    document.getElementById("stid").textContent = found.tid;
  } else {
    alert("Participant not found for scanned QR!");
  }
}

const html5QrCode = new Html5Qrcode("reader");

Html5Qrcode.getCameras().then(devices => {
  if (devices && devices.length) {
    // Pick back camera if available, else first one
    const cameraId = devices.length > 1 ? devices[1].id : devices[0].id;
    html5QrCode.start(
      cameraId,
      { fps: 10, qrbox: 250 },
      onScanSuccess
    ).catch(err => {
      console.error("Unable to start scanning.", err);
      alert("Error accessing camera: " + err);
    });
  } else {
    alert("No cameras found on this device!");
  }
}).catch(err => {
  console.error("Error getting cameras", err);
  alert("Camera access denied or not available.");
});

</script>

</body>
</html>
