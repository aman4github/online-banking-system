package adminKYC;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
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

public class fdApproved extends HttpServlet {
    String vACC, vKYC, vUSERNAME, vMAIL, vusername, vPASSWORD, vACCTYPE, vDURATION;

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

                vACC = sess.getAttribute("vacc").toString();
                vKYC = sess.getAttribute("vaccKYC").toString();
                vDURATION = sess.getAttribute("vduration").toString();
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

            try {
                int duration = Integer.parseInt(vDURATION);

                SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy");
                Date date = new Date();
                String strDate = dateFormat.format(date);

                // Convert Date to Calendar
                Calendar c = Calendar.getInstance();
                c.setTime(date);

                // Perform addition/subtraction
                c.add(Calendar.YEAR, duration);
                Date currentDatePlusOne = c.getTime();

                SimpleDateFormat dateFormat2 = new SimpleDateFormat("dd-MM-yyyy");
                String strDate2 = dateFormat2.format(currentDatePlusOne);

                // STEP 2: REGISTERING THE ORACLE DRIVER WITH THIS SERVLEt
                DriverManager.registerDriver(new oracle.jdbc.OracleDriver());

                // STEP 3: INSTANTIATING THE ORACLE CONNECTION OBJECT
                oconn = (OracleConnection) DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "BANK",
                        "DATABASE");

                // STEP 4: INSTANTIATING THE ORACLE PREPARED STATEMENT OBJECT
                ops = (OraclePreparedStatement) oconn.prepareCall(
                        "UPDATE FIXED_DEPOSIT SET MATURITY_STATUS = (?),OPENING_DATE = (?),MATURITY_DATE = (?) WHERE ACCOUNT_NUMBER = (?)");

                // STEP 6: FILLING UP THE BLANK QUERY PARAMETERS (?)

                ops.setString(1, vKYC);
                ops.setString(2, strDate);
                ops.setString(3, strDate2);
                ops.setString(4, vACC);

                // STEP 7: EXECUTING THE QUERY
                int x = ops.executeUpdate();

                if (x > 0) {
                    sess.setAttribute("vACC", vACC);

                    RequestDispatcher rd = request.getRequestDispatcher("/approvedMailFd");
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
                Logger.getLogger(fdApproved.class.getName()).log(Level.SEVERE, null, ex);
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
            Logger.getLogger(fdApproved.class.getName()).log(Level.SEVERE, null, ex);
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
            Logger.getLogger(fdApproved.class.getName()).log(Level.SEVERE, null, ex);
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