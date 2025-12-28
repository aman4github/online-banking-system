<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <title>Closure Panel</title>
    <link rel="shortcut icon" href="../../img/Logo/icon-logo.png" type="image/x-icon">
    <link rel="stylesheet" href="../../CSS/accountClosure.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
</head>

<body>
    <%!
            String vname, vacc, vaccType;
            %>
        <%
            HttpSession sess = request.getSession(false);
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
           try
{
            if(sess!=null){
                vname = sess.getAttribute("fnameadmin").toString();
                
            }         
}
catch(Exception ex)
{
                %>
                <script>
//                    alert("Session was not created!!!");
//                    alert("Redirecting for logging==>>");
                    location.href="../../HTML/ALERT/session_error_admin.html";
                </script>
                <%  
}
            %> 
    <div class="container">
        <nav>
            <ul>
                <li>
                    <a href="#" class="logo logoImg">
                        <img src="../../img/Logo/icon-logo.png" alt="">
                        
                    </a>
                </li>
                <li>
                    <a href="#" class="logo logoText">
                        <span class="nav-item nav-item1">
                            Admin<br>  <%=vname%>
                        </span>
                    </a>
                </li>
                <li><a href="adminPanel.jsp">
                        <i class="fas fa-home"></i>
                        <span class="nav-item">Home</span>
                    </a>
                </li>
<!--                <li><a href="">
                        <i class="fas fa-cog"></i>
                        <span class="nav-item">Settings</span>
                    </a>
                </li>
                <li><a href="">
                        <i class="fas fa-question-circle"></i>
                        <span class="nav-item">Help</span>
                    </a>
                </li>-->
                <li><a href="../../Logout" class="logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span class="nav-item">Log out</span>
                    </a>
                </li>
            </ul>
        </nav>

        <section class="main">
            <div class="main-top">
                <h1>Actions</h1>
                
            </div>
            <div class="main-skills">
                <div class="card">
                    <i class="fas fa-user-alt"></i>
                    <h3>Savings Account</h3>
                    <p>Account Closure Section</p>
                    <a href="savingsClosure.jsp" class="cardBtnAdmin">
                        <button>Get Started</button>
                    </a>
                </div>
                <div class="card">
                    <i class="fas fa-business-time"></i>
                    <h3>Current Account</h3>
                    <p>Account Closure Section</p>
                    <a href="currentClosure.jsp" class="cardBtnAdmin">
                        <button>Get Started</button>
                    </a>
                </div>
                <div class="card">
                    <i class="fas fa-building"></i>
                    <h3>Salary Account</h3>
                    <p>Account Closure Section</p>
                    <a href="salaryClosure.jsp" class="cardBtnAdmin">
                        <button>Get Started</button>
                    </a>
                </div>
                <div class="card">
                    <i class="fas fa-piggy-bank"></i>
                    <h3>Fixed Deposit</h3>
                    <p>Account Closure Section</p>
                    <a href="fdClosure.jsp" class="cardBtnAdmin">
                        <button>Get Started</button>
                    </a>
                </div>
            </div>
        </section>
    </div>
</body>

</html>