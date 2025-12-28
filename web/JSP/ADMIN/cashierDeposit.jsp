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
    <title>Deposit</title>
    <link rel="stylesheet" href="../../CSS/cashierStyle.css">
    <link rel="stylesheet" href="../../CSS/admin_panel.css">
    
    <link rel="shortcut icon" href="../../img/Logo/icon-logo.png" type="image/x-icon">
    

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" integrity="sha512-z3gLpd7yknf1YoNbCzqRKc4qyor8gaKU1qmn+CShxbuBusANI9QpRohGBreCFkKxLhei6S9CQXFEbbKuqLg0DA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <style>
        nav a:hover {
            background-color: #E9DAC1;
        }
        input::-webkit-outer-spin-button,
        input::-webkit-inner-spin-button {
        -webkit-appearance: none;
        margin: 0;
        }
    </style>
</head>

<body style=" background-color: #E9DAC1;">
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
                <li><a href="cashier.jsp">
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
            <form action="../../deposit"  method="post">
                <span>Account Number:</span>
                <input type="number" name="accNum" id="accNum" placeholder="Enter 6 digits account number" required oninput="validate()">
                <span>Amount:</span>
                <input type="number" name="fundAmt" id="fundAmt" placeholder="Enter Amonut of cash" required>
                <div class="buttons">
                    <button type="submit" disabled id="depositeBtn">Deposit</button>
                </div>
            </form>
        </div>


    </div>

    <script>
        function validate(){
            const accNum = document.getElementById("accNum");
            console.log(accNum.value.length)
            if(accNum.value.length==6)
            {
                document.getElementById("depositeBtn").disabled=false;
                // document.getElementById("withdrawBtn").disabled=false;
            }
            else{
                document.getElementById("depositeBtn").disabled=true;
                // document.getElementById("withdrawBtn").disabled=true;
            }
        }

    </script>

</body>
</html>
