<%-- 
    Document   : user-dashboard
    Created on : 4 Nov, 2023, 8:11:25 PM
    Author     : mailm
--%>

<%@page import="java.sql.DriverManager"%>
<%@page import="oracle.jdbc.OracleResultSetMetaData"%>
<%@page import="oracle.jdbc.OracleResultSet"%>
<%@page import="oracle.jdbc.OraclePreparedStatement"%>
<%@page import="oracle.jdbc.OracleConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <title>User Dashboard</title>
    <link rel="shortcut icon" href="../img/Logo/icon-logo.png" type="image/x-icon">
    <link rel="stylesheet" href="../CSS/user_dashboard.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
</head>

<body>
    <%!
            String vname, vacc, vaccType, vusername, vbalance, vbalancedata;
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
            <%!
        // STEP 3: DECLARING OBJECTS AND VARIABLES
            OracleConnection oconn;
            OraclePreparedStatement ops;
            OracleResultSet ors;
        %>
        <%
            // STEP 4: REGISTRATION OF ORACLE DRIVER
            DriverManager.registerDriver(new oracle.jdbc.OracleDriver());
            
            // STEP 5: INSTANTIATING TH             E CONNECTION
            oconn = (OracleConnection) DriverManager.getConnection ("jdbc:oracle:thin:@LOCALHOST:1521:XE","BANK","DATABASE");
            
            // STEP 6: INSTANTIATING THE STATEMENT OBJECT
            ops = (OraclePreparedStatement)oconn.prepareCall("SELECT BALANCE FROM ALLUSERS WHERE ACCOUNT_NUMBER = ?");
            ops.setString(1, vacc);
            ops.executeUpdate();
            ors = (OracleResultSet)ops.executeQuery();
            
            if(ors.next()) {
                vbalancedata = ors.getString("BALANCE");
            }
            
            
        %>
        
        
    <div class="container">
        <nav>
            <ul>
                <li>
                    <a href="#" class="logo logoImg">
                        <img src="../img/Logo/icon-logo.png" alt="">
                        
                    </a>
                </li>
                <li>
                    <a href="#" class="logo logoText">
                        <span class="nav-item nav-item1">
                            Welcome<br> <%=vname%>
                        </span>
                    </a>
                </li>
                <li><a href="#">
                        <i class="fas fa-home"></i>
                        <span class="nav-item">Home</span>
                    </a>
                </li>
                <li><a href="dashboard_profile.jsp">
                    <i class="fas fa-user-cog"></i>
                        <span class="nav-item">Settings / Info</span>
                    </a>
                </li>
                <li><a href="help.jsp">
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
                <h1>Account Details</h1>
                
            </div>
            <div class="main-skills">
                <div class="card">
                    <i class="fas fa-user-alt"></i>
                    <h3>Account Details</h3>
                    <p>Name : <%=vname%><br>Account Number : <%=vacc%><br>Account Type : <%=vaccType%></p>
                </div>
                <div class="card">
                    <i class="fas fa-money-bill-wave"></i>
                    <h3>Balance</h3>
                    <p><br>Available Balance : <%=vbalancedata%></p>
                </div>
                <div class="card">
                    <i class="fas fa-money-check-alt"></i>
                    <h3>Fund Transfer</h3>
                    <p>Transfer Fund Seemlessly.</p>
                    <form action="fund_transfer.jsp" method="post">
                        <input type="text" name="facc" value="<%=vacc%>" style="display: none;">
                        <button type="submit">Transfer</button>
                    </form>
                </div>
                <div class="card">
                    <i class="fas fa-file-pdf"></i>
                    <h3>View Statement</h3>
                    <p>Get Your Statement in One Click.</p>
                    <form action="statement.jsp" method="post">
                        <input type="text" name="facc" value="<%=vacc%>" style="display: none;">
                        <button type="submit">Get Started</button>
                    </form>
                </div>
            </div>
        </section>
    </div>
</body>

</html>

