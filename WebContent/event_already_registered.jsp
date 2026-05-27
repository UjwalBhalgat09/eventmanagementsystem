<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <title>Already Registered</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="bg-light">

<div class="container d-flex justify-content-center align-items-center vh-100">
    <div class="card shadow-lg p-4 text-center" style="max-width: 500px; border-radius: 15px;">
        <div class="card-body">
            <img src="https://cdn-icons-png.flaticon.com/512/190/190406.png" 
                 alt="Warning" width="80" class="mb-3"/>
            <h3 class="text-danger fw-bold">Already Registered</h3>
            <p class="text-muted">
                You have already registered for this event.  
                Please check your <a href="student_events.jsp" class="fw-semibold">My Events</a> page for details.
            </p>
            <div class="mt-4">
                <a href="dashboard.jsp" class="btn btn-primary me-2">Go to Dashboard</a>
                <a href="events.jsp" class="btn btn-outline-secondary">Browse Events</a>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
