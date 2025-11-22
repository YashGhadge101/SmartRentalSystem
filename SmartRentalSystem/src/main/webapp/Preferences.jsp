<%@ page import="com.rentalsystem.model.User" %>

<%@ include file="header.jsp" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"tenant".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<style>
    /* Animated Background */
    .pref-bg {
        min-height: 100vh;
        padding: 40px 0;
        background: linear-gradient(135deg, #0f172a, #1e40af, #3b82f6, #60a5fa);
        background-size: 400% 400%;
        animation: bgShift 10s ease infinite;
    }

    @keyframes bgShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    /* Glass Card */
    .pref-card {
        max-width: 650px;
        margin: auto;
        background: rgba(255,255,255,0.15);
        padding: 35px;
        border-radius: 18px;
        backdrop-filter: blur(14px);
        box-shadow: 0px 20px 45px rgba(0,0,0,0.35);
        border: 1px solid rgba(255,255,255,0.2);
        animation: fadeIn .7s ease-out;
        color: white;
    }

    /* Labels */
    label {
        font-weight: 600;
        color: #f1f5f9;
    }

    /* Inputs */
    .form-select, .form-control {
        border-radius: 10px;
        height: 48px;
        border: none;
        padding-left: 12px;
        font-weight: 500;
        background: rgba(255,255,255,0.8);
    }

    /* Buttons */
    .btn-save {
        background: #22c55e;
        border: none;
        height: 48px;
        font-weight: 700;
        border-radius: 10px;
        transition: .3s;
    }
    .btn-save:hover {
        background: #16a34a;
        transform: translateY(-2px);
    }

    .btn-back {
        background: #475569;
        border: none;
        height: 48px;
        border-radius: 10px;
        transition: .3s;
    }
    .btn-back:hover {
        background: #334155;
        transform: translateY(-2px);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(25px); }
        to   { opacity: 1; transform: translateY(0); }
    }
</style>

<div class="pref-bg">

    <div class="pref-card">

        <h2 class="text-center fw-bold mb-4">Roommate Preferences</h2>

        <form action="SavePreferencesServlet" method="post">

            <!-- CLEANLINESS -->
            <div class="mb-3">
                <label>Cleanliness Level</label>
                <select name="cleanliness" class="form-select" required>
                    <option value="1">Very Low</option>
                    <option value="2">Low</option>
                    <option value="3" selected>Medium</option>
                    <option value="4">High</option>
                    <option value="5">Very High</option>
                </select>
            </div>

            <!-- WAKEUP TIME -->
            <div class="mb-3">
                <label>Wakeup Time</label>
                <select name="wakeup_time" class="form-select" required>
                    <option value="Early">Early Morning</option>
                    <option value="Normal" selected>Normal</option>
                    <option value="Late">Late Morning</option>
                </select>
            </div>

            <!-- FOOD TYPE -->
            <div class="mb-3">
                <label>Food Preference</label>
                <select name="food_type" class="form-select" required>
                    <option value="veg">Vegetarian</option>
                    <option value="nonveg">Non-Vegetarian</option>
                </select>
            </div>

            <!-- SMOKING -->
            <div class="mb-3">
                <label>Smoking</label><br>
                <input type="checkbox" name="smoking"> I smoke
            </div>

            <!-- DRINKING -->
            <div class="mb-3">
                <label>Drinking</label><br>
                <input type="checkbox" name="drinking"> I drink
            </div>

            <!-- PERSONALITY -->
            <div class="mb-3">
                <label>Personality Type</label>
                <select name="personality" class="form-select" required>
                    <option value="introvert">Introvert</option>
                    <option value="extrovert">Extrovert</option>
                </select>
            </div>

            <button type="submit" class="btn btn-save w-100 mt-3">
                Save Preferences
            </button>

            <a href="tenant-home.jsp" class="btn btn-back w-100 mt-3 text-white">
                Back to Dashboard
            </a>

        </form>

    </div>

</div>

<%@ include file="footer.jsp" %>
