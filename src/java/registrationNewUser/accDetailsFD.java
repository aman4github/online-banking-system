/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package registrationNewUser;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import utilMailSender.MailSender;

/**
 *
 * @author skaman
 */
public class accDetailsFD extends HttpServlet {

    String vto, vfrom, vcc, vbcc, vsubject, vbody, vAMOUNT, vAFTERAMOUNT, vBEFOREAMOUNT, vUSERACC, vEMAIL,
            vACCOUNT_TYPE, vDURATION, vINT;

    // int userName, userPass;
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession sess = request.getSession(false);
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        try {
            if (sess != null) {

                vUSERACC = sess.getAttribute("userAcc").toString();
                vEMAIL = sess.getAttribute("femail").toString();
                vAMOUNT = sess.getAttribute("famount").toString();

            }
        } catch (Exception ex) {
            response.sendRedirect("/online-banking-system/HTML/ALERT/session_error.html");

        }
        response.setContentType("text/html;charset=UTF-8");
        System.out.println("called");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet SendMail</title>");
            out.println("</head>");
            out.println("<body>");
            // getting user data from html input

            vto = sess.getAttribute("email").toString();
            vsubject = "Fixed Deposit Account Number";
            vbody = "Welcome";

            try {

                vbody += "\nYour Alloted Fixed Deposit Number is " + vUSERACC
                        + "\nKindly Complete Your KYC And Deposit Rupees - " + vAMOUNT
                        + " within 15 Days to Activate your Account.";

                MailSender.sendMail(vto, vsubject, vbody);

                String msg = "Registration Successful.<br>Check Your mail to get your Account Number and Other details.";
                String pathLink = "/online-banking-system/Logout";
                String title = "Registration Successful";
                String navtitle = "Registration Successful";
                String modalImgPath = "/online-banking-system/img/Modal/checked.png";

                request.setAttribute("data", msg);
                request.setAttribute("pathLink", pathLink);
                request.setAttribute("title", title);
                request.setAttribute("navtitle", navtitle);
                request.setAttribute("modalImgPath", modalImgPath);

                RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_customer.jsp");
                rd.forward(request, response);

            } catch (Exception e) {

                String msg = "Registration Successful.<br>Due to system error we are unable to mail your Account Number.<br>Kindly contact with Bank for further Details.";
                String pathLink = "/online-banking-system/Logout";
                String title = "Registration Successful";
                String navtitle = "Registration Successful";
                String modalImgPath = "/online-banking-system/img/Modal/warning.png";

                request.setAttribute("data", msg);
                request.setAttribute("pathLink", pathLink);
                request.setAttribute("title", title);
                request.setAttribute("navtitle", navtitle);
                request.setAttribute("modalImgPath", modalImgPath);

                RequestDispatcher rd = request.getRequestDispatcher("/JSP/ALERT/alert_all_customer.jsp");
                rd.forward(request, response);

            } finally {
                out.println("</body>");
                out.println("</html>");
            }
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