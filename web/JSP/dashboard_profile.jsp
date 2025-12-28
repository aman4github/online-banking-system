<%-- 
    Document   : dashboard_profile_edit
    Created on : 4 Nov, 2023, 8:28:39 PM
    Author     : mailm
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <title>Dashboard Profile</title>
    <link rel="shortcut icon" href="../img/Logo/icon-logo.png" type="image/x-icon">
    <link rel="stylesheet" href="../CSS/dashboard_profile_edit.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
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
                vacc = sess.getAttribute("faccNum").toString();
                vaccType = sess.getAttribute("faccType").toString();
                vifsc = sess.getAttribute("faccIfsc").toString();
                vusername = sess.getAttribute("fusername").toString();
                vphone = sess.getAttribute("fphone").toString();
                vemail = sess.getAttribute("femail").toString();
                vnominee = sess.getAttribute("fnominee").toString();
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
                <li>
                    <a href="user-dashboard.jsp">
                        <i class="fas fa-home"></i>
                        <span class="nav-item">Home</span>
                    </a>
                </li>
                <li>
                    <a href="dashboard_profile_password.jsp">
                        <i class="fas fa-lock"></i>
                        <span class="nav-item">Update</span>
                    </a>
                </li>
                <li>
                    <a href="help.jsp">
                        <i class="fas fa-question-circle"></i>
                        <span class="nav-item">Help</span>
                    </a>
                </li>
                <li>
                    <a href="../Logout" class="logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span class="nav-item">Log out</span>
                    </a>
                </li>
            </ul>
        </nav>

        <section class="main">
            <div class="main-top">
                <h1>Know Your Profile</h1>
                <!-- <i class="fas fa-user-cog"></i> -->
            </div>
            <div class="main-body main-body1" id="main-bodyId1">
                <div class="cardOut cardOut1">
                    <div class="card">
                        <label for="" class="details-label">Name</label>
                        <div class="details"><%=vname%></div>
                    </div>
                    <div class="card">
                        <label for="" class="details-label">Account Number</label>
                        <div class="details"><%=vacc%></div>
                    </div>
                    <div class="card">
                        <label for="" class="details-label">Account Type</label>
                        <div class="details"><%=vaccType%></div>
                    </div>
                    <div class="card">
                        <label for="" class="details-label">IFSC Code</label>
                        <div class="details"><%=vifsc%></div>
                    </div>
                </div>
                <div class="cardOut">
                    <div class="card">
                        <label for="" class="details-label">Username</label>
                        <div class="details"><%=vusername%></div>
                    </div>
                    <div class="card">
                        <label for="" class="details-label">Phone Number</label>
                        <div class="details"><%=vphone%></div>
                    </div>
                    <div class="card">
                        <label for="" class="details-label">Email</label>
                        <div class="details"><%=vemail%></div>
                    </div>
                    <div class="card">
                        <label for="" class="details-label">Nominee Name</label>
                        <div class="details"><%=vnominee%></div>
                    </div>
                </div>
            </div>   
        </section>
    </div>
</body>

</html>