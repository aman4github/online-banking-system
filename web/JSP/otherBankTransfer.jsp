<%-- 
    Document   : otherBankTransfer
    Created on : 10 Nov, 2023, 9:39:20 PM
    Author     : mailm
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fund Transfer to Another Bank</title>
    <link rel="stylesheet" href="../CSS/fundForm.css">
    <link rel="shortcut icon" href="../img/Logo/icon-logo.png" type="image/x-icon">
    <style>
        input::-webkit-outer-spin-button,
        input::-webkit-inner-spin-button {
        -webkit-appearance: none;
        margin: 0;
        }
    </style>
</head>
<body style="background-color: #E4E9BE;">
    <%!
            String vname, vacc, vaccType, vusername, vbalance;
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
    <div class="container">
        <form action="../otherBankAmountTransfer" class="sameBank" method="post">
            <span>Bank Name Of the Recipient:</span>
            <input type="text" name="bankname" id="accNum" placeholder="Enter bank name" required>
            <span>Name Of the Recipient:</span>
            <input type="text" name="accholdername" id="accNum" placeholder="Enter name of the receipent" required>
            <span>Account Number Of the Recipient:</span>
            <input type="number" name="accNum" id="accNum" placeholder="Enter account number" required>
            <span>IFSC Code:</span>
            <input type="text" name="ifsc" id="accNum" placeholder="Enter Ifsc Code" required>
            <span>Amount To be transfer:</span>
            <input type="number" name="fundAmt" id="fundAmt" placeholder="Enter Amonut to be tranferd" required>
            <input type="text" name="faccNumber" value="<%=vacc%>" style="display: none;">
            <div class="buttons">
                <button type="submit">Transfer</button>
                <a href="fund_transfer.jsp"> <button type="button">back</button></a>
            </div>
        </form>
    </div>
</body>
</html>
