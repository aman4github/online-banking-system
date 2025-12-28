package cashier;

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

public class withdraw extends HttpServlet {
    String vAmount, vaccNum, vACC, vDESC = "CASH WITHDRAW THROUGH BANK";

    // STEP 1: DECLARING ORACLE OBJECTS
    OracleConnection oconn;
    OraclePreparedStatement ops, ops2, ops3, ops4, ops5;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, ParseException {
        HttpSession sess = request.getSession(true);
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet UpdateData</title>");
            out.println("<body>");
            vAmount = request.getParameter("fundAmt");
            vaccNum = request.getParameter("accNum");

            try {
                // STEP 2: REGISTERING THE ORACLE DRIVER WITH THIS SERVLEt
                DriverManager.registerDriver(new oracle.jdbc.OracleDriver());

                // STEP 3: INSTANTIATING THE ORACLE CONNECTION OBJECT
                oconn = (OracleConnection) DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "BANK",
                        "DATABASE");

                // STEP 4: INSTANTIATING THE ORACLE PREPARED STATEMENT OBJECT
                ops4 = (OraclePreparedStatement) oconn.prepareCall(
                        "SELECT * FROM ALLUSERS WHERE ACCOUNT_NUMBER = ? AND (KYC_VERIFICATION = 'VERIFIED')");
                ops4.setString(1, vaccNum);
                int a = ops4.executeUpdate();

                if (a > 0) {
                    ops2 = (OraclePreparedStatement) oconn
                            .prepareCall("SELECT * FROM ALLUSERS WHERE ACCOUNT_NUMBER = ? AND BALANCE >= ?");

                    // STEP 6: FILLING UP THE BLANK QUERY PARAMETERS (?)
                    ops2.setString(1, vaccNum);
                    ops2.setString(2, vAmount);

                    int y = ops2.executeUpdate();

                    if (y > 0) {
                        ops3 = (OraclePreparedStatement) oconn
                                .prepareCall("UPDATE ALLUSERS SET BALANCE = BALANCE - ? WHERE ACCOUNT_NUMBER = ?");

                        ops3.setString(1, vAmount);
                        ops3.setString(2, vaccNum);

                        // STEP 7: EXECUTING THE QUERY

                        int z = ops3.executeUpdate();

                        if (z > 0) {

                            ops = (OraclePreparedStatement) oconn.prepareCall(
                                    "INSERT INTO TRANSACTION(ACCOUNT_NUMBER,TRANSFERRED_TO,BANK_NAME,DEBIT,DESCRIPTION) values(?,'CASH WITHDRAW','CITIZENSFIRST BANK',?,?)");

                            ops.setString(1, vaccNum);
                            ops.setString(2, vAmount);
                            ops.setString(3, vDESC);

                            int x = ops.executeUpdate();

                            if (x > 0) {

                                String vmsg = "Debited";

                                sess.setAttribute("vaccNum", vaccNum);
                                sess.setAttribute("vAmount", vAmount);
                                sess.setAttribute("vaccNum", vaccNum);
                                sess.setAttribute("vmsg", vmsg);

                                RequestDispatcher rd = request.getRequestDispatcher("/cashier_mail");
                                rd.forward(request, response);
                            } else {

                                String msg = "Money Withdraw Successfully...";
                                String pathLink = "/online-banking-system/JSP/ADMIN/cashierWithdraw.jsp";
                                String title = "Withdraw Successful";
                                String navtitle = "Withdraw Successful";
                                String modalImgPath = "/online-banking-system/img/Modal/checked.png";

                                request.setAttribute("data", msg);
                                request.setAttribute("pathLink", pathLink);
                                request.setAttribute("title", title);
                                request.setAttribute("navtitle", navtitle);
                                request.setAttribute("modalImgPath", modalImgPath);

                                RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_admin.jsp");
                                rd.forward(request, response);
                            }
                        } else {
                            String msg = "Money Withdraw Failed...";
                            String pathLink = "/online-banking-system/JSP/ADMIN/cashierWithdraw.jsp";
                            String title = "Withdraw Failed";
                            String navtitle = "Withdraw Failed";
                            String modalImgPath = "/online-banking-system/img/Modal/cross.png";

                            request.setAttribute("data", msg);
                            request.setAttribute("pathLink", pathLink);
                            request.setAttribute("title", title);
                            request.setAttribute("navtitle", navtitle);
                            request.setAttribute("modalImgPath", modalImgPath);

                            RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_admin.jsp");
                            rd.forward(request, response);
                        }
                    } else {

                        String msg = "Insufficient Balance...";
                        String pathLink = "/online-banking-system/JSP/ADMIN/cashierWithdraw.jsp";
                        String title = "Withdraw Failed";
                        String navtitle = "Withdraw Failed";
                        String modalImgPath = "/online-banking-system/img/Modal/cross.png";

                        request.setAttribute("data", msg);
                        request.setAttribute("pathLink", pathLink);
                        request.setAttribute("title", title);
                        request.setAttribute("navtitle", navtitle);
                        request.setAttribute("modalImgPath", modalImgPath);

                        RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_admin.jsp");
                        rd.forward(request, response);
                    }
                }

                else {
                    String msg = "Either Account Does not Exist<br>or<br>Account is not yet KYC Verified";
                    String pathLink = "/online-banking-system/JSP/ADMIN/cashierWithdraw.jsp";
                    String title = "Withdraw Failed";
                    String navtitle = "Withdraw Failed";
                    String modalImgPath = "/online-banking-system/img/Modal/cross.png";

                    request.setAttribute("data", msg);
                    request.setAttribute("pathLink", pathLink);
                    request.setAttribute("title", title);
                    request.setAttribute("navtitle", navtitle);
                    request.setAttribute("modalImgPath", modalImgPath);

                    RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_admin.jsp");
                    rd.forward(request, response);
                }

                // STEP 8: CLOSING THE ORACLE OBJECTS
                ops.close();

                oconn.close();

            }

            // STEP 9: FORMATTING THE CATCH CLAUSE
            catch (SQLException ex) {
                Logger.getLogger(deposit.class.getName()).log(Level.SEVERE, null, ex);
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
            Logger.getLogger(deposit.class.getName()).log(Level.SEVERE, null, ex);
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
            Logger.getLogger(deposit.class.getName()).log(Level.SEVERE, null, ex);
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