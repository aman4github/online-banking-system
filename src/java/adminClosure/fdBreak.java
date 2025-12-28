package adminClosure;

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

public class fdBreak extends HttpServlet {
    String vACC, vMAIL, vUSERNAME, vACCTYPE, vKYC, vAFTER, vBEFORE;

    // STEP 1: DECLARING ORACLE OBJECTS
    OracleConnection oconn;
    OraclePreparedStatement ops, ops2;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, ParseException {
        response.setContentType("text/html;charset=UTF-8");
        HttpSession sess = request.getSession(false);
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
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
            vMAIL = request.getParameter("fmail");
            vKYC = request.getParameter("faccKYC");

            if (vKYC.equals("MATURED")) {
                vAFTER = request.getParameter("fafter");
                sess.setAttribute("vACC", vACC);
                sess.setAttribute("vMAIL", vMAIL);
                sess.setAttribute("vAMT", vAFTER);

                RequestDispatcher rd = request.getRequestDispatcher("/JSP/ADMIN/fdAmountTransfer.jsp");
                rd.forward(request, response);
            } else if (vKYC.equals("PREMATURE")) {
                vBEFORE = request.getParameter("fbefore");
                sess.setAttribute("vACC", vACC);
                sess.setAttribute("vMAIL", vMAIL);
                sess.setAttribute("vAMT", vBEFORE);

                RequestDispatcher rd = request.getRequestDispatcher("/JSP/ADMIN/fdAmountTransfer.jsp");
                rd.forward(request, response);
            } else if (vKYC.equals("WAITING")) {
                try {
                    oconn = (OracleConnection) DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE",
                            "BANK", "DATABASE");
                    ops = (OraclePreparedStatement) oconn
                            .prepareCall("DELETE FROM FIXED_DEPOSIT WHERE ACCOUNT_NUMBER = ?");

                    ops.setString(1, vACC);

                    int x = ops.executeUpdate();
                    if (x > 0) {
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
                } catch (SQLException ex) {
                    Logger.getLogger(fdBreak.class.getName()).log(Level.SEVERE, null, ex);
                }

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
            Logger.getLogger(accountClosure.class.getName()).log(Level.SEVERE, null, ex);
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
            Logger.getLogger(accountClosure.class.getName()).log(Level.SEVERE, null, ex);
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