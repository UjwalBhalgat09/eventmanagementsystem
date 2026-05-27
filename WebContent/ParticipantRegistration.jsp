<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String eventName = request.getParameter("event") != null ? request.getParameter("event") : "Unknown Event";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Register | <%= eventName %></title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css?family=Quicksand:400,700|Poppins:400,700|Luckiest+Guy&display=swap" rel="stylesheet"/>
    <style>
        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(120deg, #231942 60%, #e940c9 100%) fixed;
            font-family: 'Quicksand', 'Poppins', Arial, sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .registration-card {
            border-radius: 28px;
            box-shadow: 0 10px 40px 0 rgba(60,9,108,0.22), 0 2px 8px rgba(36,0,77,0.13);
            border: none;
            overflow: hidden;
            max-width: 480px;
            margin:2rem auto;
        }
        .card-header {
            background: linear-gradient(90deg, #3c096c 80%, #e940c9 100%);
            font-family: 'Luckiest Guy', cursive;
            font-size: 1.8rem;
            letter-spacing: 1px;
            border-top-left-radius: 28px;
            border-top-right-radius: 28px;
            box-shadow: 0 3px 8px rgba(233,64,201,0.09);
        }
        .progress {
            height: 6px;
            border-radius: 3px;
            margin-bottom: 1rem;
        }
        .form-floating>.form-control, .form-floating>.form-select {
            border-radius: 12px;
            font-size: 1rem;
        }
        .form-label {
            font-weight: 600;
            color: #231942;
        }
        .btn-gradient {
            background: linear-gradient(90deg,#e940c9 50%,#3c096c 100%);
            color: #fff;
            border: none;
            font-family: 'Poppins', sans-serif;
            font-weight: bold;
            letter-spacing: .5px;
            font-size: 1.09rem;
            box-shadow: 0 5px 16px rgba(60,9,108,0.17);
            transition: background 0.3s, transform 0.15s;
        }
        .btn-gradient:hover, .btn-gradient:focus {
            background: linear-gradient(90deg,#3c096c 50%,#e940c9 100%);
            transform: translateY(-2px) scale(1.01);
        }
        .form-text, .alert {
            color: #7461a1 !important;
            font-size: 0.97rem;
        }
        .input-group-text {
            background-color: #e9dafc;
            font-weight: 600;
        }
        .bi {
            vertical-align: -.125em;
            margin-right: 6px;
        }
        @media (max-width: 700px) {
            .registration-card { max-width: 98vw; }
        }
    </style>
</head>
<body>
<div class="container my-5">
    <div class="registration-card shadow-lg">
        <div class="card-header text-white text-center py-3 position-relative">
            <span><i class="bi bi-stars"></i>&nbsp;Register for <%= request.getAttribute("ename")!=null?request.getAttribute("ename"):""%></span>
        </div>
        <div class="px-4 pt-4 pb-2">
            <!-- Decorative Progress Bar (static for example) -->
            <div class="progress mb-3">
                <div class="progress-bar bg-info" style="width: 95%;"></div>
            </div>
            <!-- Bootstrap Alert for info/tips -->
            <div class="alert alert-info mb-3" role="alert">
                <i class="bi bi-info-circle"></i>
                Please fill all required details and submit payment proof to confirm your registration!
            </div>
            <form action="PEventRegister" method="post" enctype="multipart/form-data">
                <%
                Integer id = (Integer) session.getAttribute("id");
                if (id == null) {
                    response.sendRedirect("index.jsp"); // or handle it properly
                    return;
                }
				  String name = (String) session.getAttribute("name");
				  String email = (String) session.getAttribute("email");
				 
				%>	
				
				
				<input type="hidden" name="eid" value="<%= request.getParameter("eid") != null ? request.getParameter("eid") : "" %>"/>
				<input type="hidden" name="id" value="<%= id %>"/> 
				<input type="hidden" name="qr" >
         
                <!-- Floating Label: Full Name -->
					<div class="form-floating mb-3">
					    <input type="text" name="name" class="form-control" id="studentName" placeholder="Full Name" value="<%= name %>" required />
					    <label for="studentName"><i class="bi bi-person"></i>Full Name</label>
					</div>		
					
					<!-- Floating Label: Email -->
					<div class="form-floating mb-3">
					    <input type="email" name="email" class="form-control" id="email"
					           placeholder="Email Address" value="<%= email %>" required />
					    <label for="email"><i class="bi bi-envelope"></i>Email Address</label>
					</div>
                <!-- Mobile with Input Group -->
                <div class="mb-3">
                    <div class="input-group input-group-lg">
                        <span class="input-group-text"><i class="bi bi-phone"></i>+91</span>
                        <input type="tel" name="mobile" class="form-control" id="mobile" placeholder="Mobile Number" pattern="[0-9]{10}" required />
                    </div>
                    <div class="form-text">10-digit mobile (no country code needed)</div>
                </div>
                <div class="text-center my-3">
					    <img src="image/gpay.jpg" height="200" width="300" 
					         class="img-fluid rounded shadow-sm" 
					         alt="Payment QR Code">
					</div>
                <!-- Transaction ID with Input Group -->
                <div class="mb-3">
                    <div class="input-group input-group-lg">
                        <span class="input-group-text"><i class="bi bi-receipt"></i></span>
                        <input type="text" name="tid" class="form-control" id="transactionId" placeholder="Transaction ID" required />
                    </div>
                </div>
                <!-- Payment Screenshot -->
                <div class="mb-3">
                    <label for="paymentss" class="form-label"><i class="bi bi-upload"></i>Upload Payment Screenshot</label>
                    <input type="file" name="paymentss" id="paymentScreenshot" class="form-control" accept="image/*" required />
                    <div class="form-text">Accepted: .jpg, .jpeg, .png (Max ~2MB)</div>
                </div>
                <!-- Floating Label: Notes -->
                <div class="form-floating mb-3">
                    <textarea name="review" id="additionalNotes" class="form-control" placeholder="Write any notes..." rows="3" style="min-height:70px;"></textarea>
                    <label for="additionalNotes"><i class="bi bi-pencil"></i>Additional Notes</label>
                </div>
                <button type="submit" class="btn btn-gradient w-100 py-2 mt-2"><i class="bi bi-check-circle"></i>Submit Registration</button>
            </form>
        </div>
    </div>
</div>
<!-- Bootstrap JS (Optional, for some components) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
