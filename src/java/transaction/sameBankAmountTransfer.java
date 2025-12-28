package transaction;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.text.ParseException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import oracle.jdbc.OracleConnection;
import oracle.jdbc.OraclePreparedStatement;

public class sameBankAmountTransfer extends HttpServlet {
    String vAmount, vaccNum, vACC, vDESC = "DEPOSIT TRANSFER", vDESC2 = "DEPOSIT TRANSFER RECEIVED";

    // STEP 1: DECLARING ORACLE OBJECTS
    OracleConnection oconn;
    OraclePreparedStatement ops, ops2, ops3, ops4, ops5;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, ParseException {
        HttpSession sess = request.getSession(false);
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet UpdateData</title>");
            out.println("<body>");
            vACC = request.getParameter("faccNumber");
            vAmount = request.getParameter("fundAmt");
            vaccNum = request.getParameter("accNum");

            try {
                // STEP 2: REGISTERING THE ORACLE DRIVER WITH THIS SERVLEt
                DriverManager.registerDriver(new oracle.jdbc.OracleDriver());

                // STEP 3: INSTANTIATING THE ORACLE CONNECTION OBJECT
                oconn = (OracleConnection) DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "BANK",
                        "DATABASE");

                // STEP 4: INSTANTIATING THE ORACLE PREPARED STATEMENT OBJECT

                ops3 = (OraclePreparedStatement) oconn
                        .prepareCall("SELECT * FROM ALLUSERS WHERE ACCOUNT_NUMBER = ? AND BALANCE >= ?");

                // STEP 6: FILLING UP THE BLANK QUERY PARAMETERS (?)

                ops3.setString(1, vACC);
                ops3.setString(2, vAmount);

                // STEP 7: EXECUTING THE QUERY

                int z = ops3.executeUpdate();

                if (z > 0) {

                    ops = (OraclePreparedStatement) oconn.prepareCall(
                            "UPDATE ALLUSERS SET BALANCE = BALANCE + ? WHERE ACCOUNT_NUMBER = ? AND KYC_VERIFICATION = 'VERIFIED'");

                    ops.setString(1, vAmount);
                    ops.setString(2, vaccNum);

                    int x = ops.executeUpdate();

                    if (x > 0) {
                        ops2 = (OraclePreparedStatement) oconn
                                .prepareCall("UPDATE ALLUSERS SET BALANCE = BALANCE - ? WHERE ACCOUNT_NUMBER = ?");
                        ops4 = (OraclePreparedStatement) oconn.prepareCall(
                                "INSERT INTO TRANSACTION(ACCOUNT_NUMBER,TRANSFERRED_TO,BANK_NAME,DEBIT,DESCRIPTION) values(?,?,'CITIZENSFIRST BANK',?,?)");
                        ops5 = (OraclePreparedStatement) oconn.prepareCall(
                                "INSERT INTO TRANSACTION(ACCOUNT_NUMBER,RECEIVED_FROM,BANK_NAME,CREDIT,DESCRIPTION) values(?,?,'CITIZENSFIRST BANK',?,?)");

                        ops2.setString(1, vAmount);
                        ops2.setString(2, vACC);
                        ops4.setString(1, vACC);
                        ops4.setString(2, vaccNum);
                        ops4.setString(3, vAmount);
                        ops4.setString(4, vDESC);
                        ops5.setString(1, vaccNum);
                        ops5.setString(2, vACC);
                        ops5.setString(3, vAmount);
                        ops5.setString(4, vDESC2);

                        int y = ops2.executeUpdate();
                        int a = ops4.executeUpdate();
                        int b = ops5.executeUpdate();

                        if (y > 0 && a > 0 && b > 0) {
                            String vmsg = "SAME";

                            sess.setAttribute("vACC", vACC);
                            sess.setAttribute("vAmount", vAmount);
                            sess.setAttribute("vaccNum", vaccNum);
                            sess.setAttribute("vmsg", vmsg);

                            RequestDispatcher rd = request.getRequestDispatcher("/dashboard_transaction_mail");
                            rd.forward(request, response);

                        }

                        else {

                            String msg = "Technical Error...<br>If any kind of problem occurs in your Account, Kindly contact with Bank...";
                            String pathLink = "/online-banking-system/JSP/sameBankTransfer.jsp";
                            String title = "Technical Error";
                            String navtitle = "Technical Error";
                            String modalImgPath = "/online-banking-system/img/Modal/warning.png";

                            request.setAttribute("data", msg);
                            request.setAttribute("pathLink", pathLink);
                            request.setAttribute("title", title);
                            request.setAttribute("navtitle", navtitle);
                            request.setAttribute("modalImgPath", modalImgPath);

                            RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_customer.jsp");
                            rd.forward(request, response);
                        }
                    } else {

                        String msg = "Either The Account Number is Wrong!!!<br>or<br>The desired Account is not yet KYC Verified .";
                        String pathLink = "/online-banking-system/JSP/sameBankTransfer.jsp";
                        String title = "Transaction Failed";
                        String navtitle = "Transaction Failed";
                        String modalImgPath = "/online-banking-system/img/Modal/cross.png";

                        request.setAttribute("data", msg);
                        request.setAttribute("pathLink", pathLink);
                        request.setAttribute("title", title);
                        request.setAttribute("navtitle", navtitle);
                        request.setAttribute("modalImgPath", modalImgPath);

                        RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_customer.jsp");
                        rd.forward(request, response);
                    }

                } else {

                    String msg = "Insufficient Balance...";
                    String pathLink = "/online-banking-system/JSP/sameBankTransfer.jsp";
                    String title = "Transaction Failed";
                    String navtitle = "Transaction Failed";
                    String modalImgPath = "/online-banking-system/img/Modal/cross.png";

                    request.setAttribute("data", msg);
                    request.setAttribute("pathLink", pathLink);
                    request.setAttribute("title", title);
                    request.setAttribute("navtitle", navtitle);
                    request.setAttribute("modalImgPath", modalImgPath);

                    RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_customer.jsp");
                    rd.forward(request, response);
                }

                // STEP 8: CLOSING THE ORACLE OBJECTS
                ops.close();

                oconn.close();

            }

            // STEP 9: FORMATTING THE CATCH CLAUSE
            catch (SQLException ex) {
                Logger.getLogger(sameBankAmountTransfer.class.getName()).log(Level.SEVERE, null, ex);
                out.println("<h2 style='color:red'> Error is : " + ex.toString() + "</h2>");
            }

            out.println("</head>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the
    // + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request  servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException      if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (ParseException ex) {
            Logger.getLogger(sameBankAmountTransfer.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request  servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException      if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (ParseException ex) {
            Logger.getLogger(sameBankAmountTransfer.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}