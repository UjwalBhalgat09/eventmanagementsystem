<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8" />
  <title>SVPM's ITE Malegaon - Login / Register</title>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
  <!-- Font Awesome for icons --> 	
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
  <!-- Google Fonts -->
  <link
    href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&family=Quicksand:wght@400;600;700&family=Poppins:wght@400;700&display=swap"
    rel="stylesheet" />
  <!-- jQuery -->
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
  <!-- Bootstrap JS Bundle -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <!-- Particles.js for background animation -->
  <script src="https://cdn.jsdelivr.net/npm/tsparticles@3.2.2/tsparticles.bundle.min.js"></script>

  <style>
    /* Background & body */
    body {
    
      font-family: 'Quicksand', 'Poppins', Arial, sans-serif;
      background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%) fixed;
      background-image:
        radial-gradient(circle at 60% 90%, #ffd70030 10%, transparent 65%),
        radial-gradient(circle at 10% 20%, #6cd5ff25 14%, transparent 75%),
        radial-gradient(circle at 85% 5%, #ffabe6 22%, transparent 65%);
      min-height: 100vh;
      margin: 0;
      padding: 0;
      user-select: none;
    }

    /* Particles background */
    #particles {
      position: fixed;
      inset: 0;
      z-index: 0;
      pointer-events: none;
    }

    /* Main container */
    .auth-container {
      max-width: 450px;
      background: rgba(255, 255, 255, 0.95);
      border-radius: 25px;
      box-shadow: 0 15px 38px rgba(95, 13, 111, 0.15);
      padding: 2.8rem 2.4rem 2rem;
      margin: 4rem auto 5rem auto;
      position: relative;
      z-index: 1;
    }

    /* Page title */
    .auth-title {
      font-family: 'Luckiest Guy', cursive;
      font-size: 2.3rem;
      color: #e61db0;
      text-align: center;
      margin-bottom: 1.8rem;
      letter-spacing: 2px;
      text-shadow: 0 4px 8px #ffd70045;
      user-select: text;
    }

    /* Tabs styling */
    .nav-tabs {
      border-bottom: none;
      justify-content: center;
      margin-bottom: 2rem;
    }

    .nav-tabs .nav-link {
      font-weight: 600;
      font-family: 'Poppins', Arial, sans-serif;
      padding: 0.6rem 1.3rem;
      font-size: 1.03rem;
      border-radius: 30px;
      margin: 0 10px;
      color: #023063;
      background: #ffd700aa;
      box-shadow: 0 3px 10px #ffd700bb;
      border: none;
      transition: background 0.25s ease, color 0.25s ease;
      user-select: none;
    }

    .nav-tabs .nav-link:hover {
      background: #ffc700;
      color: #001633;
    }

    .nav-tabs .nav-link.active {
      background: linear-gradient(90deg, #fd32b2, #ffd700 90%);
      color: #002e4f;
      box-shadow: 0 6px 18px #f63ed2cc;
    }

    /* Form inputs */
    .form-control {
      border-radius: 18px;
      border: 1.7px solid #f23da822;
      box-shadow: inset 0 1px 5px #ff8aec33;
      padding: 0.62rem 1.2rem;
      font-weight: 600;
      font-size: 1rem;
      transition: border-color 0.3s ease;
      font-family: 'Poppins', Arial, sans-serif;
    }

    .form-control:focus {
      border-color: #ff54aa;
      box-shadow: 0 0 9px 1px #fb1aaa99;
      outline: none;
    }

    /* Submit buttons */
    .btn-submit {
      font-family: 'Luckiest Guy', cursive;
      font-weight: 700;
      width: 100%;
      font-size: 1.15rem;
      padding: 12px 0;
      border-radius: 23px !important;
      background: linear-gradient(90deg, #fd32b2, #ffd700 90%);
      border: none;
      color: #003e61;
      text-shadow: 0px 1px 5px #fff6;
      cursor: pointer;
      box-shadow: 0 6px 18px #e959c978;
      transition: all 0.24s ease;
      user-select: none;
    }

    .btn-submit:hover,
    .btn-submit:focus {
      background: linear-gradient(90deg, #ff6ecd, #fed200 100%);
      color: #fff;
      box-shadow: 0 12px 28px #fd32b27f;
      transform: scale(1.03) rotate(1.5deg);
      outline: none;
    }

    /* Links */
    .form-text a {
      color: #e61db0;
      font-weight: 600;
      text-decoration: none;
      transition: color 0.25s ease;
    }

    .form-text a:hover,
    .form-text a:focus {
      color: #fd32b2;
      text-decoration: underline;
    }

    /* Error messages */
    .error-msg {
      color: #dc3545;
      font-weight: 600;
      font-size: 0.91rem;
      margin-top: 6px;
      font-family: 'Poppins', sans-serif;
      user-select: text;
    }
  </style>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
  <script>
$(document).ready(function () {
  // Switch tabs
  $('#toRegisterTab').click(function (e) {
    e.preventDefault();
    let triggerEl = document.querySelector('#register-tab');
    let tab = new bootstrap.Tab(triggerEl);
    tab.show();
  });
  $('#toLoginTab').click(function (e) {
    e.preventDefault();
    let triggerEl = document.querySelector('#login-tab');
    let tab = new bootstrap.Tab(triggerEl);
    tab.show();
  });

  // Regex patterns
  const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  const namePattern = /^[A-Za-z\s]+$/;
  const passwordPattern = /^(?=.[a-z])(?=.[A-Z])(?=.\d)(?=.[@$!%?&])[A-Za-z\d@$!%?&]{6,}$/;

  // Form validation
  $('form').on('submit', function (e) {
    let isValid = true;
    let formAction = $(this).attr('action');

    // Common required check
    $(this).find('input[required]').each(function () {
      if (!this.value.trim()) {
        isValid = false;
        $(this).addClass('is-invalid').next('.invalid-feedback').text("This field is required");
      } else {
        $(this).removeClass('is-invalid');
      }
    });

    // Login validation
    if (formAction === 'login') {
      let email = $('#loginEmail').val().trim();
      let password = $('#loginPassword').val().trim();

      if (!emailPattern.test(email)) {
        isValid = false;
        $('#loginEmail').addClass('is-invalid').next('.invalid-feedback').text("Invalid email format");
      }
      if (!passwordPattern.test(password)) {
        isValid = false;
        $('#loginPassword').addClass('is-invalid').next('.invalid-feedback').text("Password must contain at least 6 characters, including uppercase, lowercase, number, and special character");
      }
    }

    // Register validation
    if (formAction === 'Register') {
      let name = $('#registerName').val().trim();
      let email = $('#registerEmail').val().trim();
      let pass = $('#registerPassword').val().trim();
      let confPass = $('#registerConfirmPassword').val().trim();

      if (!namePattern.test(name)) {
        isValid = false;
        $('#registerName').addClass('is-invalid').next('.invalid-feedback').text("Name must contain only letters and spaces");
      }
      if (!emailPattern.test(email)) {
        isValid = false;
        $('#registerEmail').addClass('is-invalid').next('.invalid-feedback').text("Invalid email format");
      }

      // Duplicate email check via AJAX
      if (emailPattern.test(email)) {
        $.ajax({
          url: 'CheckEmailServlet',
          type: 'POST',
          data: { email: email },
          async: false,
          success: function (res) {
            if (res.trim() === 'exists') {
              isValid = false;
              $('#registerEmail').addClass('is-invalid').next('.invalid-feedback').text("Email already registered");
            }
          }
        });
      }

      if (!passwordPattern.test(pass)) {
        isValid = false;
        $('#registerPassword').addClass('is-invalid').next('.invalid-feedback').text("Password must contain at least 6 characters, including uppercase, lowercase, number, and special character");
      }
      if (pass !== confPass) {
        isValid = false;
        $('#registerConfirmPassword').addClass('is-invalid').next('.invalid-feedback').text("Passwords do not match");
      }
    }

    if (!isValid) {
      e.preventDefault();
    }
  });
});

$(document).ready(function(){
    $("#email").on("blur", function(){
        let email = $(this).val().trim();
        if(email.length > 0){
            $.ajax({
                url: "CheckEmailServlet",
                type: "GET",
                data: { email: email },
                success: function(response){
                    if(response.trim() === "exists"){
                        $("#emailStatus").text("Email already registered");
                    } else {
                        $("#emailStatus").text("");
                    }
                }
            });
        }
    });
});


</script>
</head>

<body>
  <!-- Particles animated background container -->
  <div id="particles"></div>

  <div class="auth-container shadow-lg">
    <h1 class="auth-title">SVPM's ITE Malegaon</h1>

    <!-- Nav tabs -->
    <ul class="nav nav-tabs mb-4 justify-content-center" id="authTab" role="tablist">
      <li class="nav-item" role="presentation">
        <button class="nav-link active" id="login-tab" data-bs-toggle="tab" data-bs-target="#login" type="button" role="tab"
          aria-controls="login" aria-selected="true">Login</button>
      </li>
      <li class="nav-item" role="presentation">
        <button class="nav-link" id="register-tab" data-bs-toggle="tab" data-bs-target="#register" type="button"
          role="tab" aria-controls="register" aria-selected="false">Register</button>
      </li>
    </ul>

    <!-- Tab panes -->
    <div class="tab-content" id="authTabContent">
	
	
	
      <!-- Login Form -->
			<div class="tab-pane fade show active" id="login" role="tabpanel" aria-labelledby="login-tab">
			  <form action="login" method="post" novalidate>
			    <!-- Login As -->
			    <div class="mb-3">
			      <label class="form-label fw-semibold">Login As</label><br />
			      <div class="form-check form-check-inline">
			        <input class="form-check-input" type="radio" name="role" id="studentLogin" value="student" checked>
			        <label class="form-check-label" for="studentLogin">Student</label>
			      </div>
			      <div class="form-check form-check-inline">
			        <input class="form-check-input" type="radio" name="role" id="managerLogin" value="eventmanager">
			        <label class="form-check-label" for="managerLogin">Event Manager</label>
			      </div>
		    </div>

		    <div class="mb-3">
			    <label for="email" class="form-label" >Email address</label>
			    <input type="email" class="form-control" id="email" name="email" placeholder="your.email@gmail.com" required>
			    <small id="emailStatus" class="text-danger"></small>
			</div>

    <div class="mb-3">
      <label for="loginPassword" class="form-label fw-semibold">Password</label>
      <input type="password" class="form-control" id="loginPassword" name="password" required placeholder="Enter your password" />
      <div class="invalid-feedback">Password is required.</div>
    </div>
    <button type="submit" class="btn btn-submit">Login</button>
    <div class="form-text mt-3 text-center">
      Don't have an account? <a href="#" id="toRegisterTab">Register here</a>
    </div>
  </form>
</div>


      <!-- Register Form -->
      <div class="tab-pane fade" id="register" role="tabpanel" aria-labelledby="register-tab">
        <form action="Register" method="post" novalidate>
          <div class="mb-3">
           <label class="form-label fw-semibold">Login As</label><br />
			      <div class="form-check form-check-inline">
			        <input class="form-check-input" type="radio" name="role" id="studentLogin" value="student" checked>
			        <label class="form-check-label" for="studentLogin">Student</label>
			      </div><br />
            <label for="registerName" class="form-label fw-semibold">Full Name</label>
            <input type="text" class="form-control" id="registerName" name="name" required placeholder="Your full name" />
            <div class="invalid-feedback">Please enter your full name.</div>
          </div>
          <div class="mb-3">
            <label for="registerEmail" class="form-label fw-semibold">Email address</label>
            <input type="email" class="form-control" id="registerEmail" name="email" required placeholder="your.email@example.com" />
            <div class="invalid-feedback">Please enter a valid email.</div>
          </div>
          <div class="mb-3">
            <label for="registerPassword" class="form-label fw-semibold">Password</label>
            <input type="password" class="form-control" id="registerPassword" name="password" required placeholder="Create a password" />
            <div class="invalid-feedback">Password is required (min 6 characters recommended).</div>
          </div>
          <div class="mb-3">
            <label for="registerConfirmPassword" class="form-label fw-semibold">Confirm Password</label>
            <input type="password" class="form-control" id="registerConfirmPassword" name="cpassword" required placeholder="Confirm your password" />
            <div class="invalid-feedback">Passwords must match.</div>
          </div>
          <button type="submit" class="btn btn-submit">Register</button>
          <div class="form-text mt-3 text-center">
            Already have an account? <a href="index.jsp" id="toLoginTab">Login here</a>
          </div>
        </form>
      </div>
    </div>
  </div>

  <script>
    // Switch tabs on "register here" / "login here" links
    $(document).ready(function () {
      $('#toRegisterTab').click(function (e) {
        e.preventDefault();
        let triggerEl = document.querySelector('#register-tab');
        let tab = new bootstrap.Tab(triggerEl);
        tab.show();
      });
      $('#toLoginTab').click(function (e) {
        e.preventDefault();
        let triggerEl = document.querySelector('#login-tab');
        let tab = new bootstrap.Tab(triggerEl);
        tab.show();
        
        
      });

      // Basic client-side validation support using bootstrap validation classes
      $('form').on('submit', function (e) {
        let isValid = true;
        $(this).find('input[required]').each(function () {
          if (!this.value.trim()) {
            isValid = false;
            $(this).addClass('is-invalid');
          } else {
            $(this).removeClass('is-invalid');
          }
        });

        // Custom password match check for register form
        if ($(this).attr('id') === 'register') {
          const pass = $('#registerPassword').val();
          const confPass = $('#registerConfirmPassword').val();
          if (pass !== confPass || !pass) {
            isValid = false;
            $('#registerConfirmPassword').addClass('is-invalid');
          } else {
            $('#registerConfirmPassword').removeClass('is-invalid');
          }
        }

        if (!isValid) {
          e.preventDefault();
        }
      });
    });
    $('form').on('submit', function (e) {
    	  let isValid = true;

    	  // Check all required fields
    	  $(this).find('input[required]').each(function () {
    	    if (!this.value.trim()) {
    	      isValid = false;
    	      $(this).addClass('is-invalid');
    	    } else {
    	      $(this).removeClass('is-invalid');
    	    }
    	  });

    	  // Check if it's the Register form
    	  if ($(this).attr('action') === 'Register') {
    	    const pass = $('#registerPassword').val();
    	    const confPass = $('#registerConfirmPassword').val();

    	    if (pass !== confPass || pass.length < 6) {
    	      isValid = false;

    	      // Add invalid class
    	      $('#registerPassword').addClass('is-invalid');
    	      $('#registerConfirmPassword').addClass('is-invalid');

    	      // Clear only the password fields
    	      $('#registerPassword').val('');
    	      $('#registerConfirmPassword').val('');
    	    } else {
    	      $('#registerPassword').removeClass('is-invalid');
    	      $('#registerConfirmPassword').removeClass('is-invalid');
    	    }
    	  }

    	  // Stop submission if invalid
    	  if (!isValid) {
    	    e.preventDefault();
    	  }
    	});

  </script>
</body>

</html>