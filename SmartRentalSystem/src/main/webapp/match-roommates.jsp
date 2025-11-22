<%@ page import="java.util.*" %>
<%@ page import="com.rentalsystem.model.*" %>
<%@ page import="com.rentalsystem.dao.*" %>

<%@ include file="header.jsp" %>

<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null || !"tenant".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    PreferencesDAO prefDao = new PreferencesDAO();
    UserDAO userDao = new UserDAO();

    Preferences myPref = prefDao.getPreferences(currentUser.getId());

    if (myPref == null) {
        out.println("<h3 class='text-center text-white mt-5'>You have not saved preferences yet!</h3>");
        return;
    }

    List<User> allUsers = userDao.getAllUsers();

    class MatchResult {
        User user;
        int percentage;
    }

    List<MatchResult> matchList = new ArrayList<>();

    for (User u : allUsers) {

        if (u.getId() == currentUser.getId()) continue;
        if (!"tenant".equals(u.getRole())) continue;

        Preferences p = prefDao.getPreferences(u.getId());
        if (p == null) continue;

        int total = 6;
        int match = 0;

        if (myPref.getCleanliness() == p.getCleanliness()) match++;
        if (myPref.getWakeupTime().equalsIgnoreCase(p.getWakeupTime())) match++;
        if (myPref.getFoodType().equalsIgnoreCase(p.getFoodType())) match++;
        if (myPref.isSmoking() == p.isSmoking()) match++;
        if (myPref.isDrinking() == p.isDrinking()) match++;
        if (myPref.getPersonality().equalsIgnoreCase(p.getPersonality())) match++;

        int percentage = (match * 100) / total;

        MatchResult m = new MatchResult();
        m.user = u;
        m.percentage = percentage;

        matchList.add(m);
    }

    matchList.sort((a, b) -> b.percentage - a.percentage);
%>

<style>
    /* Animated Background */
    .match-bg {
        min-height: 100vh;
        padding: 50px 0;
        background: linear-gradient(135deg, #0f172a, #1e3a8a, #3b82f6, #60a5fa);
        background-size: 400% 400%;
        animation: bgAnimation 10s ease infinite;
    }

    @keyframes bgAnimation {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    /* Glass Container */
    .match-glass {
        padding: 35px;
        background: rgba(255,255,255,0.13);
        backdrop-filter: blur(14px);
        border-radius: 18px;
        border: 1px solid rgba(255,255,255,0.25);
        box-shadow: 0 25px 60px rgba(0,0,0,0.35);
        animation: fadeIn .7s ease-out;
    }

    /* Floating Cards */
    .match-card {
        background: rgba(255,255,255,0.14);
        backdrop-filter: blur(12px);
        border-radius: 16px;
        padding: 25px;
        border: 1px solid rgba(255,255,255,0.25);
        color: white;
        box-shadow: 0 15px 40px rgba(0,0,0,0.25);
        animation: floatCard 3s infinite ease-in-out, fadeIn .7s ease-out;
    }

    .match-card:hover {
        transform: translateY(-6px);
        transition: .25s;
    }

    @keyframes floatCard {
        0% { transform: translateY(0); }
        50% { transform: translateY(-10px); }
        100% { transform: translateY(0); }
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(15px); }
        to   { opacity: 1; transform: translateY(0); }
    }

    /* Buttons */
    .btn-modern {
        background: #2563eb;
        color: white;
        font-weight: 600;
        height: 45px;
        border-radius: 10px;
        border: none;
        transition: .25s;
    }

    .btn-modern:hover {
        background: #1d4ed8;
        transform: translateY(-2px);
        box-shadow: 0 6px 18px rgba(0,0,0,0.25);
    }

    .match-title {
        color: white;
        font-weight: 700;
        margin-bottom: 25px;
        text-align: center;
    }
</style>

<div class="match-bg">

    <div class="container match-glass">

        <h2 class="match-title">Your Roommate Matches</h2>

        <% if (matchList.isEmpty()) { %>

            <div class="alert alert-warning text-center fw-bold">
                No matching users found.
            </div>

        <% } else { %>

            <div class="row">

                <% for (MatchResult m : matchList) { %>

                    <div class="col-md-4 mb-4">
                        <div class="match-card">

                            <h4 class="fw-bold"><%= m.user.getName() %></h4>

                            <p>Email: <%= m.user.getEmail() %></p>
                            <p>Phone: <%= m.user.getPhone() %></p>

                            <h5 class="text-warning fw-bold">
                                Match Score: <%= m.percentage %>%
                            </h5>

                            <a href="mailto:<%= m.user.getEmail() %>" 
                               class="btn-modern w-100 mt-2">
                                Contact
                            </a>

                        </div>
                    </div>

                <% } %>

            </div>

        <% } %>

        <a href="tenant-dashboard.jsp" class="btn-modern w-100 mt-4" 
           style="background:#475569;">
            Back to Dashboard
        </a>

    </div>

</div>

<%@ include file="footer.jsp" %>
