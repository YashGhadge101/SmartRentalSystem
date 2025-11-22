<%@ include file="header.jsp" %>

<style>
    /* HERO Section Glass Effect + Animation */
    .hero-glass {
        background: rgba(255,255,255,0.12);
        backdrop-filter: blur(14px);
        border-radius: 0 0 25px 25px;
        padding: 60px 20px;
        box-shadow: 0 10px 35px rgba(0,0,0,0.35);
        animation: fadeIn .8s ease-out;
        color: white;
    }

    /* Floating Feature Cards */
    .room-card {
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(10px);
        border-radius: 16px;
        border: 1px solid rgba(255,255,255,0.25);
        box-shadow: 0 15px 35px rgba(0,0,0,0.25);
        color: white;
        animation: floatCard 3s infinite ease-in-out;
    }

    @keyframes floatCard {
        0% { transform: translateY(0); }
        50% { transform: translateY(-12px); }
        100% { transform: translateY(0); }
    }

    .room-card:hover {
        transform: translateY(-6px);
        transition: 0.3s;
        box-shadow: 0 18px 45px rgba(0,0,0,0.35);
    }

    /* Section Titles */
    h2, h3, h4 {
        color: white;
        font-weight: 700;
    }

    /* CTA Buttons */
    .btn-modern {
        padding: 14px 30px;
        font-size: 17px;
        font-weight: 600;
        border-radius: 10px;
        transition: .25s;
    }

    .btn-modern:hover {
        transform: translateY(-2px);
        box-shadow: 0 10px 25px rgba(0,0,0,0.25);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(15px); }
        to   { opacity: 1; transform: translateY(0); }
    }
</style>

<!-- HERO SECTION -->
<div class="container-fluid hero-glass">
    <div class="text-center">
        <h1 class="fw-bold">Find Your Perfect Room & Roommate</h1>

        <p class="mt-3" style="font-size: 18px;">
            Smart Rental System with AI-style Roommate Matching
        </p>

        <a href="search-room.jsp" class="btn btn-warning btn-modern mt-4">
            Start Searching
        </a>
    </div>
</div>

<!-- FEATURE SECTION -->
<div class="container mt-5">

    <h2 class="text-center mb-4">Why Choose Us?</h2>

    <div class="row text-center">

        <!-- FEATURE CARD 1 -->
        <div class="col-md-4 mb-4">
            <div class="room-card p-4">
                <h4>Room Search</h4>
                <p>Find verified rooms based on budget, location, and type.</p>
            </div>
        </div>

        <!-- FEATURE CARD 2 -->
        <div class="col-md-4 mb-4">
            <div class="room-card p-4">
                <h4>Owner Listings</h4>
                <p>Owners can easily list their rooms with full details.</p>
            </div>
        </div>

        <!-- FEATURE CARD 3 -->
        <div class="col-md-4 mb-4">
            <div class="room-card p-4">
                <h4>Roommate Matching</h4>
                <p>AI-style matching based on habits and lifestyle preferences.</p>
            </div>
        </div>

    </div>
</div>

<!-- CALL TO ACTION -->
<div class="container text-center mt-5 mb-5">

    <h3 class="fw-bold">Ready to Find Your Next Home?</h3>
    <p class="mt-2" style="color:white;">Login or Register to get started.</p>

    <a href="login.jsp" class="btn btn-primary btn-modern mt-2">Login</a>
    <a href="register.jsp" class="btn btn-success btn-modern mt-2">Register</a>

</div>

<%@ include file="footer.jsp" %>
