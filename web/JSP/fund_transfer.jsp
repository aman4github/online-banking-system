<%-- 
    Document   : fund_transfer
    Created on : 10 Nov, 2023, 9:24:50 PM
    Author     : mailm
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fund Transfer</title>
    <!-- <link rel="stylesheet" href="fundStyle.css"> -->
    <link rel="shortcut icon" href="../img/Logo/icon-logo.png" type="image/x-icon">
    <link rel="stylesheet" href="../CSS/fundStyle.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" integrity="sha512-z3gLpd7yknf1YoNbCzqRKc4qyor8gaKU1qmn+CShxbuBusANI9QpRohGBreCFkKxLhei6S9CQXFEbbKuqLg0DA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>
<body>
    <%!
            String vname, vacc, vaccType, vusername, vbalance;
            %>
        <%
            HttpSession sess = request.getSession(false);
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
           try
{
            if(sess!=null){
                vname = sess.getAttribute("fname").toString();
                vacc = sess.getAttribute("faccNum").toString();
                vaccType = sess.getAttribute("faccType").toString();
                vusername = sess.getAttribute("fusername").toString();
                vbalance = sess.getAttribute("fbalance").toString();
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
        <nav>
            <ul>
                <li><a href="#" class="logo">
                        <img src="../img/Logo/icon-logo.png" alt="">
                        <span class="nav-item">Fund Transfer</span>
                    </a>
                </li>
                <li><a href="user-dashboard.jsp">
                        <i class="fas fa-home"></i>
                        <span class="nav-item">Home</span>
                    </a>
                </li>
                <li><a href="dashboard_profile.jsp">
                    <i class="fas fa-user-cog"></i>
                        <span class="nav-item">Settings / Info</span>
                    </a>
                </li>
                <li><a href="">
                        <i class="fas fa-question-circle"></i>
                        <span class="nav-item">Help</span>
                    </a>
                </li>
                <li><a href="../Logout" class="logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span class="nav-item">Log out</span>
                    </a>
                </li>
            </ul>
        </nav>

        <section class="main">
            <div class="main-top">
                <h1>Transactions</h1>
                <!-- <i class="fas fa-user-cog"></i> -->
            </div>
            <div class="main-skills">
                <div class="card">
                    <i class="fa-solid fa-money-bill-transfer" style="color: #000000;"></i>
                    <h3>Transfer in Citizensfirst Bank</h3>
                    <!-- <p>Transfer in our Citizenship Bank</p> -->
                    <a href="sameBankTransfer.jsp"><button>Transfer</button></a>
                </div>
                <div class="card">
                    <i class="fa-solid fa-house-user"></i>
                    <h3>Transfer in other Bank</h3>
                    <!-- <p>Transfer in other Bank</p> -->
                    <a href="otherBankTransfer.jsp"><button>Transfer</button></a>
                </div>
            </div>
        </section> 
    </div>
</body>
</html>
