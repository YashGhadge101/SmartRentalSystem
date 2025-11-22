<%@ include file="header.jsp" %>

<style>
    /* Animated Background */
    .register-bg {
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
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
    .register-card {
        width: 450px;
        background: rgba(255,255,255,0.15);
        padding: 35px;
        border-radius: 18px;
        backdrop-filter: blur(14px);
        box-shadow: 0px 20px 45px rgba(0,0,0,0.35);
        border: 1px solid rgba(255,255,255,0.2);
        animation: fadeIn .8s ease-out;
        color: white;
    }

    h3 {
        font-weight: 700;
        text-align: center;
    }

    label {
        color: #f1f5f9;
        font-weight: 600;
    }

    .form-control, .form-select {
        height: 48px;
        border-radius: 10px;
        border: none;
        background: rgba(255,255,255,0.9);
        font-weight: 500;
    }

    .btn-register {
        height: 48px;
        border-radius: 10px;
        font-weight: 700;
        background: #22c55e;
        border: none;
        transition: .3s;
    }
    .btn-register:hover {
        background: #16a34a;
        transform: translateY(-2px);
    }

    a {
        color: white;
        font-weight: 500;
        text-decoration: underline;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(25px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

<div class="register-bg">

    <div class="register-card">

        <h3 class="mb-4">Create Account</h3>

        <form action="RegisterServlet" method="post">

            <div class="mb-3">
                <label>Name</label>
                <input type="text" name="name" class="form-control" placeholder="Full Name" required>
            </div>

            <div class="mb-3">
                <label>Email</label>
                <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
            </div>

            <div class="mb-3">
                <label>Password</label>
                <input type="password" name="password" class="form-control" placeholder="Create password" required>
            </div>

            <div class="mb-3">
                <label>Phone Number</label>
                <input type="text" name="phone" class="form-control" placeholder="Your phone number" required>
            </div>

            <div class="mb-3">
                <label>Select Role</label>
                <select name="role" class="form-select" required>
                    <option value="tenant">Tenant</option>
                    <option value="owner">Owner</option>
                </select>
            </div>

            <button type="submit" class="btn btn-register w-100 mt-2">
                Register
            </button>

            <p class="text-center mt-3">
                Already have an account?
                <a href="login.jsp">Login</a>
            </p>

        </form>

    </div>

</div>

<%@ include file="footer.jsp" %>
