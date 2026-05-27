<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <title>My Registered Events | SVPM's ITE Malegaon</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Luckiest+Guy&family=Quicksand:wght@400;600;700&family=Poppins:wght@400;700&display=swap" rel="stylesheet"/>
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/tsparticles@3.2.2/tsparticles.bundle.min.js"></script>
  <style>
    body { font-family: 'Quicksand','Poppins',Arial,sans-serif;
      background: linear-gradient(120deg,#f0f4ff 70%,#fdecff 100%) fixed;
      background-image: radial-gradient(circle at 60% 90%, #ffd70030 10%, transparent 65%),radial-gradient(circle at 10% 20%, #6cd5ff25 14%, transparent 75%),radial-gradient(circle at 85% 5%, #ffabe6 22%, transparent 65%);
      min-height:100vh; margin:0; padding:0;
    }
    #particles{position:fixed;inset:0;z-index:0;pointer-events:none;}
    .reg-events-title{
      font-family:'Luckiest Guy',cursive; color:#e61db0; font-size:2rem; text-shadow:1px 4px 7px #ffd70057;
      margin:2.2rem 0 1.5rem 0; text-align:center;
      filter: drop-shadow(3px 2px 0 #fff6);
    }
    .reg-events-list{max-width:1180px;margin:0 auto;}
    .event-card{border-radius:23px;box-shadow:0 8px 38px 0 rgba(95,13,111,.13);overflow:hidden;margin-bottom:1.9rem;border:0;min-height:170px;transition:all .22s;}
    .event-colors-0{background:linear-gradient(125deg,#fff6d1 74%,#beedff 100%);}
    .event-colors-1{background:linear-gradient(130deg,#ffe2f7 60%,#cafff8 100%);}
    .event-colors-2{background:linear-gradient(135deg,#d1fdff 60%,#ffeab3 100%);}
    .event-colors-3{background:linear-gradient(120deg,#ffe5dd 60%,#deccff 100%);}
    .event-colors-4{background:linear-gradient(120deg,#eafaff 77%,#ffd7f7 100%);}
    .event-img{width:100%;max-width:150px;height:110px;margin-right:1.2rem;border-radius:19px;object-fit:cover;box-shadow:0 2px 9px #eee8;}
    .event-detail{flex:1;}
    .event-title{font-family:'Luckiest Guy',cursive;font-size:1.19rem;color:#5633d9;text-shadow:0 2px 6px #fff9;letter-spacing:1.1px;}
    .event-date{font-family:'Poppins',Arial,sans-serif;color:#145122;font-size:1.01rem;font-weight:600;}
    .event-status-badge{background:#23cba7;color:#fff;font-size:.97rem; border-radius:1rem; padding:0.15rem 1.1rem; margin-top:.37rem; font-family:'Poppins',sans-serif;}
    .btn-ticket{background:linear-gradient(90deg,#fd32b2,#ffd700 90%);color:#003e61;font-family:'Luckiest Guy',cursive;font-weight:700;border:none;border-radius:19px;margin-top:.62rem;padding:.48rem 1.12rem;font-size:1.01rem;text-shadow:0px 1px 4px #fff6;}
    .btn-ticket:hover{background:linear-gradient(89deg,#ff6ecd 50%, #fed200 100%);color:#fff;}
    .event-card-wrapper{display:flex;align-items:center;}
    @media (max-width:700px){
      .event-card-wrapper{flex-direction:column;align-items:stretch;}
      .event-img{margin-right:0;margin-bottom:0.7rem;}
    }
  </style>
  <script>
    $(function(){
      tsParticles.load('particles', {
        fullScreen:{enable:false}, background:{color:{value:"transparent"}},fpsLimit:60,
        particles:{color:{value:["#ffd700","#e61db0","#199ded"]},links:{enable:true,color:"#e61db077",opacity:.3,distance:120},move:{enable:true,speed:1},number:{value:40,density:{enable:true,area:900}},opacity:{value:.5},shape:{type:"circle"},size:{value:3,random:true}}, detectRetina:true
      });
    });
  </script>
</head>
<body>
<div id="particles"></div>
<div class="reg-events-title">My Registered Events</div>
<div class="container reg-events-list">
  <div class="row">
    <%-- Demo registered events: in future, replace with backend-driven loop --%>
    <div class="col-lg-6 col-md-12 mb-4">
      <div class="card event-card event-colors-0 shadow">
        <div class="card-body event-card-wrapper">
          <img src="images/solodance.jpeg" class="event-img" alt="Solo Dance"/>
          <div class="event-detail">
            <div class="event-title">Solo Dance</div>
            <div class="event-date">Date: 10 Feb 2026</div>
            <div class="event-status-badge">Registered</div>
            <button class="btn btn-ticket mt-2"><i class="fa fa-ticket-alt me-1"></i> View Ticket</button>
          </div>
        </div>
      </div>
    </div>
    <div class="col-lg-6 col-md-12 mb-4">
      <div class="card event-card event-colors-1 shadow">
        <div class="card-body event-card-wrapper">
          <img src="images/photography.jpeg" class="event-img" alt="Photography"/>
          <div class="event-detail">
            <div class="event-title">Photography</div>
            <div class="event-date">Date: 13 Feb 2026</div>
            <div class="event-status-badge bg-success">Registered</div>
            <button class="btn btn-ticket mt-2"><i class="fa fa-ticket-alt me-1"></i> View Ticket</button>
          </div>
        </div>
      </div>
    </div>
    <!-- Add more registered events as needed -->
  </div>
  <div class="text-center text-muted mt-5" style="font-size:1.07rem;">
    Not seeing your event? Register from the events page!
  </div>
</div>
</body>
</html>
