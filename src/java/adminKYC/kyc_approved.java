package adminKYC;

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

public class kyc_approved extends HttpServlet {
    String vACC, vKYC, vUSERNAME, vMAIL, vusername, vPASSWORD, vACCTYPE, vBALANCE;

    // STEP 1: DECLARING ORACLE OBJECTS
    OracleConnection oconn;
    OraclePreparedStatement ops;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, ParseException {
        response.setContentType("text/html;charset=UTF-8");
        HttpSession sess = request.getSession(false);
        try {
            if (sess != null) {

                vUSERNAME = sess.getAttribute("fnameadmin").toString();
            }
        } catch (Exception ex) {
            response.sendRedirect("/online-banking-system/HTML/ALERT/session_error_admin.html");
        }
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet UpdateData</title>");
            out.println("<body>");
            vACC = request.getParameter("facc");
            vKYC = request.getParameter("faccKYC");
            vMAIL = request.getParameter("fmail");
            vusername = request.getParameter("fusername");
            vPASSWORD = request.getParameter("fpass");
            vACCTYPE = request.getParameter("facctype");
            vBALANCE = request.getParameter("fbal");
            int i = Integer.parseInt(vBALANCE);
            if (i >= 10000) {
                try {
                    // STEP 2: REGISTERING THE ORACLE DRIVER WITH THIS SERVLEt
                    DriverManager.registerDriver(new oracle.jdbc.OracleDriver());

                    // STEP 3: INSTANTIATING THE ORACLE CONNECTION OBJECT
                    oconn = (OracleConnection) DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE",
                            "BANK", "DATABASE");

                    // STEP 4: INSTANTIATING THE ORACLE PREPARED STATEMENT OBJECT
                    ops = (OraclePreparedStatement) oconn
                            .prepareCall("UPDATE ALLUSERS SET KYC_VERIFICATION = (?) WHERE ACCOUNT_NUMBER = (?)");

                    // STEP 6: FILLING UP THE BLANK QUERY PARAMETERS (?)

                    ops.setString(1, vKYC);
                    ops.setString(2, vACC);

                    // STEP 7: EXECUTING THE QUERY
                    int x = ops.executeUpdate();

                    if (x > 0) {
                        sess.setAttribute("vACC", vACC);
                        sess.setAttribute("vMAIL", vMAIL);
                        sess.setAttribute("vusername", vusername);
                        sess.setAttribute("vPASSWORD", vPASSWORD);
                        sess.setAttribute("vACCTYPE", vACCTYPE);

                        RequestDispatcher rd = request.getRequestDispatcher("/approved_mail");
                        rd.forward(request, response);
                    } else {
                        String msg = "KYC Status Update To VERIFIED Failed...";
                        String pathLink = "/online-banking-system/JSP/ADMIN/kyc.jsp";
                        String title = "KYC Status Update Failed";
                        String navtitle = "KYC Status Update Failed";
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
                    Logger.getLogger(kyc_approved.class.getName()).log(Level.SEVERE, null, ex);
                    out.println("<h2 style='color:red'> Error is : " + ex.toString() + "</h2>");
                }
            } else {
                String msg = "Initial Deposit of Rupees 10000 Required...";
                String pathLink = "/online-banking-system/JSP/ADMIN/kyc.jsp";
                String title = "KYC Status Update Failed";
                String navtitle = "KYC Status Update Failed";
                String modalImgPath = "/online-banking-system/img/Modal/cross.png";

                request.setAttribute("data", msg);
                request.setAttribute("pathLink", pathLink);
                request.setAttribute("title", title);
                request.setAttribute("navtitle", navtitle);
                request.setAttribute("modalImgPath", modalImgPath);

                RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_admin.jsp");
                rd.forward(request, response);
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
            Logger.getLogger(kyc_preApproved.class.getName()).log(Level.SEVERE, null, ex);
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
            Logger.getLogger(kyc_preApproved.class.getName()).log(Level.SEVERE, null, ex);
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