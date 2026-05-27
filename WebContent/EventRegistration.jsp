<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Register | Awesome Event</title>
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
            color: #fff;
            text-align: center;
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
    <div class="card registration-card shadow-lg">
        <div class="card-header">
            <i class="bi bi-calendar2-check"></i>
            Event Registration
        </div>
        <div class="card-body p-4">
        	<form autocomplete="off" method="post" action="eventRegister" enctype="multipart/form-data">
                <div class="mb-3">
                    <label for="ename" class="form-label"><i class="bi bi-type"></i> Event Name</label>
                    <input type="text" class="form-control" id="ename" name="ename" required placeholder="Awesome Event 2024">
                </div>
                
                
               
                <div class="mb-3">
                    <label for="date" class="form-label"><i class="bi bi-calendar-heart"></i> Event Date</label>
                    <input type="text" class="form-control" id="date" name="date" required placeholder="Event Date to be displayed">
                </div>
                <div class="mb-3">
                    <label for="prize" class="form-label"><i class="bi bi-gift"></i> Prize Description</label>
                    <textarea class="form-control" id="prize" name="prize" rows="3" required placeholder="Describe the prizes for this event"></textarea>
                </div>
                
                <div class="mb-3">
			        <label for="image" class="form-label"><i class="bi bi-image"></i> Upload Event Image</label>
			        <input type="file" class="form-control" id="image" name="image" accept="image/*" required>
			        <div class="form-text">Upload an image (JPG, PNG, etc.).</div>
			    </div>
                
                
                
               <!--  <div class="mb-3">
                    <label for="imagePath" class="form-label"><i class="bi bi-image"></i> Image Path</label>
                    <input type="text" class="form-control" id="imagePath" name="image" placeholder="Enter image path or URL">
                    <div class="form-text">Provide a path or URL to the event image, poster, or logo.</div>
                </div> -->
                
                
                <div class="mb-3">
                    <label for="quote" class="form-label"><i class="bi bi-chat-quote"></i> Event Quote / Tagline</label>
                    <input type="text" class="form-control" id="quote" name="quote" maxlength="100" placeholder="E.g. 'Unleash your potential!'">
                    <div class="form-text">Add an inspiring quote or a tagline for your event (optional).</div>
                </div>
                <button type="submit" class="btn btn-gradient w-100">
                    <i class="bi bi-rocket-takeoff-fill"></i>
                    Register Event
                </button>
            </form>
        </div>
    </div>
</body>
</html>
