<%-- 
    Document   : cashierDeposit
    Created on : 13 Nov, 2023, 9:26:04 AM
    Author     : mailm
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fixed Deposit</title>
    <link rel="stylesheet" href="../../CSS/cashierStyle.css">
    <link rel="stylesheet" href="../../CSS/admin_panel.css">
    
    <link rel="shortcut icon" href="../../img/Logo/icon-logo.png" type="image/x-icon">
    

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" integrity="sha512-z3gLpd7yknf1YoNbCzqRKc4qyor8gaKU1qmn+CShxbuBusANI9QpRohGBreCFkKxLhei6S9CQXFEbbKuqLg0DA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        nav a:hover {
            background-color: #A0E9FF;
        }
        input::-webkit-outer-spin-button,
        input::-webkit-inner-spin-button {
        -webkit-appearance: none;
        margin: 0;
        }
    </style>
</head>

<body style=" background-color: #A0E9FF;">
    <%!
            String vname, vacc, vaccType, vamt, vafteramt, vbeforeamt ,vmail, vduration, vaccKYC;
            %>
        <%
            HttpSession sess = request.getSession(false);
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
           try
{
            if(sess!=null){
                vname = sess.getAttribute("fnameadmin").toString();
                
                
                
            }   
            vacc = request.getParameter("facc");
            vamt = request.getParameter("famt");
            vafteramt = request.getParameter("fafteramt");
            vbeforeamt = request.getParameter("fbeforeamt");
            vmail = request.getParameter("fmail");
            vduration = request.getParameter("fduration");
            vaccKYC = request.getParameter("faccKYC");
                sess.setAttribute("vacc", vacc);
                sess.setAttribute("vamt", vamt);
                sess.setAttribute("vafteramt", vafteramt);
                sess.setAttribute("vbeforeamt", vbeforeamt);
                sess.setAttribute("vmail", vmail);
                sess.setAttribute("vduration", vduration);
                sess.setAttribute("vaccKYC", vaccKYC);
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
        <nav style="width: 245px">
            <ul>
                <li>
                    <a href="#" class="logo logoImg">
                        <img src="../../img/Logo/icon-logo.png" alt="">
                        
                    </a>
                </li>
                <li>
                    <a href="#" class="logo logoText">
                        <span class="nav-item nav-item1">
                            Admin<br><%=vname%>
                        </span>
                    </a>
                </li>
                <li><a href="adminPanel.jsp">
                        <i class="fas fa-home"></i>
                        <span class="nav-item">Home</span>
                    </a>
                </li>
                <li><a href="fdKYC.jsp">
                        <i class="fas fa-backward"></i>
                        <span class="nav-item">Back</span>
                    </a>
                </li>
                <li><a href="../../Logout" class="logout">
                        <i class="fas fa-sign-out-alt"></i>
                        <span class="nav-item">Log out</span>
                    </a>
                </li>
            </ul>
        </nav>
                        
        
                        
        <div class="form">
            <form action="../../fdApproved"  method="post">
                <span>Account Number:</span>
                <input type="number" name="a" id="accNum" placeholder="<%=vacc%>" disabled>
                <span>Amount:</span>
                <input type="number" name="b" id="fundAmt" placeholder="<%=vamt%>" disabled>
                <input type="text" name="faccnumber" value="<%=vacc%>" style="display: none;">
                <div class="buttons">
                    <button type="submit" id="depositeBtn">Deposit</button>
                </div>
            </form>
        </div>


    </div>

    

</body>
</html>
