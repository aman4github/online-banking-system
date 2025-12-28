<%-- 
    Document   : help
    Created on : 23 Nov, 2023, 3:17:17 PM
    Author     : mailm
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Help Center</title>

    <!-- Bootstrap CSS -->
    <!-- <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css"
        integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous"> -->
    <link rel="shortcut icon" href="../img/Logo/icon-logo.png" type="image/x-icon">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"
        integrity="sha512-z3gLpd7yknf1YoNbCzqRKc4qyor8gaKU1qmn+CShxbuBusANI9QpRohGBreCFkKxLhei6S9CQXFEbbKuqLg0DA=="
        crossorigin="anonymous" referrerpolicy="no-referrer" />

    <!-- <script src="../js/header.js"> </script> -->

    <style>
        * {
            margin: 0;
            padding: 0;
            text-decoration: none;
            box-sizing: border-box;
        }

        .container {
            height: 100vh;
            position: relative;
            background-color: #fff;
        }

        .hero {
            display: flex;
            height: 70vh;
            justify-content: space-evenly;
            overflow: hidden;
            margin-top: 30px;
        }

        .pic {
            height: 480px;
            width: 500px;
            position: relative;
        }

        .pic img {
            width: 100%;
            height: 100%;
        }

        .ask {
            margin-top: 200px;
            font-size: 40px;
            font-weight: bold;
        }

        .heading {
            height: 50px;
            font-size: 30px;
            background-color: #FFF8C9;
            margin-top: 30px;
            margin-bottom: 5px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-left: 80px;
            padding-right: 30px;
            word-spacing: 2px;
            font-weight: 400;
            border-radius: 15px;
            margin-right: 10px;
            margin-left: 10px;
        }

        .heading button {
            padding: 5px;
            background-color: #D0BFFF;
            color: white;
            width: 80px;
            height: 35px;
            font-size: 15px;
            border-radius: 10px;
            font-weight: bold;
            border: 2px solid white;
            display: flex;
            justify-content: space-evenly;
            align-items: center;
        }

        .heading button:hover {
            background-color: rgb(146, 146, 202);
        }

        .typewritter {
            margin-left: 10px;
        }

        .main {
            height: 40vh;
            background-color: #D0BFFF;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 15px;
            margin-right: 10px;
            margin-left: 10px;
        }

        .contact {
            display: flex;
            align-items: center;
            justify-content: space-evenly;
            background-color: #fff;
            height: 70%;
            width: 90%;
            border-radius: 15px;
            box-shadow: 10px 10px 15px rgb(63, 62, 62);
        }

        .contact div {
            display: flex;
            align-items: center;
            font-size: 25px;
        }

        .call,
        .email,
        .wp {
            height: 70px;
            width: 70px;
            border-radius: 50%;
            background-color: #D0BFFF;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 20px;
            box-shadow: 3px 3px 5px gray;
        }

        .contact i {
            font-size: 30px;
            color: white;
        }

        .wp i {
            font-size: 35px;
        }

        .contact i:hover {
            color: lavenderblush;
        }

        .faq-box {
            min-height: 40vh;
            background-color: #D0BFFF;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
            margin-left: 10px;
        }


        .faq-item {
            width: 90%;
            background-color: #fff;
            padding: 15px;
            height: 75%;
            border-radius: 15px;
            margin: 30px;
            box-shadow: 10px 10px 15px rgb(63, 62, 62);
        }

        .faq-q {
            display: flex;
            justify-content: space-between;
            align-items: center;
            height: 40px;
            font-size: 20px;
            padding: 10px;
            border-bottom: 1.5px solid gray;
            
        }

        .faq-a.active {
            border-bottom: 1.5px solid rgb(38, 38, 110);
            /* margin-top: 5px; */
        }

        .faq-a {
            padding: 10px;
            display: none;
            color: rgb(38, 38, 110);
            font-size: 20px;
        }

        .invisible{
            height: 30px;
        }

        @media  (width:1920px) {
            .hero{
                height: 50vh;
            }
            .faq-box{
                min-height: 35vh;
            }
            .faq-q {
                min-height: 60px;
            }
        }
    </style>
</head>

<body>
<%!
            String vname, vacc, vaccType, vifsc, vusername, vphone, vemail, vnominee;
            %>
        <%
            HttpSession sess = request.getSession(false);
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
           try
{
            if(sess!=null) {
                vname = sess.getAttribute("fname").toString();
            }      
}
catch(Exception ex)
{
                %>
                <script>
//                    alert("Session was not created!!!");
//                    alert("Redirecting for logging==>>");
                    location.href="../HTML/ALERT/session_error.html";
                </script>
                <%  
}
            %> 
    <div class="container">
        <div class="hero">
            <div class="ask">Hi,<span class="typewritter"></span>
                <p>How Can I Help You Today ?</p>
            </div>
            <div class="pic"><img src="/online-banking-system/img/Help/help.jpg"></div>
        </div>

        <div class="heading">Get us in touch <a href="user-dashboard.jsp">
            <button>
                <i class="fa-solid fa-arrow-left"></i>
                <p>Back</p>
            </button></a>
        </div>
        <div class="main">
            <div class="contact">
                <div><a href="#">
                        <div class="call"><i class="fa-sharp fa-solid fa-phone-volume"></i></div>
                    </a>Contact Us</div>
                <div><a href="https://mail.google.com/mail/u/0/#inbox?compose=GTvVlcSMTtXwHfSTVDVRkqcwdLrxJhvvWtXqmWvRdJNrZkTzMZPkkxpbjGfVpJPxQplGLqDzXxZMR" target="_blank">
                        <div class="email"><i class="fa-solid fa-envelope"></i></div>
                    </a>Email Us</div>
                <div><a href="https://wa.me/+919073539709" target="_blank">
                        <div class="wp"><i class="fa-brands fa-whatsapp"></i></div>
                    </a>WhatsApp Us</div>
            </div>
        </div>

        <div class="heading">FAQs</div>
        <div class="faq-box" id="faq-box">
            <div class="faq-item" id="faq-item">
                <div class="faq-q" onclick="toggleAnswer(this)">
                    <p>How to Transfer Funds ?</p><i class="fa-solid fa-circle-chevron-down"></i>
                </div>
                <div class="faq-a">Welcome Customer.<br><br>In order to transfer funds from account to same bank another account or another bank, you have to click on fund transfer then choose desired transfer
                    and then enter a correct account number and amount and click transfer.</div>

                <div class="faq-q" onclick="toggleAnswer(this)">
                    <p>How to check balance ?</p><i class="fa-solid fa-circle-chevron-down"></i>
                </div>
                <div class="faq-a">You just have to login in using your User Credentials and then you will see your available balance in Your User Dashboard.</div>

                <div class="faq-q" onclick="toggleAnswer(this)">
                    <p>How to check transaction history ?</p><i class="fa-solid fa-circle-chevron-down"></i>
                </div>
                <div class="faq-a">You just have to login in using your User Credentials and then click on Get Statement Button and then you will get your full transaction history.</div>

                <div class="faq-q" onclick="toggleAnswer(this)">
                    <p>How to set new password ?</p><i class="fa-solid fa-circle-chevron-down"></i>
                </div>
                <div class="faq-a">There are two ways to set your new password or change your password.<br>
                <br>First one is in help center you have to provide your username and and email will be send then and you have to verify it. Then You can set a new password.<br>
                <br>Second one in you have to login and go to password section and update your password.</div>
            </div>
        </div>
        <div class="invisible"></div>
    </div>


    <script src="https://unpkg.com/typed.js@2.0.16/dist/typed.umd.js"></script>

    <script>
        var typed = new Typed(".typewritter", {
            strings: ["There", "User"],
            typeSpeed: 200,
            backSpeed: 200,
            loop: true
        })

        function toggleAnswer(question) {
            const answer = question.nextElementSibling;
            answer.style.display = answer.style.display === 'block' ? 'none' : 'block';
            const faqBox=document.getElementById("faq-box");
            const faqItem=document.getElementById("faq-item");
            faqBox.style.maxHeight='fit-content';
            faqItem.style.maxHeight='fit-content';
            answer.classList.toggle('active');
        }

    </script>

</body>

</html>
