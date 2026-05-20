<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="payment.css">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Radiance.ent | Elite eSports Registration</title>

    <style>
        *{
            box-sizing:border-box;
            margin:0;
            padding:0;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: radial-gradient(circle at top, #1d2656 0%, #0b1026 45%, #060914 100%);
            color: #fff;
            line-height: 1.6;
        }

        /* HERO SECTION */
        .hero {
            min-height: 85vh;
            background:
                linear-gradient(rgba(6,9,20,0.75), rgba(6,9,20,0.88)),
                url('https://images.wallpapersden.com/image/download/mobile-legends-4k-gaming_bW1sa2uUmZqaraWkpJRmbmdlrWZlbWU.jpg') center/cover no-repeat;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 60px 20px;
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }

        .hero-content {
            max-width: 800px;
        }

        .hero h1 {
            font-size: 3.6rem;
            font-weight: 800;
            letter-spacing: 1px;
            text-transform: uppercase;
            text-shadow: 0 0 25px rgba(0,229,255,0.35);
            margin-bottom: 15px;
            animation: fadeSlideUp 1.2s ease-out, glowPulse 2.5s ease-in-out infinite;
        }

        .hero p {
            font-size: 1.2rem;
            color: #d8ddff;
            opacity: 0;
            animation: fadeSlideUp 1.4s ease-out forwards;
            animation-delay: 0.4s;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            margin: auto;
            padding: 60px 0;
        }

        /* FORM SECTION */
        .glass-card {
            background:
                linear-gradient(rgba(8,15,35,0.90), rgba(8,15,35,0.90)),
                url('https://images.wallpapersden.com/image/download/mobile-legends-hd-gaming_bW1rbGuUmZqaraWkpJRobWllrWdma2U.jpg') center/cover no-repeat;
            border: 1px solid rgba(255,255,255,0.12);
            border-radius: 28px;
            padding: 45px;
            backdrop-filter: blur(16px);
            box-shadow: 0 20px 45px rgba(0,0,0,0.35);
        }

        .form-title {
            text-align: center;
            font-size: 2rem;
            margin-bottom: 30px;
            font-weight: 700;
            color: #ffffff;
            animation: fadeSlideUp 1s ease-out;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #dbe2ff;
        }

        input, select {
            width: 100%;
            padding: 14px 16px;
            border-radius: 14px;
            border: 1px solid rgba(255,255,255,0.15);
            background: rgba(255,255,255,0.07);
            color: white;
            outline: none;
            font-size: 15px;
        }

        input::placeholder {
            color: #bfc7ef;
        }

        .divider {
            margin: 35px 0;
            border: none;
            height: 1px;
            background: rgba(255,255,255,0.12);
        }

        /* PLAYER CARDS */
        .team-member-card {
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.08);
            border-left: 4px solid #00e5ff;
            border-radius: 18px;
            padding: 22px;
            margin-bottom: 18px;
        }

        .team-member-card h5 {
            margin-bottom: 15px;
            font-size: 1.1rem;
            animation: fadeSlideUp 0.8s ease-out;
        }

        .btn-wrap {
            text-align: center;
            margin-top: 35px;
        }

        .btn-neon {
            padding: 14px 50px;
            border: none;
            border-radius: 14px;
            font-size: 1rem;
            font-weight: 700;
            background: linear-gradient(90deg, #00e5ff, #6f61ff);
            color: white;
            cursor: pointer;
            box-shadow: 0 10px 25px rgba(0,229,255,0.2);
            transition: all .3s ease;
        }

        .btn-neon:hover {
            transform: translateY(-3px);
            box-shadow: 0 14px 35px rgba(0,229,255,0.28);
        }

        /* FOOTER */
        .footer-banner {
            margin-top: 55px;
            height: 300px;
            border-radius: 24px;
            background:
                linear-gradient(rgba(0,0,0,0.72), rgba(0,0,0,0.82)),
                url('https://images.wallpapersden.com/image/download/mobile-legends-dark-theme_bW1rbmyUmZqaraWkpJRnamtlrWZlbWU.jpg') center/cover no-repeat;
        }

        /* ANIMATIONS */
        @keyframes fadeSlideUp {
            0% {
                opacity: 0;
                transform: translateY(40px);
            }
            100% {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes glowPulse {
            0%, 100% {
                text-shadow: 0 0 15px rgba(0,229,255,0.25);
            }
            50% {
                text-shadow: 0 0 30px rgba(0,229,255,0.55);
            }
        }
    </style>
</head>
<body>

<section class="hero">
    <div class="hero-content">
        <h1>Championship Team Registration</h1>
        <p>Enter your squad details and secure your place in the ultimate eSports showdown.</p>
    </div>
</section>

<div class="container">
    <div class="glass-card">
        <h2 class="form-title">Elite Team Registration Form</h2>

        <form action="RegisterTeamServlet" method="post">
            <div class="grid">
                <div>
                    <label>Team Name</label>
                    <input type="text" name="teamName" placeholder="Enter Team Name" required>
                </div>

                <div>
                    <label>Captain Name</label>
                    <input type="text" name="captainName" placeholder="Enter Captain Name" required>
                </div>

                <div>
                    <label>Captain Email</label>
                    <input type="email" name="captainEmail" placeholder="Enter Email" required>
                </div>

                <div>
                    <label>Captain Contact</label>
                    <input type="text" name="captainContact" placeholder="Enter Mobile Number" required>
                </div>

                <div>
                    <label>Game Title</label>
                    <select name="gameTitle" required>
                        <option value="">Choose Game</option>
                        <option>Mobile Legends</option>
                        <option>BGMI</option>
                        <option>Valorant</option>
                        <option>Free Fire</option>
                    </select>
                </div>

                <div>
                    <label>Team Size</label>
                    <input type="number" name="teamSize" id="teamSize" min="1" max="10" value="5" onchange="generateMembers()">
                </div>
            </div>

            <hr class="divider">

            <h3 style="margin-bottom:20px;">Team Members Details</h3>
            <div id="membersContainer"></div>

            <div class="btn-wrap">
                <button type="submit" class="btn-neon">Register Team</button>
            </div>
            <br>
            <jsp:include page="paymentSection.jsp" />
        </form>
    </div>

    <div class="footer-banner"></div>
</div>

<script>
function generateMembers() {
    const size = document.getElementById('teamSize').value;
    const container = document.getElementById('membersContainer');
    container.innerHTML = '';

    for (let i = 1; i <= size; i++) {
        container.innerHTML += `
            <div class="team-member-card">
                <h5>Player ${i}</h5>
                <div class="grid">
                    <div>
                        <input type="text" name="playerName${i}" placeholder="Player Name" required>
                    </div>
                    <div>
                        <input type="text" name="playerId${i}" placeholder="Game ID / IGN" required>
                    </div>
                    <div>
                        <input type="text" name="playerRole${i}" placeholder="Role (Tank, Mage...)" required>
                    </div>
                </div>
            </div>`;
    }
}
window.onload = generateMembers;
</script>

</body>
</html>