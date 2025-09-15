<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>EyeOnU - Smart Cheating Detection System</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/Home.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap" rel="stylesheet">
    <style>
    html, body{
  background: #94BBE9; height:100%; }
   body{
  background:#94BBE9
  ;
  margin:0;
  font-family: Inter, system-ui, -apple-system, Segoe UI, Roboto, Arial, sans-serif;
  color: var(--ink);
}
    .final-message .text h2 {
    font-size: 2.2rem;
    margin-bottom: 16px;
    color: var(--ink);
        text-align: left;
    
}
.about {
  background-color: #006bb3; /* Light background */
  height:500px;
  width:1000px;'
  padding: 50px 20px;
  text-align: center;
  color: var(--ink); /* Use the defined ink color */
  /*box-shadow: var(--shadow); /* Apply shadow for depth */
  border-radius: var(--radius); /* Rounded corners */
}

.final-message .text p {
    font-size: 1rem;
    line-height: 1.6;
    color: #11111;
}
    
    .final-message {
    padding: 60px 20px;
    background: #006bb3;
    color: var(--ink);
}

.final-message .container {
    display: grid;
    grid-template-columns: 1fr 1fr; /* two equal columns */
    align-items: center;
    gap: 40px;
    max-width: 1200px;
    margin: 0 auto;
}
    .final-message .image img {
    width: 70%;
    border-radius: var(--radius);
    box-shadow: var(--shadow);
    object-fit: cover;
    margin-left:50px;
    
}
/* Mobile responsiveness */
@media (max-width: 768px) {
    .final-message .container {
        grid-template-columns: 1fr;
        text-align: center;
    }

    .final-message .image {
        margin-bottom: 20px;
    }
    }
    
   .cta {
    background:  #94BBE9;           /* clean white background */
    color: #000;                /* black text */
    padding: 40px 20px;
    text-align: center;
    margin: 40px 0;
    max-width: 1400px;
    
}

.cta h2 {
    font-size: 2rem;
    margin-bottom: 16px;
    font-weight: 700;
}

.cta p {
    font-size: 1rem;
    line-height: 1.5;
    margin-bottom: 24px;
    max-width: 600px;
    margin-left: auto;
    margin-right: auto;
}

.cta .buttons {
    display: flex;
    justify-content: center;
    gap: 16px;
    flex-wrap: wrap;
}

.cta .btn {
    background: #111111;        /* simple orange button */
    color: #fff;
    padding: 10px 24px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
}

.cta .btn-secondary {
    background: transparent;
    border: 2px solid #006bb3;
    color: #111111;
}

/* Hover effect */
.cta .btn:hover,
.cta .btn-secondary:hover {
    opacity: 0.85;
}

/* Mobile */
@media (max-width: 600px) {
    .cta .buttons {
        flex-direction: column;
    }
    .cta .btn {
        width: 80%;
    }
}
.testimonials-contact {
    padding: 40px 20px;
    max-width: 1200px;
    margin: 0 auto;
}

.testimonials-contact .container {
    display: grid;
    grid-template-columns: 1fr 1fr; /* two columns */
    gap: 40px;
}

/* Headings */
.testimonials-contact h2 {
    margin-bottom: 20px;
    color: #000000; /* orange accent */
    font-weight: 700;
    text-align: left;
    
}

/* Left Column: plain reviews */
.reviews .review {
    margin-bottom: 20px;
}

.reviews p {
    margin-bottom: 6px;
    color: #000000;
    line-height: 1.5;
    
}

.reviews h5 {
    font-size: 0.9rem;
    color: #000000;
}

/* Right Column: Contact with light background */
.right .contact-info {
    background: #fff7f0;  /* light orange background */
    padding: 20px;
    border-radius: 12px;
    border: 1px solid #ffd699;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.right .contact-info p {
    margin-bottom: 12px;
    line-height: 1.6;
}

/* Hover effect for contact info */
.right .contact-info p:hover {
    color: #000000;
    transition: all 0.3s ease;
    
}

/* Responsive */
@media (max-width: 768px) {
    .testimonials-contact .container {
        grid-template-columns: 1fr; /* stack columns on mobile */
    }

    .right .contact-info {
        margin-top: 20px;
    }
}

    </style>
</head>
<body>

<div class="navbar">
  <div class="logo">EyeOnU</div>

  <div class="nav-links">
    <a href="#home">Home</a>
    <a href="#about">About Us</a>
    <a href="#features">Features</a>
    <a href="#contact">Contact</a>

    <div class="dropdown">
      <a href="#">Register</a>
      <div class="dropdown-content">
        <a href="${pageContext.request.contextPath}/register/admin">Admin</a>
        <a href="${pageContext.request.contextPath}/register/teacher">Teacher</a>
        <a href="${pageContext.request.contextPath}/register/student">Student</a>
      </div>
    </div>

    <a href="login">Login</a>
  </div>
</div>

<!-- Hero Section -->
<section class="hero" id="home">
    <div class="overlay">
        <div class="hero-content">
            <div class="hero-text">
                <h1>Smarter, Safer,Secure, Fairer Exams – Powered by AI</h1>
                <p>EyeOnU is an intelligent proctoring platform that combines artificial intelligence, computer vision, and real-time monitoring to protect cheating in online exams.</p>
                <a href="#features" class="btn">Explore Features</a>
            </div>
            <div class="hero-image">
                <img src="https://www.pngplay.com/wp-content/uploads/6/Entrance-Exam-Transparent-Background.png" alt="Hero Image" />
            </div>
        </div>
    </div>
</section>


<!-- About Section -->
<!-- About Section -->
<section class="about" id="about">
    <div class="container">
        <h2>What is EyeOnU?</h2>
        <p>
            EyeOnU is a next-generation cheating detection system designed to ensure the integrity of online and in-person assessments. By leveraging cutting-edge artificial intelligence, computer vision, and real-time monitoring, EyeOnU can automatically detect suspicious activities such as multiple faces, the use of mobile devices, screen switching, or unauthorized communication. These features significantly reduce the workload on invigilators, allowing them to focus on making decisions rather than constantly monitoring the exam room.

            With EyeOnU, you can rest assured that your exams are being monitored with precision and efficiency, without the need for constant human oversight. Our platform is designed to integrate seamlessly with existing exam setups, offering a scalable and customizable solution for any institution, regardless of size or complexity. By embracing the power of AI, EyeOnU is transforming the way we approach exam security and fairness, making cheating detection smarter, faster, and more reliable.
        </p>
    </div>
</section>

<!-- Features Section -->

  <section class="features" id="features">
  <h2>Core Features</h2><br>

  <div class="feature-cards">
    <div class="card">
      <div class="icon"><img src="${pageContext.request.contextPath}/images/s3.jpg" alt="AI-Powered Proctoring"></div>
      <h3>AI-Powered Proctoring</h3>
      <p>Detects face presence, multiple faces, and abnormal head pose in real time to flag suspicious behavior without human bias.</p>
    </div>

    <div class="card">
      <div class="icon"><img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6pvC-T9478eMZVYS_Fg61xdFAvlYE-s5fug&s" alt="Live Monitoring Dashboard"></div>
      <h3>Live Monitoring Dashboard</h3>
      <p>Supervisors track all test-takers at a glance with status badges, risk levels, and instant alerts for rule violations.</p>
    </div>

    <div class="card">
      <div class="icon"><img src="https://media.licdn.com/dms/image/v2/D4E12AQGPtlnyK2TGlQ/article-cover_image-shrink_720_1280/article-cover_image-shrink_720_1280/0/1722512452703?e=2147483647&v=beta&t=_nSuS9qwyv9D0xm3Zqxcwv3lf9IbDtxhWQ8K10bHL6Q" alt="Auto-Flag & Evidence"></div>
      <h3>Auto-Flag & Evidence</h3>
      <p>Every incident is logged with timestamps and context. Export concise evidence reports for academic reviews and appeals.</p>
    </div>

    <div class="card">
      <div class="icon"><img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQygzNHaWK8o3PMaW8coM4Qbh-AxTC3gWBg-w&s" alt="Secure Exam Session"></div>
      <h3>Secure Exam Session</h3>
      <p>Session integrity checks reduce tab switching and identity misuse, helping institutions uphold fair assessment standards.</p>
    </div>

    <div class="card">
      <div class="icon"><img src="${pageContext.request.contextPath}/images/s3.jpg" alt="Configurable Thresholds"></div>
      <h3>Configurable Thresholds</h3>
      <p>Tune yaw/pitch limits, alert sensitivity, and termination rules to match different exam policies and environments.</p>
    </div>

    <div class="card">
      <div class="icon"><img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRz1Q5WAxu9obsEctVIQ5_CLI5hrxgLxzYT2A&s" alt="Simple Setup"></div>
      <h3>Simple Setup</h3>
      <p>Works with standard webcams and browsers—no special hardware required. Easy onboarding for admins, teachers, and students.</p>
    </div>
  </div>
</section>
  
 


<!-- How It Works -->
<section class="how" id="how">
    <h2>How It Works</h2>
    <div class="steps">
        <div class="step">
            <h4>Step 1</h4>
            <p>The candidate logs in to the platform using secure credentials. The system then verifies their identity with a combination of facial recognition and document verification to ensure that only the registered user can take the exam.</p>
        </div>
        <div class="step">
            <h4>Step 2</h4>
            <p>During the exam, the AI continuously monitors the candidate’s face, head movements, and on-screen activities in real time. Any anomalies such as multiple faces, unusual gestures, or suspicious screen activity are automatically flagged for review.</p>
        </div>
        <div class="step">
            <h4>Step 3</h4>
            <p>Once the exam concludes, the system generates a detailed report of all detected incidents. This report includes timestamps and a risk assessment summary, which is then sent to administrators and instructors for a thorough review.</p>
        </div>
    </div>
</section>


<!-- Final Message -->

<section class="final-message">
    <div class="container">
        <div class="image">
            <img src="https://www.shutterstock.com/image-vector/business-decision-options-right-choice-600nw-2229520745.jpg" alt="EyeOnU Overview">
        </div>
        <div class="text">
            <h2>Why Choose EyeOnU?</h2>
            <p>
                Our system is not just about catching cheaters — it’s about protecting the credibility of the examination process. EyeOnU reduces the need for large invigilator teams, allows for remote and hybrid testing, and integrates easily with existing learning management systems.
            </p>
        </div>
    </div>
</section>

<!-- Call to Action -->
<section class="cta">
    <h2>Ready to Secure Your Exams?</h2>
    <p>With EyeOnU, you can monitor hundreds of candidates at once, identify suspicious behaviors instantly, and maintain the highest level of academic integrity.</p>
    <a href="login" class="btn">Login to Continue</a>
    <a href="#contact" class="btn btn-secondary">Request a Demo</a>
</section>

<!-- Testimonials & Contact -->
<section class="testimonials-contact">
    <div class="container">
        <!-- Left Column: Testimonials -->
        <div class="left">
            <h2>What Users Say</h2>
            <div class="reviews">
                <div class="review">
                    <p>"Very helpful during remote exams. I could focus on honesty."</p>
                    <h5>— Student, University Of Information Technology</h5>
                </div>
                <div class="review">
                    <p>"It reduced cheating by over 90% in our school."</p>
                    <h5>— Teacher, International School</h5>
                </div>
            </div>
        </div>

        <!-- Right Column: Contact -->
        <div class="right">
            <h2>Contact Us</h2>
            <div class="contact-info">
                <p><strong>Email:</strong> EyeOnU@gmail.com</p>
                <p><strong>Phone:</strong> +95 9 123456789</p>
                <p><strong>Address:</strong> Yangon, Myanmar</p>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer>
    <p>&copy; 2025 EyeOnU Cheating Detection System. All rights reserved.</p>
</footer>

</body>
</html>
