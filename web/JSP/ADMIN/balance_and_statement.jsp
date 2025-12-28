<%@page import="java.sql.DriverManager"%>
<%@page import="oracle.jdbc.OracleResultSet"%>
<%@page import="oracle.jdbc.OracleResultSetMetaData"%>
<%@page import="oracle.jdbc.OraclePreparedStatement"%>
<%@page import="oracle.jdbc.OracleConnection"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <title>Balance & Statement</title>
    <link rel="shortcut icon" href="../../img/Logo/icon-logo.png" type="image/x-icon">
    <link rel="stylesheet" href="../../CSS/admin_panel.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" integrity="sha512-z3gLpd7yknf1YoNbCzqRKc4qyor8gaKU1qmn+CShxbuBusANI9QpRohGBreCFkKxLhei6S9CQXFEbbKuqLg0DA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>
    <style>
    .card {
        margin-left: 75px;
        margin-top: 75px !important;
    }

    .main-skills {
        align-content: center;
    }

    nav a:hover {
        background-color: #F38BA0;
    }

    .card input {
        border: 1.5px solid #F875AA;
        border-radius: 5px;
        height: 31px;
        width: 200px;
        padding: 3px 3px 3px 5px;

    }

    .balance {
        display: flex;
        justify-content: space-around;
    }

    .balanceView {
        width: 85px;
        border: 1.5px solid #F875AA;
        padding: 2px;
        border-radius: 5px;
        /* display: none; */
    }

    .card button {
        margin-top: 10px !important;
    }

    input::-webkit-outer-spin-button,
    input::-webkit-inner-spin-button {
        -webkit-appearance: none;
        margin: 0;
    }
</style>
</head>

<body style="background-color : #F38BA0">
    <%!
            String vname, vacc, vaccType, vbalance;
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
                <li><a href="adminPanel.jsp" class="navA">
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
                <li><a href="../../Logout" class="logout navA">
                        <i class="fas fa-sign-out-alt"></i>
                        <span class="nav-item">Log out</span>
                    </a>
                </li>
            </ul>
        </nav>

        <section class="main">
            <div class="main-top">
                <h1>Transactions</h1>
                
            </div>
            <div class="main-skills">
                <form action="../../balance" method="post">
                    <div class="card">
                        <i class="fa-solid fa-money-bill-transfer" style="color: #000000;"></i>
                        <h3>Balance</h3>
                        <div class="balance">

                            <input type="number" name="balanceNum" placeholder="Enter Account Number..." required>


                            
                        </div>

                        
                        <button type="submit">Check Balance</button>
                        
                    </div>
                </form>
                <form action="statementAdmin.jsp" method="post">
                    <div class="card">
                        <i class="fas fa-file-pdf"  style="color: #000000;"></i>
                        <h3>Statement</h3>
                        <div class="balance">

                            <input type="number" name="balanceNum" placeholder="Enter Account Number..." required>


                            
                        </div>

                        
                        <button type="submit">Get Statement</button>
                        
                    </div>
                </form>
                
            </div>
        </section>
                        
    </div>
</body>

</html>