<%@ include file="header.jsp" %>
<%@ page import="com.rentalsystem.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !user.getRole().equals("tenant")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Roommate Preferences</title>

    <style>
        /* Animated Background */
        .pref-bg {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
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

        /* Glassmorphic Card */
        .pref-card {
            width: 480px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(14px);
            border-radius: 18px;
            padding: 35px;
            border: 1px solid rgba(255,255,255,0.25);
            box-shadow: 0px 20px 45px rgba(0,0,0,0.35);
            animation: fadeIn .7s ease-out;
            color: white;
        }

        h2 {
            font-weight: 700;
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            font-weight: 600;
            color: #f1f5f9;
        }

        .form-control,
        .form-select {
            background: rgba(255,255,255,0.92);
            border: none;
            border-radius: 10px;
            height: 48px;
            margin-bottom: 18px;
        }

        /* Checkbox label spacing */
        .check-row {
            margin-bottom: 18px;
        }

        /* Submit Button */
        .btn-save {
            background-color: #22c55e;
            height: 48px;
            border: none;
            border-radius: 10px;
            font-size: 17px;
            font-weight: 700;
            width: 100%;
            transition: 0.3s;
        }

        .btn-save:hover {
            background-color: #15803d;
            transform: translateY(-2px);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>

<div class="pref-bg">

    <div class="pref-card">

        <h2>Roommate Preferences</h2>

        <form action="SavePreferencesServlet" method="post">

            <label>Cleanliness (1–5)</label>
            <input type="number" name="cleanliness" min="1" max="5"
                   class="form-control" required>

            <label>Wake-up Time</label>
            <input type="text" name="wakeup_time"
                   placeholder="6AM / 7AM / 8AM"
                   class="form-control" required>

            <label>Food Type</label>
            <select name="food_type" class="form-select">
                <option value="veg">Veg</option>
                <option value="nonveg">Nonveg</option>
            </select>

            <div class="check-row">
                <label>Smoking:</label><br>
                <input type="checkbox" name="smoking" value="yes"> I smoke
            </div>

            <div class="check-row">
                <label>Drinking:</label><br>
                <input type="checkbox" name="drinking" value="yes"> I drink
            </div>

            <label>Personality</label>
            <select name="personality" class="form-select">
                <option value="introvert">Introvert</option>
                <option value="extrovert">Extrovert</option>
            </select>

            <button type="submit" class="btn-save mt-3">
                Save Preferences
            </button>

        </form>

    </div>

</div>

<%@ include file="footer.jsp" %>

</body>
</html>
