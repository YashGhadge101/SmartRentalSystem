<%@ include file="header.jsp" %>

<style>
    /* Animated Background */
    .login-animated-bg {
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;

        background: linear-gradient(135deg, #0f172a, #1e3a8a, #3b82f6, #60a5fa);
        background-size: 400% 400%;
        animation: bgAnimation 10s ease infinite;
        padding: 20px;
    }

    @keyframes bgAnimation {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    /* Glass Card */
    .login-glass-card {
        width: 400px;
        padding: 35px;
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(12px);
        border-radius: 18px;
        border: 1px solid rgba(255,255,255,0.25);
        box-shadow: 0 25px 60px rgba(0,0,0,0.35);

        animation: floatCard 2.5s infinite ease-in-out, fadeIn .7s ease-out;
    }

    /* Floating */
    @keyframes floatCard {
        0% { transform: translateY(0); }
        50% { transform: translateY(-10px); }
        100% { transform: translateY(0); }
    }

    /* Fade In */
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(15px); }
        to   { opacity: 1; transform: translateY(0); }
    }

    /* Inputs */
    .form-control {
        height: 47px;
        border-radius: 10px;
        border: none;
        transition: 0.2s;
    }
    .form-control:focus {
        box-shadow: 0 0 0 3px rgba(96,165,250,0.7);
    }

    /* Buttons */
    .btn-primary-custom {
        background: #2563eb;
        color: white;
        border: none;
        height: 48px;
        border-radius: 10px;
        font-size: 17px;
        font-weight: 600;
        transition: 0.25s ease;
    }

    .btn-primary-custom:hover {
        background: #1d4ed8;
        transform: translateY(-2px);
        box-shadow: 0 6px 18px rgba(0,0,0,0.25);
    }

    .login-text {
        color: white;
        font-size: 14px;
    }

    .login-link {
        color: #93c5fd;
        font-weight: 600;
        text-decoration: none;
    }

    .login-link:hover {
        color: #bfdbfe;
        text-decoration: underline;
    }
</style>

<div class="login-animated-bg">

    <div class="login-glass-card">

        <h3 class="text-center text-white mb-4 fw-bold">Login</h3>

        <form action="LoginServlet" method="post">

            <div class="mb-3">
                <label class="text-white fw-semibold">Email</label>
                <input type="email" name="email" class="form-control"
                       placeholder="Enter your email" required>
            </div>

            <div class="mb-3">
                <label class="text-white fw-semibold">Password</label>
                <input type="password" name="password" class="form-control"
                       placeholder="Enter password" required>
            </div>

            <button type="submit" class="btn-primary-custom w-100 mt-3">
                Login
            </button>

            <p class="text-center login-text mt-3">
                Don't have an account?
                <a href="register.jsp" class="login-link">Register</a>
            </p>

        </form>

    </div>

</div>

<%@ include file="footer.jsp" %>
