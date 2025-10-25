<%@include file="header.jsp"%>
<%@include file="footer.jsp"%>
<%@page errorPage="error.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <title>About Iyed Zarrougui</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 0;
            color: #333;
        }
        .about-container {
            max-width: 800px;
            margin: 50px auto;
            padding: 30px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        .about-container h1 {
            font-size: 36px;
            color: #2c3e50;
            margin-bottom: 20px;
        }
        .about-container h1 i {
            color: #3498db;
        }
        .about-container p {
            font-size: 18px;
            line-height: 1.8;
            color: #555;
            margin-bottom: 20px;
        }
        .about-container .highlight {
            color: #3498db;
            font-weight: 600;
        }
        .about-container .social-links {
            margin-top: 30px;
        }
        .about-container .social-links a {
            display: inline-block;
            margin: 0 10px;
            font-size: 24px;
            color: #3498db;
            transition: color 0.3s ease;
        }
        .about-container .social-links a:hover {
            color: #2c3e50;
        }
        .about-container .contact-info {
            margin-top: 20px;
            font-size: 18px;
            color: #555;
        }
        .about-container .contact-info a {
            color: #3498db;
            text-decoration: none;
            transition: color 0.3s ease;
        }
        .about-container .contact-info a:hover {
            color: #2c3e50;
        }
    </style>
</head>
<body>
    <div class="about-container">
        <h1>About Iyed Zarrougui <i class="fa fa-address-book"></i></h1>
        <p>
            Welcome to <span class="highlight">Iyed's Tech World</span>! I am passionate about leveraging technology to create innovative solutions and share knowledge with the community.
        </p>
        <p>
            With a background in computer science and a strong focus on AI, machine learning, and event management systems, I am dedicated to building impactful projects and educational content. Some of my key projects and interests include:
        </p>
        <ul style="list-style: none; padding: 0;">
            <li><i class="fas fa-check-circle highlight"></i> AI and Computer Vision Projects</li>
            <li><i class="fas fa-check-circle highlight"></i> Event Management Applications with XML/XSD and MVC Model</li>
            <li><i class="fas fa-check-circle highlight"></i> Machine Learning Automation with Streamlit</li>
            <li><i class="fas fa-check-circle highlight"></i> Biomedical Engineering and Robotics</li>
        </ul>
        <p>
            My goal is to make technology more accessible through educational videos and open-source projects. I believe in continuous learning and sharing insights with the tech community.
        </p>
        <div class="contact-info">
            <p>Feel free to connect with me:</p>
            <p>Email: <a href="mailto:iyedzarrou14@gmail.com">iyedzarrou14@gmail.com</a></p>
            <p>YouTube: <a href="https://www.youtube.com/@IyedZarrougui" target="_blank">@TechVerse-it</a></p>
        </div>
        <div class="social-links">
            <a href="https://www.linkedin.com/in/iyed-zarrougui/" target="_blank"><i class="fab fa-linkedin"></i></a>
            <a href="mailto:iyedzarrou14@gmail.com"><i class="fas fa-envelope"></i></a>
            <a href="https://www.youtube.com/@IyedZarrougui" target="_blank"><i class="fab fa-youtube"></i></a>
            <a href="https://github.com/iyedzarrougui14" target="_blank"><i class="fab fa-github"></i></a>
        </div>
    </div>
</body>
</html>
