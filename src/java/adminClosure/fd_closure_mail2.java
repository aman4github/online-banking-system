package adminClosure;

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

public class fd_closure_mail2 extends HttpServlet {
    OracleConnection oconn;
    OraclePreparedStatement ost;
    OracleResultSet ors = null;
    String vemail, vpass, vname, vaccNum, vaccType, vaccIfsc, vmsg, vphone, vAmount, vusername, vkyc, vacc;
    String vto, vfrom, vcc, vbcc, vsubject, vbody;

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

            vAmount = sess.getAttribute("vAMT").toString();
            vacc = sess.getAttribute("vACCTRANSFER").toString();
            DriverManager.registerDriver(new oracle.jdbc.OracleDriver());
            oconn = (OracleConnection) DriverManager.getConnection("jdbc:oracle:thin:@LOCALHOST:1521:XE", "BANK",
                    "DATABASE");
            ost = (OraclePreparedStatement) oconn.prepareStatement("SELECT * FROM ALLUSERS WHERE ACCOUNT_NUMBER=?");
            ost.setString(1, vacc);
            ors = (OracleResultSet) ost.executeQuery();
            if (ors.next()) {
                vname = ors.getString("NAME");
                vemail = ors.getString("EMAIL");
                vusername = ors.getString("USERNAME");
                vaccType = ors.getString("ACCOUNT_TYPE");

                vto = vemail;
                vsubject = "Transaction Alert !!!";

                try {

                    vbody = "\nYour " + vaccType + " Number - " + vacc + " has been Credited Rupees - " + vAmount
                            + " From Fixed Deposit...\nTo get more information check out your Statement.";

                    MailSender.sendMail(vto, vsubject, vbody);

                    String msg = "Amount Withdrawl and Account Closed Successfully...";
                    String pathLink = "/online-banking-system/JSP/ADMIN/fdClosure.jsp";
                    String title = "Account Clouser";
                    String navtitle = "Account Clouser Successful";
                    String modalImgPath = "/online-banking-system/img/Modal/checked.png";

                    request.setAttribute("data", msg);
                    request.setAttribute("pathLink", pathLink);
                    request.setAttribute("title", title);
                    request.setAttribute("navtitle", navtitle);
                    request.setAttribute("modalImgPath", modalImgPath);

                    RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_admin.jsp");
                    rd.forward(request, response);

                } catch (Exception e) {

                    String msg = "Account Closed Successfully...";
                    String pathLink = "/online-banking-system/JSP/ADMIN/fdClosure.jsp";
                    String title = "Account Clouser";
                    String navtitle = "Account Clouser Successful";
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

                String msg = "Money Transferred Successfully...";
                String pathLink = "/online-banking-system/JSP/fdClosure.jsp";
                String title = "Withdrawl Successful";
                String navtitle = "Withdrawl Successful";
                String modalImgPath = "/online-banking-system/img/Modal/checked.png";

                request.setAttribute("data", msg);
                request.setAttribute("pathLink", pathLink);
                request.setAttribute("title", title);
                request.setAttribute("navtitle", navtitle);
                request.setAttribute("modalImgPath", modalImgPath);

                RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_customer.jsp");
                rd.forward(request, response);

            }
            ost.close();
            oconn.close();
            out.println("</body>");
            out.println("</html>");
        } catch (SQLException ex) {
            Logger.getLogger(fd_closure_mail2.class.getName()).log(Level.SEVERE, null, ex);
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