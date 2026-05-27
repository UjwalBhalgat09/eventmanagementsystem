<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Registration Successful</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Quicksand&family=Poppins:wght@400;700&display=swap');

        body {
            margin: 0;
            height: 100vh;
            font-family: 'Quicksand', 'Poppins', Arial, sans-serif;
            background: linear-gradient(120deg, #f0f4ff 70%, #fdecff 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            color: #023063;
        }

        .message-box {
            background: white;
            border-radius: 16px;
            box-shadow: 0 12px 40px rgba(95, 13, 111, 0.15);
            padding: 40px 50px;
            max-width: 420px;
            text-align: center;
            animation: popIn 0.8s ease forwards;
            position: relative;
        }

        @keyframes popIn {
            0% {
                opacity: 0;
                transform: scale(0.85);
            }
            100% {
                opacity: 1;
                transform: scale(1);
            }
        }

        .icon-checkmark {
            font-size: 5rem;
            color: #e61db0;
            margin-bottom: 20px;
            animation: bounce 1.2s infinite;
        }

        @keyframes bounce {
            0%, 100% {
                transform: translateY(0);
            }
            50% {
                transform: translateY(-15px);
            }
        }

        h1 {
            font-weight: 700;
            font-size: 1.9rem;
            margin: 15px 0 10px;
            color: #5633d9;
            font-family: 'Poppins', Arial, sans-serif;
        }

        p {
            font-size: 1.15rem;
            margin: 12px 0 25px;
            color: #31206a;
            font-weight: 600;
        }

        .event-name {
            color: #ffd700;
            font-weight: 900;
            font-family: 'Luckiest Guy', cursive;
            font-size: 1.5rem;
            display: inline-block;
            padding: 4px 14px;
            background: #e61db0;
            border-radius: 24px;
            box-shadow: 0 4px 14px #ff90ec40;
            text-shadow: 0 1px 2px #680042;
            user-select: none;
        }

        .redirect-msg {
            font-size: 1rem;
            color: #777;
            font-style: italic;
        }

        /* Loading spinner */
        .spinner {
            margin: 20px auto 0;
            width: 40px;
            height: 40px;
            border: 5px solid #ffd700;
            border-top: 5px solid #e61db0;
            border-radius: 50%;
            animation: spin 0.8s linear infinite;
        }

        @keyframes spin {
            0% {transform: rotate(0deg);}
            100% {transform: rotate(360deg);}
        }

        /* Responsive */
        @media(max-width: 480px) {
            .message-box {
                padding: 30px 20px;
                max-width: 90vw;
            }
            h1 {
                font-size: 1.6rem;
            }
            .event-name {
                font-size: 1.3rem;
                padding: 3px 10px;
            }
        }
    </style>
    <script>
        // Redirect after 4 seconds
        setTimeout(function () {
            window.location.href = 'dashboard.jsp';
        }, 4000);
    </script>
</head>
<body>
    <div class="message-box" role="alert" aria-live="assertive" aria-atomic="true">
        <div class="icon-checkmark" aria-hidden="true">&#10004;</div>
        <h1>Registration Successful!</h1>
        <p>You have successfully registered for the event</p>
        <div class="event-name" tabindex="0"><%= request.getAttribute("eventName") %></div>
        <p class="redirect-msg">Redirecting to dashboard shortly...</p>
        <div class="spinner" aria-hidden="true"></div>
    </div>
</body>
</html>
