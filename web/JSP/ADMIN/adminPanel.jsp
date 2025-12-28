<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <title>Admin Panel</title>
    <link rel="shortcut icon" href="../../img/Logo/icon-logo.png" type="image/x-icon">
    <link rel="stylesheet" href="../../CSS/admin_panel.css" />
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
                    <a href="#" class="logo logoImg navA">
                        <img src="../../img/Logo/icon-logo.png" alt="">
                        
                    </a>
                </li>
                <li>
                    <a href="#" class="logo logoText navA">
                        <span class="nav-item nav-item1">
                            Admin<br><%=vname%>
                        </span>
                    </a>
                </li>
                <li><a href="#" class="navA">
                        <i class="fas fa-home"></i>
                        <span class="nav-item">Home</span>
                    </a>
                </li>
                <li><a href="allAccounts.jsp">
                        <i class="fas fa-user-circle"></i>
                        <span class="nav-item">All Accounts</span>
                    </a>
                </li>
                <li><a href="allAccountsFD.jsp">
                        <i class="fas fa-piggy-bank"></i>
                        <span class="nav-item">Fixed Deposits</span>
                    </a>
                </li>
                <li><a href="../../Logout" class="logout navA">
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
                    <h3>Account Approval</h3>
                    <p>New Account Approval Section</p>
                    <a href="kyc.jsp" class="cardBtnAdmin">
                        <button>Get Started</button>
                    </a>
                </div>
                <div class="card">
                    <i class="fas fa-money-bill-wave"></i>
                    <h3>Cashier</h3>
                    <p>Transactions</p>
                    <a href="cashier.jsp" class="cardBtnAdmin">
                        <button>Get Started</button>
                    </a>
                </div>
                <div class="card">
                    <i class="fas fa-money-check-alt"></i>
                    <h3>Balance Check</h3>
                    <p>Check Balance for Customers</p>
                    <a href="balance_and_statement.jsp" class="cardBtnAdmin">
                        <button>Get Started</button>
                    </a>
                </div>
                <div class="card">
                    <i class="fas fa-user-alt-slash"></i>
                    <h3>Close Account</h3>
                    <p>Account Closer Section</p>
                    <a href="accountClosure.jsp" class="cardBtnAdmin">
                        <button>Get Started</button>
                    </a>
                </div>
            </div>
        </section>
    </div>
</body>

</html>