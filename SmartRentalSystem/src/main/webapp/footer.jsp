<footer class="mt-5 footer-glass">

    <style>
        .footer-glass {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(14px);
            border-top-left-radius: 25px;
            border-top-right-radius: 25px;
            padding: 45px 0;
            color: white;
            animation: fadeInFooter .8s ease-out;
            box-shadow: 0 -20px 40px rgba(0,0,0,0.25);
        }

        @keyframes fadeInFooter {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .footer-title {
            font-weight: 700;
            font-size: 22px;
            margin-bottom: 12px;
        }

        .footer-text {
            color: #dfe4ea;
            font-size: 15px;
        }

        .footer-links li {
            list-style: none;
            margin-bottom: 8px;
        }

        .footer-links a {
            color: #e2e8f0;
            text-decoration: none;
            transition: .25s;
        }

        .footer-links a:hover {
            color: #60a5fa;
            padding-left: 4px;
        }

        .footer-contact p {
            color: #dfe4ea;
            margin-bottom: 6px;
        }

        .footer-line {
            border-color: rgba(255,255,255,0.25);
        }

        .footer-copy {
            color: #d1d5db;
            font-size: 14px;
            margin-top: 10px;
        }
    </style>

    <div class="container">

        <div class="row">

            <!-- Logo & About -->
            <div class="col-md-4 mb-4">
                <h4 class="footer-title">Smart Rental System</h4>
                <p class="footer-text">
                    Find verified rooms, match the perfect roommate, 
                    and manage your rental journey effortlessly.
                </p>
            </div>

            <!-- Quick Links -->
            <div class="col-md-4 mb-4">
                <h5 class="footer-title">Quick Links</h5>
                <ul class="footer-links p-0">
                    <li><a href="index.jsp">Home</a></li>
                    <li><a href="search-room.jsp">Search Rooms</a></li>
                    <li><a href="login.jsp">Login</a></li>
                    <li><a href="register.jsp">Register</a></li>
                </ul>
            </div>

            <!-- Contact -->
            <div class="col-md-4 mb-4 footer-contact">
                <h5 class="footer-title">Contact Us</h5>
                <p>Email: support@smartrental.com</p>
                <p>Phone: +91 98765 43210</p>
            </div>

        </div>

        <hr class="footer-line">

        <div class="text-center footer-copy">
            © <%= java.time.Year.now() %> Smart Rental System | All Rights Reserved
        </div>

    </div>

</footer>
