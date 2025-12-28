
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <title>Dashboard Password</title>
    <link rel="shortcut icon" href="../img/Logo/icon-logo.png" type="image/x-icon">
    <link rel="stylesheet" href="../CSS/dashboard_profile_password.css" />
    <link rel="stylesheet" href="../CSS/spinner.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
    <script src="../JAVASCRIPT/dashboard_profile_password.js"></script>
</head>

<body>
    <%!
            String vname, vUser_Name, vaccType, vaccNum;
            %>
        <%
            HttpSession sess = request.getSession(false);
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
           try
{
            if(sess!=null){
                vname = sess.getAttribute("fname").toString();
                vUser_Name = sess.getAttribute("fusername").toString();
                vaccNum = sess.getAttribute("faccNum").toString();
                vaccType = sess.getAttribute("faccType").toString();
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
                    <a href="dashboard_profile.jsp">
                        <i class="fas fa-info-circle"></i>
                        <span class="nav-item">Details</span>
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
                        
<!--        <div class="spinner_outer" id="spinner_outer">
		<div class="spinner"></div>
	</div>-->

        <section class="main">
            <div class="main-top">
                <h1>Know Your Profile</h1>
                <!-- <i class="fas fa-user-cog"></i> -->
            </div>
            <div class="main-body main-body1" id="main-bodyId1">
                <div class="cardOut cardOut1">
                    <form action="../UserNameChangeDashboard" method="post" class="passUpdateForm">
                        <div class="card">
                            <label for="" class="details-label">New Username</label>
                            <div class="details">
                                <input type="text" name="username" class="passUpdateInput" id="newUser" oninput="validate()" required>
                            </div>
                            <div id="userError" class="error-message" style="color: red;"></div>
                        </div>
                        <input type="text" name="fusername" value="<%=vUser_Name%>" style="display: none;">
                        <input type="text" name="facctype" value="<%=vaccType%>" style="display: none;">
                        <input type="text" name="facc" value="<%=vaccNum%>" style="display: none;">
                        <input type="text" name="fmsg" value="USERNAME" style="display: none;">
                        <div class="card">
                            <button type="submit" onclick="hideshow()" class="passUpdateForm" id="formBtnUser" disabled>Update Username</button>
                        </div>
                    </form>
                        
                    <form action="../PassChangeDashboard" method="post" class="passUpdateForm">
                        <div class="card">
                            <label for="" class="details-label">New Password</label>
                            <div class="details">
                                <input type="password" name="fpass" class="passUpdateInput" id="newPass" oninput="passValidate()" required>
                            </div>
                            <div id="passwordError" class="error-message" style="color: red;"></div>
                        </div>
                        <div class="card">
                            <label for="" class="details-label">Confirm Password</label>
                            <div class="details">
                                <input type="password" class="passUpdateInput" id="confirmPass" oninput="passCheck()" required>
                            </div>
                            <div id="passwordError2" class="error-message" style="color: red;"></div>
                        </div>
                        
                        <input type="text" name="fUsername" value="<%=vUser_Name%>" style="display: none;">
                        <input type="text" name="facctype" value="<%=vaccType%>" style="display: none;">
                        <input type="text" name="facc" value="<%=vaccNum%>" style="display: none;">
                        <input type="text" name="fmsg" value="PASSWORD" style="display: none;">
                        <div class="card">
                            <button type="submit" class="passUpdateForm" id="formBtnPass" disabled>Update Password</button>
                        </div>
                    </form>
                </div>
            </div>   
        </section>
    </div>
         
    <script>
		var showSpinner = document.getElementById("spinner_outer");

		function hideshow() {
			showSpinner.style.display = "flex";
		}
    </script>
</body>

</html>
