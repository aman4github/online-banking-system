<%-- 
    Document   : successful
    Created on : 12 Nov, 2023, 1:19:03 AM
    Author     : mailm
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    
<%!
            String vname,vname2, vaccNum, vaccType, vifsc, vusername, vphone, vemail, vbalance, vnominee, msg, pathLink, title, navtitle, modalImgPath;
            %>
        <%
            HttpSession sess = request.getSession(false);
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
           try
{
            if(sess!=null) {
                vname = sess.getAttribute("fnameadmin").toString();
                
                vaccNum = sess.getAttribute("vaccNum").toString();
                vname2 = sess.getAttribute("fname").toString();
                vbalance = sess.getAttribute("vbalance").toString();
                vaccType = sess.getAttribute("vaccType").toString();
                
            }
}
catch(Exception ex)
{
                %>
                <script>
//                    alert("Session was not created!!!");
//                    alert("Redirecting for logging==>>");
                    location.href="/online-banking-system/HTML/ALERT/session_error_admin.html";
                </script>
                <%  
}
            %> 
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Balance</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
    <link rel="shortcut icon" href="/online-banking-system/img/Logo/icon-logo.png" type="image/x-icon">
    <link rel="stylesheet" href="/online-banking-system/CSS/navbar.css">
    <link rel="stylesheet" href="/online-banking-system/CSS/login.css">
</head>

<body>
    
    <!-- Navbar starts here -->
    <nav class="navbar navbar-expand-lg bg-body-tertiary nav-color bg-secondary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">
                <img src="/online-banking-system/img/Logo/main_logo.png" alt="" height="0" width="120" class="img-fluid">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false"
                aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse pre-nav" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link" aria-current="page" href="/online-banking-system/HTML/index.html">Home</a>
                    </li>
                    <li class="nav-item active"  aria-current="page" >
                        <a class="nav-link" href="#">Balance Check</a>
                    </li>
                </ul>

                <!-- <button type="button" class="btn btn-help">Help</button> -->

                <!-- <div class="dropdown dropdown1">
                    <button class="btn btn-clr dropdown-toggle drop" type="button" data-bs-toggle="dropdown"
                        aria-expanded="false">
                        About Us
                    </button>
                    <ul class="dropdown-menu">
                        <li><button class="dropdown-item" type="button">Contact</button></li>
                        <li><button class="dropdown-item" type="button">MD & CEO</button></li>
                        <li><button class="dropdown-item" type="button">Board of Directors</button></li>
                        <li><button class="dropdown-item" type="button">Awards & Accolades</button></li>
                    </ul>
                </div>

                <div class="dropdown dropdown2">
                    <button class="btn btn-clr dropdown-toggle drop" type="button" data-bs-toggle="dropdown"
                        aria-expanded="false">
                        Investors
                    </button>
                    <ul class="dropdown-menu">
                        <li><button class="dropdown-item" type="button">Contact</button></li>
                        <li><button class="dropdown-item" type="button">MD & CEO</button></li>
                        <li><button class="dropdown-item" type="button">Board of Directors</button></li>
                        <li><button class="dropdown-item" type="button">Awards & Accolades</button></li>
                    </ul>
                </div> -->

                <!-- Modal starts here  -->
                <!-- Button trigger modal -->
                <!-- <button type="button" class="btn btn-primary modal-login" data-bs-toggle="modal"
                    data-bs-target="#staticBackdrop">
                    LOGIN
                </button> -->

                <!-- Modal -->
                <!-- <div class="modal fade" id="staticBackdrop" data-bs-backdrop="static" data-bs-keyboard="false"
                    tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content">
                            <div class="modal-header">
                                <img src="/img/question-mark.png" class="modal-img img-fluid" alt="">
                            </div>
                            <div class="modal-body">
                                <button type="button" class="btn btn-outline-dark">LOGIN FOR ADMIN</button>
                                <a href="loginCustomer.html" target="_blank">
                                    <button type="button" class="btn btn-outline-dark">LOGIN FOR CUSTOMER</button>
                                </a>
                            </div>
                            <div class="modal-footer">
                                <P>Don't have an Account ?
                                    <a href="newaccount.html" target="_blank">
                                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">APPLY
                                            NOW</button>
                                    </a>
                                </P>
                            </div>
                            <div class="modal-close">
                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                            </div>
                        </div>
                    </div>
                </div> -->
                <!-- Modal ends here  -->
                <a href="/online-banking-system/Logout">
                    <button type="button" class="btn btn-help" data-bs-dismiss="modal">Sign Out</button>
                </a>

            </div>
        </div>
    </nav>
    
    <!-- Navbar ends here -->
    
    <button type="submit" data-bs-toggle="modal" data-bs-target="#staticBackdrop" id="modalOpen" style="display: none">
                LOGIN
         </button>
          <div class="modal fade" id="staticBackdrop" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1"
        aria-labelledby="staticBackdropLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <img src="/online-banking-system/img/Modal/checked.png" class="modal-img img-fluid" alt="">
                </div>
                <div class="modal-body">
                    <p>Name - <%=vname2%><br><%=vaccType%> - <%=vaccNum%><br>Balance - <%=vbalance%></p>
                </div>
                <div class="modal-close">
                    <a href="/online-banking-system/JSP/ADMIN/balance_and_statement.jsp">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Thank You</button>
                    </a>
                </div>
            </div>
        </div>
    </div>
     <script>
            window.onload = function(){
            document.getElementById('modalOpen').click();
            }
      </script>



    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
</body>

</html>


