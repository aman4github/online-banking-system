<%-- 
    Document   : statement
    Created on : 10 Nov, 2023, 3:38:01 PM
    Author     : mailm
--%>
<%@page import="java.sql.DriverManager"%>
<%@page import="oracle.jdbc.OraclePreparedStatement"%>
<%@page import="oracle.jdbc.OracleResultSetMetaData"%>
<%@page import="oracle.jdbc.OracleResultSet"%>
<%@page import="oracle.jdbc.OracleConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <title>Fixed Deposit Account Approval</title>
    <link rel="shortcut icon" href="../../img/Logo/icon-logo.png" type="image/x-icon">
    <link rel="stylesheet" href="../../CSS/savingsKYC.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
</head>

<body style="background: #DCBFFF">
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
    
<!--    <div class="container">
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
                            Welcome<br> 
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
        </nav>-->
<%!
        // STEP 3: DECLARING OBJECTS AND VARIABLES
            OracleConnection oconn;
            OraclePreparedStatement ops;
            OracleResultSet ors;
            OracleResultSetMetaData orsmd;
            int counter, reccounter, colcounter;
            String vstateacc;
        %>
        <%
            vstateacc = request.getParameter("facc");
            // STEP 4: REGISTRATION OF ORACLE DRIVER
            DriverManager.registerDriver(new oracle.jdbc.OracleDriver());
            
            // STEP 5: INSTANTIATING TH             E CONNECTION
            oconn = (OracleConnection) DriverManager.getConnection ("jdbc:oracle:thin:@LOCALHOST:1521:XE","BANK","DATABASE");
            
            // STEP 6: INSTANTIATING THE STATEMENT OBJECT
            ops = (OraclePreparedStatement)oconn.prepareCall("SELECT REG_DATE,NAME,ACCOUNT_NUMBER AS ACCOUNT,PHONE,EMAIL,OPENING_DATE AS OPENING,DURATION_YEAR AS DURATION,MATURITY_DATE AS MATURITY,DEPOSIT_AMOUNT AS DEPOSIT,AFTER_MATURITY AS MATURED,BEFORE_MATURITY AS PRE_MATURE,MATURITY_STATUS AS STATUS FROM FIXED_DEPOSIT WHERE (MATURITY_STATUS='WAITING' OR MATURITY_STATUS='REJECTED') ORDER BY OPENING_DATE DESC");
//            ops.setString(1, vstateacc);
            // STEP 7: FILLING UP THE DATABASE RECORDS IN A TEMPORARY CONTAINER
            ors = (OracleResultSet)ops.executeQuery();
            
            // STEP 8: GETTING THE COLUMNS INFORMATION(METADATA)
            orsmd = (OracleResultSetMetaData)ors.getMetaData();
            %>
        <section class="main">
            <div class="main-top">
                <h1>Fixed Deposit Account KYC Pending List</h1>
                <a href="kyc.jsp">
                    <i class="fas fa-backward"></i>
                </a>
                
            </div>
            <div class="main-skills">
                <div class="cardTable">
                    
                    
                    <table>
                        <thead>
                            <tr>
                    <%
                        // STEP 9: BRINGING THE TABLE HEADINGS
                        for(counter = 1; counter <= orsmd.getColumnCount(); counter ++)
                        {
                        %>
                        <th><center><%=orsmd.getColumnName(counter)%></center></th>
                        <%
                            }
                        %>
                                <th>
                                    <center>ACTIONS</center>
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                <%
                    // STEP 10: BRINGING ALL THE RECORDS AND DISPLAYING AS TABLE ROWS
                    while(ors.next() == true)
                    {
                    %>
                            <tr>
                    <%
                       for(counter = 1; counter <= orsmd.getColumnCount(); counter ++)
                        {
                        %>
                        <td><center><p><%=ors.getString(counter)%></p></center></td>
                        <%
                            }
                        %>
                                <td>
                                    <form action="fdDeposit.jsp" method="post">
                                        <input type="text" name="facc" value="<%=ors.getString("ACCOUNT")%>" style="display: none;">
                                        <input type="text" name="famt" value="<%=ors.getString("DEPOSIT")%>" style="display: none;">
                                        <input type="text" name="fafteramt" value="<%=ors.getString("MATURED")%>" style="display: none;">
                                        <input type="text" name="fbeforeamt" value="<%=ors.getString("PRE_MATURE")%>" style="display: none;">
                                        <input type="text" name="fmail" value="<%=ors.getString("EMAIL")%>" style="display: none;">
                                        <input type="text" name="fduration" value="<%=ors.getString("DURATION")%>" style="display: none;">
                                        
                                        <input type="text" name="faccKYC" value="PREMATURE" style="display: none;">
                                        <button type="submit" class="actionkyc">APPROVE</button><br>
                                    </form>
                                    <form action="../../kyc_rejected_fd" method="post">
                                        <input type="text" name="facc" value="<%=ors.getString("ACCOUNT")%>" style="display: none;">
                                        <input type="text" name="fmail" value="<%=ors.getString("EMAIL")%>" style="display: none;">
                                        <input type="text" name="fstatus" value="<%=ors.getString("STATUS")%>" style="display: none;">
                                        
                                        <button type="submit" class="actionkyc actionkycdelete">REJECT</button><br>
                                    </form>
                                </td>
                            </tr>
                <%
                    }
                    %>
                        </tbody>
                        
                    </table>
                    <%
                        // STEP 11: CLOSING THE CONNECTIONS
                        ors.close();
                        ops.close();
                        oconn.close();
                        %>
                </div>
                
            </div>
        </section>
    
</body>

</html>


