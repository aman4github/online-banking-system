package adminKYC;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.DriverManager;
import java.sql.SQLException;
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
import oracle.jdbc.OracleResultSet;
import utilMailSender.MailSender;

public class approvedMailFd extends HttpServlet {
    OracleConnection oconn;
    OraclePreparedStatement ost;
    OracleResultSet ors = null;
    String vemail, vpass, vname, vaccNum, vaccType, vaccIfsc, vmsg, vphone, vAmount, vusername, vkyc;
    String vto, vfrom, vcc, vbcc, vsubject, vbody;
    String vaccnumber, vOPEN, vCLOSE, vDURATION, vAFTER, vBEFORE, vamt;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession sess = request.getSession(false);
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet SessServe</title>");
            out.println("</head>");
            out.println("<body>");

            vaccNum = request.getParameter("faccnumber").toString();

            DriverManager.registerDriver(new oracle.jdbc.OracleDriver());
            oconn = (OracleConnection) DriverManager.getConnection("jdbc:oracle:thin:@LOCALHOST:1521:XE", "BANK",
                    "DATABASE");
            ost = (OraclePreparedStatement) oconn
                    .prepareStatement("SELECT * FROM FIXED_DEPOSIT WHERE ACCOUNT_NUMBER=?");
            ost.setString(1, vaccNum);
            ors = (OracleResultSet) ost.executeQuery();
            if (ors.next()) {
                vname = ors.getString("NAME");
                vemail = ors.getString("EMAIL");
                vOPEN = ors.getString("OPENING_DATE");
                vCLOSE = ors.getString("MATURITY_DATE");
                vDURATION = ors.getString("DURATION_YEAR");
                vaccnumber = ors.getString("ACCOUNT_NUMBER");
                vAFTER = ors.getString("AFTER_MATURITY");
                vBEFORE = ors.getString("BEFORE_MATURITY");
                vamt = ors.getString("DEPOSIT_AMOUNT");
                // PLS NOTE THAT U CAN IGNORE MANY LINES BELOW IF U R NOT DEALING WITH OTP OR
                // MAIL SENDING
                vto = vemail;
                vsubject = "Account Approved & Verified";
                vbody = "Welcome";

                try {

                    vbody += "\nYour FIXED DEPOSIT Account Number - " + vaccnumber
                            + " is now Verified And fully Activated.";
                    vbody += "\nDeposited Amount - " + vamt + "\nDuration - " + vDURATION + " Year";
                    vbody += "\nOpening Date - " + vOPEN + "\nClosing Date - " + vCLOSE
                            + "\nAfter Maturity You will get - " + vAFTER;
                    vbody += "\nPreMature Withdrawl Will cost 2% fine and you'll get - " + vBEFORE;
                    MailSender.sendMail(vto, vsubject, vbody);

                    String msg = "KYC Status Updated To VERIFIED Successfully...";
                    String pathLink = "/online-banking-system/JSP/ADMIN/fdKYC.jsp";
                    String title = "KYC Status Updated";
                    String navtitle = "KYC Status Update Successful";
                    String modalImgPath = "/online-banking-system/img/Modal/checked.png";

                    request.setAttribute("data", msg);
                    request.setAttribute("pathLink", pathLink);
                    request.setAttribute("title", title);
                    request.setAttribute("navtitle", navtitle);
                    request.setAttribute("modalImgPath", modalImgPath);

                    RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_admin.jsp");
                    rd.forward(request, response);

                } catch (Exception e) {

                    String msg = "KYC Status Updated To VERIFIED Successfully...";
                    String pathLink = "/online-banking-system/JSP/ADMIN/fdKYC.jsp";
                    String title = "KYC Status Updated";
                    String navtitle = "KYC Status Update Successful";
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

                String msg = "KYC Status Updated To VERIFIED Successfully...";
                String pathLink = "/online-banking-system/JSP/ADMIN/kyc.jsp";
                String title = "KYC Status Updated";
                String navtitle = "KYC Status Update Successful";
                String modalImgPath = "/online-banking-system/img/Modal/warning.png";

                request.setAttribute("data", msg);
                request.setAttribute("pathLink", pathLink);
                request.setAttribute("title", title);
                request.setAttribute("navtitle", navtitle);
                request.setAttribute("modalImgPath", modalImgPath);

                RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_admin.jsp");
                rd.forward(request, response);

            }
            ost.close();
            oconn.close();
            out.println("</body>");
            out.println("</html>");
        } catch (SQLException ex) {
            Logger.getLogger(approvedMailFd.class.getName()).log(Level.SEVERE, null, ex);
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
        processRequest(request, response);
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
        processRequest(request, response);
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